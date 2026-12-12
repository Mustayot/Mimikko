package org.mimikko.launcher.companion;

import android.content.Context;
import android.media.AudioAttributes;
import android.media.AudioFocusRequest;
import android.media.AudioFormat;
import android.media.AudioManager;
import android.media.AudioTrack;
import android.os.Handler;
import android.os.Looper;

import org.mimikko.launcher.companion.ReactionController.Voice;

/** One static cue. A late focus loss may only release the output that requested it. */
final class FigureAudio implements ReactionController.Audio {
    private final AudioManager manager;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private short[] pcm;
    private AudioTrack track;
    private AudioFocusRequest focus;

    FigureAudio(Context context) {
        manager = context.getApplicationContext().getSystemService(AudioManager.class);
    }

    void setClip(short[] pcm) {
        this.pcm = pcm;
    }

    @Override
    public boolean play(Voice voice) {
        stop();
        if (voice == Voice.NONE || manager == null) return false;
        if (pcm == null) pcm = Chirp.samples(); // The standalone preview uses the original chirp.
        try {
            AudioAttributes attributes = new AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_ASSISTANCE_SONIFICATION)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION).build();
            AudioTrack cue = new AudioTrack.Builder()
                    .setAudioAttributes(attributes)
                    .setAudioFormat(new AudioFormat.Builder().setSampleRate(Chirp.RATE)
                            .setChannelMask(AudioFormat.CHANNEL_OUT_MONO)
                            .setEncoding(AudioFormat.ENCODING_PCM_16BIT).build())
                    .setTransferMode(AudioTrack.MODE_STATIC)
                    .setBufferSizeInBytes(pcm.length * 2)
                    .build();
            track = cue;
            if (cue.write(pcm, 0, pcm.length) == pcm.length) {
                focus = new AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK)
                        .setAudioAttributes(attributes)
                        .setWillPauseWhenDucked(true)
                        .setOnAudioFocusChangeListener(change -> {
                            if (change < 0 && track == cue) stop();
                        }, ui).build();
                if (manager.requestAudioFocus(focus) == AudioManager.AUDIOFOCUS_REQUEST_GRANTED) {
                    cue.play();
                    return true;
                }
            }
        } catch (UnsupportedOperationException | IllegalArgumentException
                | IllegalStateException | SecurityException unavailable) {
            // Optional output. Body motion and lip timing must still finish.
        }
        stop();
        return false;
    }

    @Override
    public void stop() {
        AudioTrack old = track;
        if (old == null) return;
        track = null;
        try {
            if (old.getPlayState() == AudioTrack.PLAYSTATE_PLAYING) old.pause();
        } catch (IllegalStateException unavailable) {
            // Output may already be gone.
        } finally {
            old.release();
            if (focus != null) {
                manager.abandonAudioFocusRequest(focus);
                focus = null;
            }
        }
    }
}
