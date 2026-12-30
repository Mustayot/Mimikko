package com.android.launcher3;

/** Bounded output size and donor center-fill transform for new local slot imports. */
final class WallpaperCenterCrop {
    static final long EXACT_PIXELS = 1080L * 1920;
    private static final int EXACT_EDGE = 2400;
    private static final int MAX_EDGE = 1024;
    final boolean exact;
    final int width, height;

    WallpaperCenterCrop(int displayWidth, int displayHeight) {
        this(displayWidth, displayHeight, true);
    }

    private WallpaperCenterCrop(int displayWidth, int displayHeight, boolean allowExact) {
        if (displayWidth <= 0 || displayHeight <= 0) throw new IllegalArgumentException();
        int edge = Math.max(displayWidth, displayHeight);
        exact = allowExact && edge <= EXACT_EDGE && (long) displayWidth * displayHeight <= EXACT_PIXELS;
        double limit = exact ? 1d : Math.min(1d, (double) MAX_EDGE / edge);
        width = Math.max(1, (int) Math.round(displayWidth * limit));
        height = Math.max(1, (int) Math.round(displayHeight * limit));
    }

    WallpaperCenterCrop reduced() {
        return new WallpaperCenterCrop(width, height, false);
    }

    Placement place(int imageWidth, int imageHeight) {
        if (imageWidth <= 0 || imageHeight <= 0) throw new IllegalArgumentException();
        double scale = Math.max((double) width / imageWidth, (double) height / imageHeight);
        double horizontal = (width - imageWidth * scale) / 2;
        double vertical = (height - imageHeight * scale) / 2;
        return new Placement((float) horizontal, (float) vertical, (float) (width - horizontal),
                (float) (height - vertical));
    }

    static final class Placement {
        final float left, top, right, bottom;

        Placement(float left, float top, float right, float bottom) {
            this.left = left;
            this.top = top;
            this.right = right;
            this.bottom = bottom;
        }
    }
}
