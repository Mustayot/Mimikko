package org.mimikko.launcher.companion;

/** L3 L2DTargetPoint, one GL owner's smooth drag coordinates. Never admits an input stream. */
final class ClassicGaze {
    private static final float SPEED = 0.17777778f;

    /** The original view matrix before composing model placement or projection. */
    static final class View {
        final float scaleX, scaleY, offsetX, offsetY;

        View(float scaleX, float scaleY, float offsetX, float offsetY) {
            if (!Float.isFinite(scaleX) || !Float.isFinite(scaleY) || scaleX <= 0 || scaleY <= 0
                    || !Float.isFinite(offsetX) || !Float.isFinite(offsetY)) {
                throw new IllegalArgumentException("Original gaze view transform");
            }
            this.scaleX = scaleX;
            this.scaleY = scaleY;
            this.offsetX = offsetX;
            this.offsetY = offsetY;
        }
    }

    /** Last unmasked gaze for one presentation. Only the graphics worker reads or writes it. */
    static final class Drawn {
        private boolean available;
        private float x, y, vx, vy;
    }

    private View view;
    private float targetX, targetY, x, y, vx, vy;
    private long previous;
    private boolean initialized;

    ClassicGaze(View view) { this.view = view; }

    // Keep the tracked point velocity on a view movement, as in L3.
    void position(View current) { view = current; }

    void point(float px, float py, int width, int height) {
        // Live2dView.setupView, aT and aU. Both axes use the device width;
        // remove only view scale/translation, not the separate model placement.
        if (width <= 0 || height <= 0) { center(); return; }
        float tx = ((2f * px - width) / width - view.offsetX) / view.scaleX;
        // The archived setupView really translates +height/2 then scales both axes +2/width.
        // Do not quietly substitute the renderer's Y-up clip conversion for the L3 touch matrix.
        float ty = ((height + 2f * py) / width - view.offsetY) / view.scaleY;
        if (!Float.isFinite(tx) || !Float.isFinite(ty)) { center(); return; }
        targetX = tx;
        targetY = ty;
    }

    void remember(Drawn drawn) {
        drawn.x = x;
        drawn.y = y;
        drawn.vx = vx;
        drawn.vy = vy;
        drawn.available = true;
    }

    void restore(Drawn drawn) {
        if (!drawn.available) return;
        x = drawn.x;
        y = drawn.y;
        vx = drawn.vx;
        vy = drawn.vy;
        // A new texture cannot own the old finger or spend time in the
        // graphics handoff. Its first frame starts at the last displayed pose.
        center();
        restartFrameClock();
    }

    void restartFrameClock() { initialized = false; }

    boolean centered() { return Math.abs(x) < .001f && Math.abs(y) < .001f; }

    void center() { targetX = targetY = 0; }

    float x() { return x; }
    float y() { return y; }

    void update(long now) {
        if (!initialized) {
            initialized = true;
            previous = now;
            return;
        }
        if (now <= previous) return;
        float accel = ((now - previous) * 30f / 1000f) * SPEED / 4.5f;
        previous = now;
        float dx = targetX - x, dy = targetY - y;
        float distance = (float) Math.hypot(dx, dy);
        if (distance == 0 || !Float.isFinite(distance)) return;
        float ax = dx / distance * SPEED - vx, ay = dy / distance * SPEED - vy;
        float magnitude = (float) Math.hypot(ax, ay);
        if (magnitude > accel) {
            ax *= accel / magnitude;
            ay *= accel / magnitude;
        }
        vx += ax;
        vy += ay;
        float maximum = ((float) Math.sqrt(accel * accel + 16f * accel * distance
                - 8f * accel * distance) - accel) * .5f;
        float velocity = (float) Math.hypot(vx, vy);
        if (velocity > maximum) {
            vx *= maximum / velocity;
            vy *= maximum / velocity;
        }
        x += vx;
        y += vy;
    }
}
