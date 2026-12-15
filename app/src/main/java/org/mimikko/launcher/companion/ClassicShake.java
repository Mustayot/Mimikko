package org.mimikko.launcher.companion;

/** L3 AccelHelper's paired axis-delta shake score, local to one current display window. */
final class ClassicShake {
    static final float NORMAL_THRESHOLD = 2f;
    private static final float GRAVITY = 9.80665f;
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
