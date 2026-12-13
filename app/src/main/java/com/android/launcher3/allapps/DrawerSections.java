package com.android.launcher3.allapps;

import java.util.ArrayList;
import java.util.List;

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

    /** L3 SlideBar maps the current Y band to the same index on down and move. */
    static int band(float y, int height, int size) {
        if (height <= 0 || size <= 0 || !(y >= 0 && y < height)) return -1;
        return Math.min(size - 1, (int) ((double) y * size / height));
    }
}
