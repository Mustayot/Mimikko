package org.mimikko.launcher.planner;

/** L3 ClockView, in centered 260dp design coordinates. Interpolate the rotating mask at
 * each tick instead of allocating two compositing layers on every frame. */
final class AlarmDial {
    private static final float[] WAVE = {1.75f, 1.6827f, 1.551f, 1.452f, 1.32f, 1.21f, 1.1f, 1f};
    private static final int TICKS = 120;
    private static final double STEP = 2 * Math.PI / TICKS;
    private static final float RADIUS = 130 - 1 - 14 * WAVE[0];
    static final float DOT = 6;
    private static final float ORBIT = RADIUS - DOT * 2;
    final float[] lines = new float[TICKS * 4];
    float dotX, dotY;

    AlarmDial() {
        for (int i = 0; i < TICKS; i++) {
            lines[i * 4] = (float) (RADIUS * Math.sin(i * STEP));
            lines[i * 4 + 1] = (float) (-RADIUS * Math.cos(i * STEP));
        }
    }

    static boolean fits(float width, float height, float scale) {
        return Math.hypot(width, height) < 2 * (ORBIT - DOT) * scale;
    }

    void frame(long elapsedMs) {
        float phase = elapsedMs % 60000 / 500f;
        dotX = (float) (ORBIT * Math.sin(phase * STEP));
        dotY = (float) (-ORBIT * Math.cos(phase * STEP));
        for (int i = 0; i < TICKS; i++) {
            float distance = Math.abs(i - phase);
            distance = Math.min(distance, TICKS - distance);
            int n = (int) distance;
            float height = n >= WAVE.length - 1 ? 1
                    : WAVE[n] + (WAVE[n + 1] - WAVE[n]) * (distance - n);
            float scale = 1 + 14 * height / RADIUS;
            lines[i * 4 + 2] = lines[i * 4] * scale;
            lines[i * 4 + 3] = lines[i * 4 + 1] * scale;
        }
    }
}
