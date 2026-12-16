package org.mimikko.launcher.planner;

/** M217: one physical-right action tray. Never turn a drag into either edit or delete. */
final class RosterRowGesture {
    enum Axis { WAIT, SWIPE, OTHER }
    private float downX, downY;
    private boolean beganOpen;
    private Axis axis = Axis.OTHER;

    void start(float x, float y, boolean open) {
        downX = x;
        downY = y;
        beganOpen = open;
        axis = Axis.WAIT;
    }

    Axis move(float x, float y, int slop) {
        if (axis != Axis.WAIT) return axis;
        float dx = x - downX, dy = Math.abs(y - downY);
        if (Math.abs(dx) <= slop && dy <= slop) return axis;
        axis = Math.abs(dx) > dy && (dx < 0 || beganOpen) ? Axis.SWIPE : Axis.OTHER;
        return axis;
    }

    boolean tap(float x, float y, int slop) {
        return axis == Axis.WAIT && Math.abs(x - downX) <= slop && Math.abs(y - downY) <= slop;
    }

    float offset(float x, int width) {
        return Math.max(0, Math.min(width, (beganOpen ? width : 0) + downX - x));
    }

    boolean settle(float x, int width) {
        return axis == Axis.SWIPE && width > 0 ? offset(x, width) >= width / 2f : beganOpen;
    }

    void cancel() {
        axis = Axis.OTHER;
    }
}
