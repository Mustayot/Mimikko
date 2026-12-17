package org.mimikko.launcher.companion;

/** Conservative diagnostic gates, not an original placement, visual match or playback proof. */
final class HistoricalGeometryFootprint {
    private static final int WIDTH = 400, HEIGHT = 560, AREA = WIDTH * HEIGHT;

    private HistoricalGeometryFootprint() {}

    static boolean positive(int[] image, int gl, int captured) {
        if (image == null || image.length != AREA || gl < 4096 || gl > 190000
                || captured < 4096 || captured > 190000
                || Math.abs(gl - captured) > Math.max(800, gl / 8)) return false;
        int visible = 0, strong = 0, colored = 0;
        int minX = WIDTH, minY = HEIGHT, maxX = -1, maxY = -1;
        for (int i = 0; i < image.length; ++i) {
            int pixel = image[i];
            int alpha = pixel >>> 24;
            if (alpha != 0) visible++;
            if (alpha >= 96) {
                strong++;
                int x = i % WIDTH, y = i / WIDTH;
                minX = Math.min(minX, x); minY = Math.min(minY, y);
                maxX = Math.max(maxX, x); maxY = Math.max(maxY, y);
                int r = (pixel >> 16) & 255, g = (pixel >> 8) & 255, b = pixel & 255;
                if (Math.max(r, Math.max(g, b)) - Math.min(r, Math.min(g, b)) >= 12) colored++;
            }
        }
        return visible == captured && strong >= 4096 && colored >= 1024
                && maxX - minX + 1 >= 70 && maxY - minY + 1 >= 90
                && (image[0] >>> 24) == 0 && (image[WIDTH - 1] >>> 24) == 0
                && (image[AREA - WIDTH] >>> 24) == 0 && (image[AREA - 1] >>> 24) == 0;
    }
}
