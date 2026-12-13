package com.android.launcher3;

/** L3 shortcut tile timing. This has no role in swipe recognition. */
final class HomeMenuTiming {
    private HomeMenuTiming() {}

    static int duration(boolean opening, int speed) {
        float factor = speed == 1 ? .75f : speed == 2 ? .6f : 1f;
        return (int) ((opening ? 400 : 300) * factor);
    }

    static int offset(boolean up, float density) {
        return (up ? 1 : -1) * Math.round(70 * density);
    }

    static int delay(int duration, int child, int first, int visible, int columns,
            boolean opening, boolean up) {
        int index = child + first % columns;
        int row = index / columns;
        int column = index % columns;
        if (opening != up) {
            row = (first % columns + visible - 1) / columns - row;
            column = columns - 1 - column;
        }
        return (int) ((row * .1f + column * .1f) * duration);
    }
}
