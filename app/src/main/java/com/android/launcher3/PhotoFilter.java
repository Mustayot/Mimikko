package com.android.launcher3;

/** Operates on a fresh preview array only. Alpha is never modified. */
final class PhotoFilter {
    private PhotoFilter() {}

    static int sample(int width, int height) {
        if (width < 1 || height < 1 || width > 16384 || height > 16384
                || (long) width * height > 64_000_000) throw new IllegalArgumentException();
        int step = 1;
        while (Math.max(width, height) > 1024 * step) step *= 2;
        return step;
    }

    static int apply(int pixel, boolean warm) {
        int r = (pixel >> 16) & 255;
        int g = (pixel >> 8) & 255;
        int b = pixel & 255;
        int gray = (r * 30 + g * 59 + b * 11) / 100;
        return (pixel & 0xff000000) | (warm ? (Math.min(255, gray + 24) << 16)
                | (gray << 8) | Math.max(0, gray - 20) : gray * 0x010101);
    }
}
