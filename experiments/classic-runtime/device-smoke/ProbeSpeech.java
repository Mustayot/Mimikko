package org.mimikko.launcher.companion;

import android.media.AudioAttributes;
import android.media.AudioFocusRequest;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.os.SystemClock;

import java.io.FileInputStream;
import java.io.IOException;
import java.util.function.BooleanSupplier;

/** Test-only MediaPlayer oracle for the generated tone, not production ClassicVoice instrumentation. */
final class ProbeSpeech implements ClassicPerformer.Speaker {
    private final ClassicPack pack;
    private final AudioManager audio;
    private final BooleanSupplier mayPlay;
    private final Runnable attempted;
    private final Runnable started;
    private final Runnable completed;
    private final Runnable failed;
    private MediaPlayer player;
    private AudioFocusRequest focus;

    ProbeSpeech(ClassicPack pack, AudioManager audio, BooleanSupplier mayPlay, Runnable attempted,
            Runnable started, Runnable completed, Runnable failed) {
        this.pack = pack;
        this.audio = audio;
        this.mayPlay = mayPlay;
        this.attempted = attempted;
        this.started = started;
        this.completed = completed;
        this.failed = failed;
    }

    @Override public void play(String key, long start, int duration, ClassicPerformer.VoiceSource source,
            BooleanSupplier currentWindow) {
        attempted.run();
        stop();
        if (!mayPlay.getAsBoolean() || !currentWindow.getAsBoolean()) return;
        AudioAttributes attrs = new AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_MEDIA)
                .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC).build();
        try (FileInputStream stream = new FileInputStream(pack.file(key))) {
            MediaPlayer probe = new MediaPlayer();
            player = probe;
            probe.setAudioAttributes(attrs);
            probe.setDataSource(stream.getFD());
            probe.setOnPreparedListener(ready -> {
                if (ready != player) return;
                if (!mayPlay.getAsBoolean() || !currentWindow.getAsBoolean()
                        || SystemClock.elapsedRealtime() - start >= duration) {
                    stop();
                    return;
                }
                try {
                    AudioFocusRequest request = new AudioFocusRequest.Builder(
                            AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK)
                            .setAudioAttributes(attrs).build();
                    if (audio.requestAudioFocus(request) != AudioManager.AUDIOFOCUS_REQUEST_GRANTED) {
                        fail();
                        return;
                    }
                    focus = request;
                    ready.start();
                    started.run();
                } catch (RuntimeException error) {
                    fail();
                }
            });
            probe.setOnCompletionListener(done -> {
                if (done == player) {
                    completed.run();
                    stop();
                }
            });
            probe.setOnErrorListener((errorPlayer, what, extra) -> {
                if (errorPlayer == player) fail();
                return true;
            });
            probe.prepareAsync();
        } catch (IOException | RuntimeException error) {
            fail();
        }
    }

    private void fail() {
        failed.run();
        stop();
    }

    @Override public void stop() {
        MediaPlayer active = player;
        AudioFocusRequest held = focus;
        player = null;
        focus = null;
        try {
            if (active != null) active.release();
        } finally {
            if (held != null) audio.abandonAudioFocusRequest(held);
        }
    }

    @Override public void release() { stop(); }
}
