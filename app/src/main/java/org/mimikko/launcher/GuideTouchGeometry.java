package org.mimikko.launcher;

/** Allocate real hit padding without moving the visible selector rows apart. */
final class GuideTouchGeometry {
    private GuideTouchGeometry() {}

    static int edgePadding(int targetHeight, int visibleHeight) {
        return Math.max(0, (targetHeight - visibleHeight + 1) / 2);
    }

    static int selectorOutsidePadding(int target, int visible, int gap, int titleGap) {
        // The first/last rows can use outside space; never steal the heading's space.
        return Math.max(0, Math.min(titleGap, target - visible - gap / 2));
    }

    static int selectorTop(int index, int gap, int outside) {
        return index == 0 ? outside : (gap + 1) / 2;
    }

    static int selectorBottom(int index, int count, int gap, int outside) {
        return index == count - 1 ? outside : gap / 2;
    }
}
