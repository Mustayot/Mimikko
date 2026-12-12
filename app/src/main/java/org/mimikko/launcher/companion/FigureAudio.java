package org.mimikko.launcher.companion;

import android.media.AudioAttributes;
import android.media.AudioFormat;
import android.media.AudioTrack;

import org.mimikko.launcher.companion.ReactionController.Voice;

/** One static clip at a time. Failed starts own their cleanup, even after a partial write. */
final class FigureAudio implements ReactionController.Audio {
    private final short[] pcm = Chirp.samples();
    private AudioTrack track;

    @Override
    public boolean play(Voice voice) {
        if (voice != Voice.CHIRP) return false;
        stop();
        try {
            track = new AudioTrack.Builder()
                    .setAudioAttributes(new AudioAttributes.Builder()
                            .setUsage(AudioAttributes.USAGE_ASSISTANCE_SONIFICATION)
                            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION).build())
                    .setAudioFormat(new AudioFormat.Builder().setSampleRate(Chirp.RATE)
                            .setChannelMask(AudioFormat.CHANNEL_OUT_MONO)
                            .setEncoding(AudioFormat.ENCODING_PCM_16BIT).build())
                    .setTransferMode(AudioTrack.MODE_STATIC)
                    .setBufferSizeInBytes(pcm.length * 2)
                    .build();
            if (track.write(pcm, 0, pcm.length) == pcm.length) {
                track.play();
                return true;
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
        if (track == null) return;
        try {
            if (track.getPlayState() == AudioTrack.PLAYSTATE_PLAYING) track.pause();
        } catch (IllegalStateException unavailable) {
            // Output may already be gone.
        } finally {
            track.release();
            track = null;
        }
    }
}
