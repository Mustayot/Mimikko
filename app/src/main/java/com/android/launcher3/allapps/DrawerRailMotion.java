package com.android.launcher3.allapps;

import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.IntConsumer;

/** The donor's ten-frame rail travel, owned by one live section at a time. */
final class DrawerRailMotion {
    private static final int FRAMES = 10;

    private final IntConsumer scrollBy;
    private final Consumer<Runnable> postFrame, removeFrame;
    private Travel active;

    DrawerRailMotion(IntConsumer scrollBy, Consumer<Runnable> postFrame,
            Consumer<Runnable> removeFrame) {
        this.scrollBy = scrollBy;
        this.postFrame = postFrame;
        this.removeFrame = removeFrame;
    }

    void start(int distance, BooleanSupplier stillOwns) {
        stop();
        if (distance == 0) return;
        active = new Travel(distance, stillOwns);
        postFrame.accept(active);
    }

    void stop() {
        Travel retired = active;
        active = null;
        if (retired != null) removeFrame.accept(retired);
    }

    private final class Travel implements Runnable {
        private final BooleanSupplier stillOwns;
        private final int step;
        private int remaining;

        Travel(int distance, BooleanSupplier stillOwns) {
            this.stillOwns = stillOwns;
            remaining = distance;
            step = (int) ((Math.abs((long) distance) + FRAMES - 1) / FRAMES);
        }

        @Override public void run() {
            if (active != this) return;
            if (!stillOwns.getAsBoolean()) {
                stop();
                return;
            }
            // Subtract only the contribution emitted in this frame: no sign flip after the tail.
            int move = Integer.signum(remaining) * (int) Math.min(step, Math.abs((long) remaining));
            remaining -= move;
            scrollBy.accept(move);
            if (active == this && remaining != 0) postFrame.accept(this);
            else if (active == this) active = null;
        }
    }
}
