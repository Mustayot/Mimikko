package org.mimikko.launcher.companion;

/** L3 AccelHelper's paired axis-delta shake score, local to one current display window. */
final class ClassicShake {
    static final float NORMAL_THRESHOLD = 2f;
    private static final float GRAVITY = 9.80665f;
    // The same normalized sample drives both a threshold event and a continuous pose.
    // Only the current subscription publishes X. Never call UI visibility gates from GL.
    final Tilt tilt = new Tilt();

    static final class Tilt {
        private volatile float target;
        private volatile boolean retired;
        private float limited;
        private float filtered;
        private long previous = -1;

        void retire() { retired = true; }

        /** GL only, once per frame. L3 AccelHelper.update and Live2dModel.update. */
        float degrees(long now) {
            if (retired) return 0f;
            float delta = target - limited;
            limited += Math.max(-.04f, Math.min(.04f, delta));
            float mix = previous < 0 ? .5f
                    : Math.min(.5f, Math.max(0L, now - previous) * .2f * 60f / 1000f);
            previous = Math.max(previous, now);
            filtered = limited * mix + filtered * (1f - mix);
            return 90f * filtered;
        }
    }

    private boolean hasAcceleration;
    private boolean freshMagnetic;
    private float x, y, z, previousX, previousY, previousZ, energy;

    void acceleration(float ax, float ay, float az, int rotation) {
        if (!finite(ax, ay, az)) return;
        x = ax;
        y = ay;
        z = az;
        hasAcceleration = true;
        pair(rotation);
    }

    void magnetic(float mx, float my, float mz, int rotation) {
        if (!finite(mx, my, mz)) return;
        // In L3 the rotation-matrix result is not used for the shake score.
        freshMagnetic = true;
        pair(rotation);
    }

    private void pair(int rotation) {
        if (!hasAcceleration || !freshMagnetic) return;
        freshMagnetic = false;
        float currentX;
        float currentY;
        switch (rotation) {
            case 0: currentX = -x; currentY = -y; break;
            case 1: currentX = y; currentY = -x; break;
            case 2: currentX = x; currentY = y; break;
            case 3: currentX = -y; currentY = x; break;
            default: return;
        }
        currentX /= GRAVITY;
        currentY /= GRAVITY;
        float currentZ = -z / GRAVITY;
        float delta = Math.abs(currentX - previousX) + Math.abs(currentY - previousY)
                + Math.abs(currentZ - previousZ);
        energy = energy * .7f + delta * .3f;
        tilt.target = currentX;
        previousX = currentX;
        previousY = currentY;
        previousZ = currentZ;
    }

    boolean consume() {
        if (!(energy > NORMAL_THRESHOLD)) return false;
        // Clear the score, not the preceding normalized sample. No extra guessed cooldown.
        energy = 0f;
        return true;
    }

    private static boolean finite(float x, float y, float z) {
        return Float.isFinite(x) && Float.isFinite(y) && Float.isFinite(z);
    }
}
