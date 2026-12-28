package org.mimikko.launcher.planner;

import android.app.Activity;
import android.content.res.AssetFileDescriptor;
import android.media.AudioAttributes;
import android.media.AudioFocusRequest;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.media.RingtoneManager;
import android.net.Uri;
import android.os.CancellationSignal;
import android.os.Handler;
import android.os.Looper;

import org.mimikko.launcher.companion.ClassicAlarmVoice;

import java.io.IOException;
import java.time.LocalTime;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.function.BooleanSupplier;

/** One bounded foreground signal per focused reminder screen, independent of notification delivery. */
final class AlarmTonePlayback {
    private static final ThreadPoolExecutor READ = bounded(2);
    private static final ThreadPoolExecutor ABORT = bounded(1);
    private static final AudioAttributes ATTRS = new AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_ALARM).setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION).build();
    private static final AudioAttributes SPEECH = new AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_ALARM).setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build();

    private static ThreadPoolExecutor bounded(int threads) {
        ThreadPoolExecutor executor = new ThreadPoolExecutor(threads, threads, 30,
                TimeUnit.SECONDS, new ArrayBlockingQueue<>(2));
        executor.allowCoreThreadTimeOut(true);
        return executor;
    }

    private static final class Load {
        final CancellationSignal cancel = new CancellationSignal();
        volatile boolean retired;
    }

    private final Activity owner;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Runnable stopAtLimit = this::stop;
    private Load loading;
    private MediaPlayer playing;
    private AudioFocusRequest focus;
    private boolean attempted;

    AlarmTonePlayback(Activity owner) { this.owner = owner; }

    void play(AlarmTone tone, BooleanSupplier generation, BooleanSupplier visible, Runnable failed) {
        if (attempted || tone == null || !visible.getAsBoolean()
                || (tone.mode != AlarmTone.Mode.CUSTOM && tone.mode != AlarmTone.Mode.SYSTEM)) return;
        begin(tone, null, generation, visible, failed);
    }

    void playCompanion(AlarmTone tone, ClassicAlarmVoice.Cue cue, BooleanSupplier generation,
            BooleanSupplier visible, Runnable failed) {
        if (attempted || tone == null || tone.mode != AlarmTone.Mode.COMPANION
                || cue == null || !visible.getAsBoolean()) return;
        LocalTime opening = LocalTime.now();
        ClassicAlarmVoice.Clip clip = ClassicAlarmVoice.select(owner, cue, opening);
        BooleanSupplier permitted = clip != null ? () -> clip.canStart(owner)
                : ClassicAlarmVoice.nightDefault(owner, cue, opening);
        if (permitted == null) {
            // No later retry or substitute voice for this occurrence.
            attempted = true;
            return;
        }
        BooleanSupplier allowed = () -> visible.getAsBoolean() && permitted.getAsBoolean()
                && visible.getAsBoolean();
        if (allowed.getAsBoolean()) {
            // The night branch uses the existing Android system-alarm worker without
            // rewriting the saved Companion mode or acquiring a new source grant.
            AlarmTone source = clip != null ? tone : AlarmTone.restore(AlarmTone.Mode.SYSTEM.code, null, null);
            begin(source, clip, generation, allowed, failed);
        } else attempted = true;
    }

    private void begin(AlarmTone tone, ClassicAlarmVoice.Clip clip, BooleanSupplier generation,
            BooleanSupplier visible, Runnable failed) {
        attempted = true;
        AudioAttributes attributes = clip == null ? ATTRS : SPEECH;
        Load ticket = new Load();
        loading = ticket;
        try {
            READ.execute(() -> prepare(ticket, tone, clip, attributes, generation, visible, failed));
        } catch (RejectedExecutionException saturated) {
            loading = null;
            if (visible.getAsBoolean()) failed.run();
        }
    }

    private void prepare(Load ticket, AlarmTone tone, ClassicAlarmVoice.Clip clip,
            AudioAttributes attributes, BooleanSupplier generation, BooleanSupplier visible, Runnable failed) {
        MediaPlayer result = null;
        try {
            if (ticket.retired) return;
            if (!generation.getAsBoolean()) throw new IOException();
            if (clip != null) {
                result = new MediaPlayer();
                result.setAudioAttributes(attributes);
                clip.bind(result);
                if (!ticket.retired) result.prepare();
            } else {
                Uri source = tone.mode == AlarmTone.Mode.CUSTOM
                        ? Uri.parse(tone.source)
                        : RingtoneManager.getActualDefaultRingtoneUri(owner, RingtoneManager.TYPE_ALARM);
                if (source == null || ticket.retired || !generation.getAsBoolean()) throw new IOException();
                if (tone.mode == AlarmTone.Mode.CUSTOM && !AlarmToneGrants.hasRead(owner.getContentResolver(), source)) {
                    throw new IOException();
                }
                try (AssetFileDescriptor descriptor = owner.getContentResolver()
                        .openAssetFileDescriptor(source, "r", ticket.cancel)) {
                    if (descriptor == null || ticket.retired) throw new IOException();
                    result = new MediaPlayer();
                    result.setAudioAttributes(attributes);
                    if (descriptor.getDeclaredLength() >= 0) {
                        result.setDataSource(descriptor.getFileDescriptor(), descriptor.getStartOffset(),
                                descriptor.getDeclaredLength());
                    } else if (descriptor.getStartOffset() == 0) {
                        result.setDataSource(descriptor.getFileDescriptor());
                    } else {
                        throw new IOException();
                    }
                    if (!ticket.retired) result.prepare();
                }
            }
        } catch (RuntimeException | IOException unavailable) {
            dispose(result);
            result = null;
        }
        MediaPlayer prepared = result;
        if (ticket.retired) dispose(prepared);
        else main.post(() -> ready(ticket, prepared, attributes, visible, failed));
    }

    private void ready(Load ticket, MediaPlayer player, AudioAttributes attributes,
            BooleanSupplier visible, Runnable failed) {
        if (loading != ticket || ticket.retired) {
            dispose(player);
            return;
        }
        loading = null;
        if (!visible.getAsBoolean()) {
            dispose(player);
            return;
        }
        if (player == null) {
            failed.run();
            return;
        }
        playing = player;
        try {
            AudioManager audio = owner.getSystemService(AudioManager.class);
            if (audio == null) throw new IllegalStateException();
            AudioFocusRequest requested = new AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN_TRANSIENT)
                    .setAudioAttributes(attributes)
                    .setOnAudioFocusChangeListener(change -> {
                        if (change < 0 && playing == player) stop();
                    }, main).build();
            if (audio.requestAudioFocus(requested) != AudioManager.AUDIOFOCUS_REQUEST_GRANTED) {
                throw new IllegalStateException();
            }
            focus = requested;
            player.setOnCompletionListener(done -> { if (playing == done) stop(); });
            player.setOnErrorListener((broken, what, extra) -> {
                if (playing == broken) {
                    stop();
                    if (visible.getAsBoolean()) failed.run();
                }
                return true;
            });
            if (!visible.getAsBoolean()) stop();
            else {
                player.start();
                main.postDelayed(stopAtLimit, 30_000L);
            }
        } catch (RuntimeException unavailable) {
            stop();
            if (visible.getAsBoolean()) failed.run();
        }
    }

    void stop() {
        main.removeCallbacks(stopAtLimit);
        Load ticket = loading;
        loading = null;
        if (ticket != null) {
            ticket.retired = true;
            try {
                ABORT.execute(ticket.cancel::cancel);
            } catch (RejectedExecutionException saturated) {
                // No queued playback can survive a retired ticket, even if a provider stalls.
            }
        }
        MediaPlayer player = playing;
        playing = null;
        dispose(player);
        AudioFocusRequest current = focus;
        focus = null;
        if (current != null) {
            try {
                AudioManager audio = owner.getSystemService(AudioManager.class);
                if (audio != null) audio.abandonAudioFocusRequest(current);
            } catch (RuntimeException unavailable) {
                // The retired player is already released.
            }
        }
    }

    private static void dispose(MediaPlayer player) {
        if (player == null) return;
        try {
            player.release();
        } catch (RuntimeException unavailable) {
            // The playback owner is already revoked.
        }
    }
}
