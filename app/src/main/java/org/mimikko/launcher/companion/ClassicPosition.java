package org.mimikko.launcher.companion;

/** One L3 two-finger move sequence. The UI thread hands immutable views to the GL owner. */
final class ClassicPosition {
    private static final float MIN = .6f;
    private static final float MAX = 2.2f;
    private static final float LIMIT = 8f;
    private final int width, height;
    private final boolean foreground;
    private float lastX, lastY, otherX, otherY, distance;
    private ClassicGaze.View view;

    ClassicPosition(ClassicGaze.View initial, int width, int height, boolean foreground) {
        this.view = initial;
        this.width = width;
        this.height = height;
        this.foreground = foreground;
    }

    // Live2dView.onTouchEvent ignores POINTER_DOWN. The first two-finger MOVE
    // establishes a new separation; never measure from the previous single finger.
    ClassicGaze.View move(float x, float y, float x2, float y2) {
        float next = (float) Math.hypot(x - x2, y - y2);
        if (!Float.isFinite(next) || width <= 0 || height <= 0) return null;
        boolean relative = distance > 0;
        if (relative || foreground) {
            float scale = relative
                    ? clamp(view.scaleX * (float) Math.pow(next / distance, .75), MIN, MAX) : view.scaleX;
            float factor = scale / view.scaleX;
            float dx = relative ? common(x - lastX, x2 - otherX) * 2f / width : 0;
            float dy = relative ? common(lastY - y, otherY - y2) * 2f / width : 0;
            // The direct L3 view also applies its edge bounds on the first,
            // neutral two-finger MOVE. Home keeps the workspace's first-sample behavior.
            float reach = LIMIT * scale;
            float boundX = Math.max(0, reach - 1);
            float boundY = reach - (float) height / width;
            float tx = clamp(view.offsetX * factor + dx, -boundX, boundX);
            float ty;
            if (foreground && boundY < 0) {
                // L3 checks the lower Y edge then the upper. If both cannot
                // fit, the upper edge wins, within the supported saved range.
                ty = Math.max(-reach, boundY);
            } else {
                float bound = Math.max(0, boundY);
                ty = clamp(view.offsetY * factor + dy, -bound, bound);
            }
            if (scale != view.scaleX || tx != view.offsetX || ty != view.offsetY) {
                view = new ClassicGaze.View(scale, scale, tx, ty);
            }
        }
        distance = next;
        lastX = x; lastY = y; otherX = x2; otherY = y2;
        return view;
    }

    // TouchManager.B: opposite motion is zoom only; do not average unequal deltas.
    private static float common(float a, float b) {
        if (a > 0 != (b > 0)) return 0;
        return Math.copySign(Math.min(Math.abs(a), Math.abs(b)), a);
    }

    private static float clamp(float value, float low, float high) {
        return Math.max(low, Math.min(high, value));
    }

    static boolean movable(ClassicGaze.View view) {
        return view != null && view.scaleX == view.scaleY && view.scaleX >= MIN && view.scaleX <= MAX
                && Math.abs(view.offsetX) <= LIMIT * view.scaleX
                && Math.abs(view.offsetY) <= LIMIT * view.scaleY;
    }

    // Replace only the original view factor of V*M, keeping the model and the
    // pinned base untouched. A single published matrix drives both drawing and hits.
    static void apply(float[] matrix, ClassicGaze.View base, ClassicGaze.View current) {
        if (base == current) return;
        float ratio = current.scaleX / base.scaleX;
        float x = current.offsetX - base.offsetX * ratio;
        float y = current.offsetY - base.offsetY * ratio;
        for (int i = 0; i < 16; i += 4) {
            matrix[i] = matrix[i] * ratio + matrix[i + 3] * x;
            matrix[i + 1] = matrix[i + 1] * ratio + matrix[i + 3] * y;
        }
    }
}
