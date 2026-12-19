package org.mimikko.launcher.planner;

/** Finite movement on a cyclic row index; no elapsed or stored sound state. */
final class AlarmToneWheelState {
    private AlarmToneWheelState() { }

    static int wrap(int row, int count) {
        int residue = row % count;
        return residue < 0 ? residue + count : residue;
    }

    static int roundRows(float pixels, float rowHeight, int limit) {
        if (!Float.isFinite(pixels) || !Float.isFinite(rowHeight) || rowHeight <= 0) return 0;
        float magnitude = Math.min(limit, Math.abs(pixels) / rowHeight);
        int whole = (int) magnitude;
        int rows = magnitude - whole > .5f ? whole + 1 : whole;
        return pixels < 0 ? -rows : rows;
    }
}
