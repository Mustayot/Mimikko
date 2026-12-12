package org.mimikko.launcher.companion;

import org.mimikko.launcher.companion.ReactionController.Hit;

/** The model can claim a tap or a two-pointer color choice, never a one-finger swipe. */
final class HomeTouch {
    enum Result { NONE, HEAD, BODY, EDIT, TEAL, PLUM }

    private final int slop;
    private final int holdMs;
    private Hit pending = Hit.MISS;
    private float x, y, span;
    private long downTime;
    private boolean pinching;
    private Result color = Result.NONE;

    HomeTouch(int slop, int holdMs) {
        this.slop = slop;
        this.holdMs = holdMs;
    }

    boolean down(Hit target, float x, float y, long time) {
        cancel();
        pending = target;
        this.x = x;
        this.y = y;
        downTime = time;
        return target != Hit.MISS;
    }

    void move(float x, float y) {
        if (!pinching && Math.hypot(x - this.x, y - this.y) > slop) cancel();
    }

    void secondPointer(float distance) {
        if (pending == Hit.MISS || pinching) {
            cancel();
            return;
        }
        pinching = true;
        span = distance;
    }

    void scale(float distance) {
        if (pinching && Math.abs(distance - span) > 2 * slop) {
            color = distance > span ? Result.TEAL : Result.PLUM;
        }
    }

    Result hold() {
        if (pending == Hit.MISS || pinching) return Result.NONE;
        cancel();
        return Result.EDIT;
    }

    Result up(float x, float y, long time) {
        move(x, y);
        Result result = Result.NONE;
        if (pinching) {
            result = color;
        } else if (pending != Hit.MISS && time >= downTime && time - downTime < holdMs) {
            result = pending == Hit.HEAD ? Result.HEAD : Result.BODY;
        }
        cancel();
        return result;
    }

    void cancel() {
        pending = Hit.MISS;
        pinching = false;
        color = Result.NONE;
    }
}
