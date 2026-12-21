package org.mimikko.launcher.companion;

import android.content.SharedPreferences;
import android.media.AudioAttributes;
import android.media.AudioFocusRequest;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.media.MediaDataSource;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;

import java.util.function.BooleanSupplier;
import java.util.function.ObjIntConsumer;

/** Local speech only. All player and focus state belongs to one media looper. */
final class ClassicVoice implements ClassicPerformer.Speaker,
        SharedPreferences.OnSharedPreferenceChangeListener {
    private final ClassicPack pack;
    private final SharedPreferences settings;
    private final AudioManager manager;
    private final HandlerThread thread = new HandlerThread("ClassicVoice");
    private final Handler worker;
    private volatile Request current;

    private static final class Request {
        final ClassicPerformer.Speech line;
        final BooleanSupplier window;

        Request(ClassicPerformer.Speech line, BooleanSupplier window) {
            this.line = line;
            this.window = window;
        }
    }
    private MediaPlayer player;
    private AudioFocusRequest focus;

    ClassicVoice(ClassicPack pack, AudioManager manager, SharedPreferences settings) {
        this.settings = settings;
        this.pack = pack;
        this.manager = manager;
        boolean registering = false;
        try {
            thread.start();
            worker = new Handler(thread.getLooper());
            registering = true;
            settings.registerOnSharedPreferenceChangeListener(this);
        } catch (RuntimeException | Error failure) {
            // Registration can fail after adding the listener. Unwind even a partial voice.
            if (registering) {
                try {
                    settings.unregisterOnSharedPreferenceChangeListener(this);
                } catch (RuntimeException | Error cleanup) {
                    if (cleanup != failure) failure.addSuppressed(cleanup);
                }
            }
            try {
                thread.quitSafely();
            } catch (RuntimeException | Error cleanup) {
                if (cleanup != failure) failure.addSuppressed(cleanup);
            }
            throw failure;
        }
    }

    @Override public void onSharedPreferenceChanged(SharedPreferences prefs, String key) {
        Request request = current;
        if (request != null && !allowed(request)) stop();
    }

    @Override public void play(String key, long start, int duration, ClassicPerformer.VoiceSource source,
            BooleanSupplier currentWindow) {
        play(new ClassicPerformer.Speech(key, start, duration, source), currentWindow);
    }

    @Override public void play(ClassicPerformer.Speech line, BooleanSupplier currentWindow) {
        if (line.retired()) return;
        Request request = new Request(line, currentWindow);
        current = request;
        worker.post(() -> open(request, line.key, line.start, line.duration));
    }

    static boolean allows(SharedPreferences settings, ClassicPerformer.VoiceSource source) {
        if (CompanionVoiceControls.muted(settings)) return false;
        switch (source) {
            case TOUCH: return CompanionVoiceControls.touchEnabled(settings);
            case APP_LAUNCH: return CompanionVoiceControls.appVoiceEnabled(settings);
            case SHAKE: return CompanionVoiceControls.shakeEnabled(settings);
            case NETWORK: return CompanionVoiceControls.systemNoticesEnabled(settings)
                    && CompanionVoiceControls.networkEnabled(settings);
            case BATTERY: return CompanionVoiceControls.systemNoticesEnabled(settings)
                    && CompanionVoiceControls.batteryEnabled(settings);
            default: return true;
        }
    }

    // L3 ServantControllerService suppresses speech while ringing or in a call.
    // Audio mode is a provisional local signal, not access to private telephony state.
    boolean canSpeak(ClassicPerformer.VoiceSource source) {
        try {
            return manager != null && allows(settings, source)
                    && manager.getMode() == AudioManager.MODE_NORMAL;
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    private boolean allowed(Request request) {
        // The mode query can cross a process boundary. Recheck the request and lease afterwards.
        return current == request && !request.line.retired() && canSpeak(request.line.source)
                && current == request && !request.line.retired() && request.window.getAsBoolean();
    }

    private void open(Request request, String key, long start, int duration) {
        dispose();
        if (!allowed(request) || SystemClock.elapsedRealtime() - start >= duration) return;
        try {
            AudioAttributes attributes = new AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_MEDIA)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build();
            MediaPlayer candidate = new MediaPlayer();
            player = candidate;
            candidate.setAudioAttributes(attributes);
            candidate.setOnCompletionListener(done -> retire(done, request));
            candidate.setOnErrorListener((failed, what, extra) -> {
                retire(failed, request);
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
                    // A seek or focus acquisition may outlive a short clip while the body continues.
                    long end = start + (length > 0 ? Math.min(length, duration) : duration);
                    if (elapsed > 0) {
                        ready.setOnSeekCompleteListener(seeked ->
                                start(seeked, request, attributes, end));
                        ready.seekTo(elapsed, MediaPlayer.SEEK_CLOSEST);
                    } else {
                        start(ready, request, attributes, end);
                    }
                } catch (RuntimeException unavailable) {
                    finish(ready);
                }
            });
            int size = pack.size(key);
            candidate.setDataSource(new MediaDataSource() {
                @Override public int readAt(long position, byte[] buffer, int offset, int length) {
                    return pack.readAt(key, position, buffer, offset, length);
                }
                @Override public long getSize() { return size; }
                @Override public void close() { /* This immutable snapshot owns no external handle. */ }
            });
            candidate.prepareAsync();
        } catch (RuntimeException unavailable) {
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
                            if (change < 0) retire(ready, request);
                        }, worker).build();
                if (manager.requestAudioFocus(attempted) == AudioManager.AUDIOFOCUS_REQUEST_GRANTED) {
                    focus = attempted;
                    if (allowed(request) && SystemClock.elapsedRealtime() < end) {
                        ready.start();
                        return;
                    }
                } else {
                    retire(ready, request);
                    return;
                }
            }
        } catch (RuntimeException unavailable) {
            // Denial, media loss and a rejected start are silent playback outcomes.
        }
        finish(ready);
    }

    /** Opt-in, read-only trial sample on the owning looper. Never exposes the player or output audio. */
    void observeTouchPosition(ObjIntConsumer<Object> sample) {
        Request requested = current;
        if (requested == null || requested.line.source != ClassicPerformer.VoiceSource.TOUCH) return;
        worker.post(() -> {
            MediaPlayer active = player;
            if (active == null || !allowed(requested)) return;
            int position;
            try {
                if (!active.isPlaying()) return;
                position = active.getCurrentPosition();
            } catch (IllegalStateException unavailable) {
                return;
            }
            if (position >= 0 && player == active && allowed(requested)) sample.accept(requested, position);
        });
    }

    @Override public void stop() {
        current = null;
        worker.post(this::dispose);
    }

    @Override public void release() {
        current = null;
        try {
            settings.unregisterOnSharedPreferenceChangeListener(this);
        } finally {
            try {
                worker.post(this::dispose);
            } finally {
                thread.quitSafely();
            }
        }
    }

    // A terminal platform event ends this utterance across window replacement. Window loss alone
    // remains recoverable; a stale callback cannot retire another order or a newer player.
    private void retire(MediaPlayer source, Request request) {
        if (player != source) return;
        if (current == request) request.line.retire();
        dispose();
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
