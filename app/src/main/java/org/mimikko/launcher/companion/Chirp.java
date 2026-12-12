package org.mimikko.launcher.companion;

/** Original 180 ms rising sine sweep, mono signed PCM16. No recording or media input. */
final class Chirp {
    static final int RATE = 24000;

    static short[] samples() {
        short[] pcm = new short[RATE * 180 / 1000];
        for (int i = 0; i < pcm.length; i++) {
            double t = (double) i / RATE;
            double amplitude = Math.sin(Math.PI * i / (pcm.length - 1));
            double phase = 2 * Math.PI * (520 * t + 900 * t * t);
            pcm[i] = (short) (5200 * amplitude * Math.sin(phase));
        }
        return pcm;
    }
}
