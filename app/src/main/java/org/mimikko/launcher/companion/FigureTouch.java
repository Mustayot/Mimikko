package org.mimikko.launcher.companion;

import org.mimikko.launcher.companion.ReactionController.Gesture;
import org.mimikko.launcher.companion.ReactionController.Hit;

/** Single pointer, one terminal classification. The host supplies platform distances and times. */
final class FigureTouch {
    private final int slop;
    private final int minSpeed;
    private final int holdMs;
    private float x, y;
    private long start;
    private boolean moved;
    private Hit hit = Hit.MISS;

    FigureTouch(int slop, int minSpeed, int holdMs) {
        this.slop = slop;
        this.minSpeed = minSpeed;
        this.holdMs = holdMs;
    }

    boolean down(Hit area, float x, float y, long time) {
        this.x = x;
        this.y = y;
        start = time;
        moved = false;
        hit = area;
        return area != Hit.MISS;
    }

    void move(float x, float y) {
        moved |= distance(x, y) > slop;
    }

    void cancel() {
        hit = Hit.MISS;
    }

    ReactionController.Command up(float x, float y, long time, ReactionController controller,
            boolean hasTrack) {
        Hit target = hit;
        cancel();
        long elapsed = time - start;
        if (target == Hit.MISS || elapsed < 0 || elapsed >= holdMs) return null;
        double distance = distance(x, y);
        if (!moved && distance <= slop) return controller.react(target, Gesture.TAP, hasTrack);
        if (elapsed > 0 && distance >= 3 * slop && distance * 1000 / elapsed >= minSpeed) {
            return controller.react(target, Gesture.FLICK, hasTrack);
        }
        return null;
    }

    private double distance(float x, float y) {
        return Math.hypot(x - this.x, y - this.y);
    }
}
