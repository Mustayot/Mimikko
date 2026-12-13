package com.android.launcher3.allapps;

import java.util.ArrayList;
import java.util.List;
import java.util.function.IntUnaryOperator;

/** Projection of the populated drawer section list, with one entry per visible label. */
final class DrawerSections {
    private DrawerSections() {}

    static List<String> labels(List<String> sections, boolean filtering) {
        List<String> labels = new ArrayList<>();
        if (!filtering) {
            for (String name : sections) {
                if (name != null && !name.isEmpty() && !labels.contains(name)) labels.add(name);
            }
        }
        return labels;
    }

    /** Wrap the measured '#' glyph plus one interval per label, up to the inset-safe space. */
    static int height(int size, int glyph, int interval, int available) {
        return Math.min(Math.max(available, 0), size * (glyph + interval));
    }

    /** Weighted children can absorb rounding remainders unevenly. Use their actual bounds. */
    static int band(float y, int size, IntUnaryOperator top, IntUnaryOperator bottom) {
        for (int i = 0; i < size; i++) {
            if (y >= top.applyAsInt(i) && y < bottom.applyAsInt(i)) return i;
        }
        return -1;
    }
}
