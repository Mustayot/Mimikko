package com.android.launcher3;

/** L3 shortcut tile timing. This has no role in swipe recognition. */
final class HomeMenuTiming {
    private HomeMenuTiming() {}

    static int duration(boolean opening, int speed) {
        float factor = speed == 1 ? .75f : speed == 2 ? .6f : 1f;
        return (int) ((opening ? 400 : 300) * factor);
    }

    static int offset(boolean opening, boolean up, float density) {
        return (opening == up ? 1 : -1) * Math.round(70 * density);
    }

    static final class Stagger {
        private final int duration;
        private final int columns;
        private final boolean forward;
        private int row;

        Stagger(int duration, int columns, boolean up) {
            this.duration = duration;
            this.columns = columns;
            forward = up;
        }

        int next(int spanIndex, int spanSize) {
            int column = forward ? spanIndex : columns - spanIndex - spanSize;
            int delay = (int) ((row * .1f + column * .1f) * duration);
            // L3 advances at span zero in both directions and at the end of a forward row.
            if (spanIndex == 0 || (forward && spanIndex + spanSize >= columns)) row++;
            return delay;
        }
    }
}
