package com.android.launcher3;

/** M266 coordinates in the available Home rectangle. The anchor is the hit box's top left. */
final class FloatingBounds {
    final int width;
    final int height;
    final int left;
    final int right;
    final int bottom;

    FloatingBounds(int width, int height, int size, int offset) {
        this.width = width;
        this.height = height;
        left = Math.min(offset, (width - size) / 2);
        right = width - size - left;
        bottom = height - size;
    }

    static boolean drag(float dx, float dy, int slop) {
        return Math.abs(dx) > slop / 2 || Math.abs(dy) > slop / 2;
    }

    int x(float pointer, float grab) {
        return Math.max(left, Math.min(right, (int) (pointer - grab)));
    }

    int y(float pointer, float grab) {
        return Math.max(0, Math.min(bottom, (int) (pointer - grab)));
    }

    int rail(int x) {
        return x > width / 2 ? right : left;
    }

    static int step(int from, int to, float fraction) {
        return (int) (from + (to - from) * fraction);
    }
}
