package com.android.launcher3;

/** L3 M84 layout anchors, deliberately independent of secret values or sessions. */
final class HiddenGateGeometry {
    static final int COLUMNS = 3, PIN_ROWS = 4, PIN_DOTS = 4;
    static final int DOT_DIAMETER_DP = 12, DOT_ROW_DP = 14;
    static final int KEY_DIAMETER_DP = 40, KEY_LABEL_SP = 27;
    static final int EDGE_STROKE_DP = 1, MIN_TARGET_DP = 48, ACTION_MIN_DP = 100;

    private HiddenGateGeometry() { }

    static int keypadWidth(int available, int minTarget, int maximum) {
        return Math.min(available, Math.min(maximum,
                Math.max(COLUMNS * minTarget, Math.round(available * 0.76f))));
    }

    static int keypadRow(int width, int minimum, int fontMinimum) {
        return Math.max(Math.round(width / (float) COLUMNS), Math.max(minimum, fontMinimum));
    }

    static float dotCenter(int index, float width) {
        return width * (0.25f + (index + 0.5f) * 0.5f / PIN_DOTS);
    }

    static int dotCount(int value) {
        return Math.max(0, Math.min(PIN_DOTS, value));
    }
}
