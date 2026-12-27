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
    // A local startup drift budget, not a tolerance measured against an original recording.
    private static final long START_DRIFT_MS = 80;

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
    private static final class FocusLease {
        AudioFocusRequest platform;
        boolean granted;
        boolean lost;
    }

    private MediaPlayer player;
    private FocusLease focus;
    private Object pendingSeek;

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

    private boolean ownsWindow(Request request) {
        return current == request && !request.line.retired() && request.window.getAsBoolean()
                && current == request;
    }

    private boolean allowed(Request request) {
        return ownsWindow(request) && canSpeak(request.line.source) && ownsWindow(request);
    }

    private boolean allowedToStart(Request request) {
        if (!ownsWindow(request)) return false;
        // The audio-mode query can cross a process boundary. A stale answer
        // must not retire the utterance on a replacement window.
        boolean permitted = canSpeak(request.line.source);
        if (!ownsWindow(request)) return false;
        if (!permitted) request.line.retire();
        return permitted;
    }

    private void open(Request request, String key, long start, int duration) {
        dispose();
        if (!allowedToStart(request) || SystemClock.elapsedRealtime() - start >= duration) return;
        MediaPlayer opening = null;
        try {
            AudioAttributes attributes = new AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_MEDIA)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build();
            MediaPlayer candidate = new MediaPlayer();
            opening = candidate;
            player = candidate;
            candidate.setAudioAttributes(attributes);
            candidate.setOnCompletionListener(done -> retire(done, request));
            candidate.setOnErrorListener((failed, what, extra) -> {
                retire(failed, request);
                return true;
            });
            candidate.setOnPreparedListener(ready -> {
                if (player != ready) return;
                try {
                    if (liveOffset(ready, request, start + duration) < 0) {
                        finish(ready);
                        return;
                    }
                    int length = ready.getDuration();
                    // A seek or focus acquisition may outlive a short clip while the body continues.
                    long end = start + (length > 0 ? Math.min(length, duration) : duration);
                    long elapsed = liveOffset(ready, request, end);
                    if (elapsed < 0) finish(ready);
                    else if (elapsed > 0) seek(ready, request, attributes, end, elapsed, true);
                    else start(ready, request, attributes, end, true);
                } catch (RuntimeException unavailable) {
                    retire(ready, request);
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
            // Construction, binding and prepare failure end only this utterance. Retire
            // it even when a renderer replacement follows, without touching body or lip.
            retire(opening, request);
        }
    }

    private long liveOffset(MediaPlayer ready, Request request, long end) {
        if (player != ready || !allowedToStart(request) || player != ready) return -1;
        long now = SystemClock.elapsedRealtime();
        if (now >= end) {
            // The recording can end before the body order. A new window must
            // not reopen a clip whose actual end we have already observed.
            retire(ready, request);
            return -1;
        }
        return now >= request.line.start ? now - request.line.start : -1;
    }

    private void seek(MediaPlayer ready, Request request, AudioAttributes attributes,
            long end, long offset, boolean mayCorrect) {
        Object ticket = new Object();
        pendingSeek = ticket;
        ready.setOnSeekCompleteListener(seeked -> {
            if (pendingSeek != ticket || player != seeked) return;
            pendingSeek = null;
            start(seeked, request, attributes, end, mayCorrect);
        });
        ready.seekTo(offset, MediaPlayer.SEEK_CLOSEST);
    }

    private static boolean aligned(int position, long elapsed, long length) {
        return position >= 0 && position < length && Math.abs(position - elapsed) <= START_DRIFT_MS;
    }

    private void correct(MediaPlayer ready, Request request, AudioAttributes attributes,
            long end, boolean mayCorrect) {
        abandonFocus(); // Never hold focus across an additional asynchronous seek.
        long elapsed = liveOffset(ready, request, end);
        if (elapsed < 0) finish(ready);
        else if (!mayCorrect) retire(ready, request);
        else {
            try {
                seek(ready, request, attributes, end, elapsed, false);
            } catch (RuntimeException unavailable) {
                retire(ready, request);
            }
        }
    }

    private boolean acquireFocus(MediaPlayer ready, Request request, AudioAttributes attributes,
            FocusLease lease) {
        lease.platform = new AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK)
                .setAudioAttributes(attributes).setWillPauseWhenDucked(true)
                .setOnAudioFocusChangeListener(change -> {
                    if (change >= 0 || focus != lease || player != ready || current != request) return;
                    lease.lost = true;
                    // The window can return before requestAudioFocus finishes. Retire the
                    // utterance now, but leave pending platform cleanup to the reply.
                    request.line.retire();
                    if (lease.granted) finish(ready);
                }, worker).build();
        focus = lease;
        int result;
        try {
            result = manager.requestAudioFocus(lease.platform);
        } catch (RuntimeException unavailable) {
            retire(ready, request);
            return false;
        }
        if (result != AudioManager.AUDIOFOCUS_REQUEST_GRANTED) {
            retire(ready, request);
            return false;
        }
        // A reentrant window replacement can publish another player before the reply. The
        // pending request was never held by that player; return only this original grant.
        if (focus != lease) {
            abandon(lease.platform);
            return false;
        }
        lease.granted = true;
        if (lease.lost) {
            finish(ready);
            return false;
        }
        return true;
    }

    private void start(MediaPlayer ready, Request request, AudioAttributes attributes,
            long end, boolean mayCorrect) {
        if (player != ready || focus != null) return;
        int position;
        try {
            position = ready.getCurrentPosition();
        } catch (RuntimeException unavailable) {
            retire(ready, request);
            return;
        }
        try {
            long elapsed = liveOffset(ready, request, end);
            long length = end - request.line.start;
            if (elapsed >= 0) {
                // OnSeekComplete describes where decoding landed, not how much of the order
                // elapsed while seeking. Body and lip are already on the shared order clock.
                if (!aligned(position, elapsed, length)) {
                    correct(ready, request, attributes, end, mayCorrect);
                    return;
                }
                FocusLease lease = new FocusLease();
                if (!acquireFocus(ready, request, attributes, lease)) return;
                // Focus acquisition can also block. The stopped player's sampled position
                // hasn't advanced; recheck the clock and the exact lease before start.
                elapsed = liveOffset(ready, request, end);
                if (focus != lease || player != ready) return;
                if (elapsed >= 0) {
                    if (aligned(position, elapsed, length)) ready.start();
                    else correct(ready, request, attributes, end, mayCorrect);
                    return;
                }
            }
        } catch (RuntimeException unavailable) {
            retire(ready, request);
            return;
        }
        // Loss of the current lease without a player error need not retire the order.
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
    // A null player denotes a synchronous setup failure before any player could be installed.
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
        player = null;
        pendingSeek = null;
        if (old != null) {
            try {
                old.release();
            } catch (RuntimeException gone) {
                // Still return the exact focus request below.
            }
        }
        abandonFocus();
    }

    private void abandonFocus() {
        FocusLease held = focus;
        focus = null;
        // The synchronous request's caller returns a late grant if this lease was pending.
        if (held != null && held.granted) abandon(held.platform);
    }

    private void abandon(AudioFocusRequest held) {
        try {
            manager.abandonAudioFocusRequest(held);
        } catch (RuntimeException gone) {
            // The media service may already have disappeared.
        }
    }
}
