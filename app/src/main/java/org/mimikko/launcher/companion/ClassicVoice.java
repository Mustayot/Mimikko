package org.mimikko.launcher.companion;

import android.content.SharedPreferences;
import android.media.AudioAttributes;
import android.media.AudioFocusRequest;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;

import java.io.FileInputStream;
import java.io.IOException;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Local speech only. All player and focus state belongs to one media looper. */
final class ClassicVoice implements ClassicPerformer.Speaker,
        SharedPreferences.OnSharedPreferenceChangeListener {
    private final ClassicPack pack;
    private final SharedPreferences settings;
    private final AudioManager manager;
    private final HandlerThread thread = new HandlerThread("ClassicVoice");
    private final Handler worker;
    private final Consumer<Event> observer;

    enum Event { STARTED, COMPLETED }
    private volatile Request current;

    private static final class Request {
        final boolean touch;
        final BooleanSupplier window;

        Request(boolean touch, BooleanSupplier window) {
            this.touch = touch;
            this.window = window;
        }
    }
    private MediaPlayer player;
    private AudioFocusRequest focus;

    ClassicVoice(ClassicPack pack, AudioManager manager, SharedPreferences settings) {
        this(pack, manager, settings, null);
    }

    // Optional observation of the real player; the ordinary Home registers no listener.
    ClassicVoice(ClassicPack pack, AudioManager manager, SharedPreferences settings,
            Consumer<Event> observer) {
        this.observer = observer;
        this.settings = settings;
        this.pack = pack;
        this.manager = manager;
        thread.start();
        worker = new Handler(thread.getLooper());
        settings.registerOnSharedPreferenceChangeListener(this);
    }

    @Override public void onSharedPreferenceChanged(SharedPreferences prefs, String key) {
        Request request = current;
        if (request != null && !allowed(request)) stop();
    }

    @Override public void play(String key, long start, int duration, boolean touch,
            BooleanSupplier currentWindow) {
        Request request = new Request(touch, currentWindow);
        current = request;
        worker.post(() -> open(request, key, start, duration));
    }

    private boolean allowed(Request request) {
        return current == request && request.window.getAsBoolean() && !CompanionVoiceControls.muted(settings)
                && (!request.touch || CompanionVoiceControls.touchEnabled(settings));
    }

    private void open(Request request, String key, long start, int duration) {
        dispose();
        if (!allowed(request) || manager == null || SystemClock.elapsedRealtime() - start >= duration) return;
        try (FileInputStream stream = new FileInputStream(pack.file(key))) {
            AudioAttributes attributes = new AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_MEDIA)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build();
            MediaPlayer candidate = new MediaPlayer();
            player = candidate;
            candidate.setAudioAttributes(attributes);
            candidate.setOnCompletionListener(done -> {
                if (done != player) return;
                try {
                    if (allowed(request)) report(Event.COMPLETED);
                } finally {
                    finish(done);
                }
            });
            candidate.setOnErrorListener((failed, what, extra) -> {
                finish(failed);
                return true;
            });
            candidate.setOnPreparedListener(ready -> {
                if (player != ready) return;
                long elapsed = SystemClock.elapsedRealtime() - start;
                if (!allowed(request) || elapsed >= duration) {
                    dispose();
                    return;
                }
                try {
                    int length = ready.getDuration();
                    if (length > 0 && elapsed >= length) {
                        dispose();
                        return;
                    }
                    if (elapsed > 0) {
                        ready.setOnSeekCompleteListener(seeked ->
                                start(seeked, request, attributes, start + duration));
                        ready.seekTo(elapsed, MediaPlayer.SEEK_CLOSEST);
                    } else {
                        start(ready, request, attributes, start + duration);
                    }
                } catch (RuntimeException unavailable) {
                    finish(ready);
                }
            });
            candidate.setDataSource(stream.getFD());
            candidate.prepareAsync();
        } catch (IOException | RuntimeException unavailable) {
            // An unavailable voice must not interrupt the independently scheduled body or lip.
            dispose();
        }
    }

    private void start(MediaPlayer ready, Request request, AudioAttributes attributes, long end) {
        if (player != ready) return;
        try {
            if (allowed(request) && SystemClock.elapsedRealtime() < end) {
                AudioFocusRequest attempted = new AudioFocusRequest.Builder(
                        AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK)
                        .setAudioAttributes(attributes).setWillPauseWhenDucked(true)
                        .setOnAudioFocusChangeListener(change -> {
                            if (change < 0) finish(ready);
                        }, worker).build();
                if (manager.requestAudioFocus(attempted) == AudioManager.AUDIOFOCUS_REQUEST_GRANTED) {
                    focus = attempted;
                    if (allowed(request) && SystemClock.elapsedRealtime() < end) {
                        ready.start();
                        report(Event.STARTED);
                        return;
                    }
                }
            }
        } catch (RuntimeException unavailable) {
            // Denial, media loss and a rejected start are silent playback outcomes.
        }
        finish(ready);
    }

    @Override public void stop() {
        current = null;
        worker.post(this::dispose);
    }

    @Override public void release() {
        settings.unregisterOnSharedPreferenceChangeListener(this);
        current = null;
        worker.post(this::dispose);
        thread.quitSafely();
    }

    private void report(Event event) {
        if (observer != null) observer.accept(event);
    }

    private void finish(MediaPlayer source) {
        if (source == player) dispose();
    }

    private void dispose() {
        MediaPlayer old = player;
        AudioFocusRequest held = focus;
        player = null;
        focus = null;
        if (old != null) {
            try {
                old.release();
            } catch (RuntimeException gone) {
                // Still return the exact focus request below.
            }
        }
        if (held != null) {
            try {
                manager.abandonAudioFocusRequest(held);
            } catch (RuntimeException gone) {
                // The media service may already have disappeared.
            }
        }
    }
}
