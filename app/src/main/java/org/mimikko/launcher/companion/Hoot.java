package org.mimikko.launcher.companion;

/** Original two-note owl call. Timings in ms, not inferred from the speaker or microphone. */
final class Hoot {
    static final int DURATION_MS = 420;
    private static final int FIRST_END = 160;
    private static final int SECOND_START = 210;

    static short[] samples() {
        short[] pcm = new short[Chirp.RATE * DURATION_MS / 1000];
        note(pcm, 0, FIRST_END, 430, 560);
        note(pcm, SECOND_START, DURATION_MS, 490, 310);
        return pcm;
    }

    private static void note(short[] pcm, int start, int end, int from, int to) {
        int offset = start * Chirp.RATE / 1000;
        int length = (end - start) * Chirp.RATE / 1000;
        for (int i = 0; i < length; i++) {
            double t = (double) i / Chirp.RATE;
            double u = (double) i / (length - 1);
            double phase = 2 * Math.PI * t * (from + (to - from) * u / 2);
            double envelope = Math.sin(Math.PI * u);
            pcm[offset + i] = (short) (4600 * envelope
                    * (Math.sin(phase) + 0.18 * Math.sin(2 * phase)));
        }
    }

    static boolean mouthOpen(long elapsed) {
        return (elapsed >= 15 && elapsed < FIRST_END - 15)
                || (elapsed >= SECOND_START + 15 && elapsed < DURATION_MS - 15);
    }
}
