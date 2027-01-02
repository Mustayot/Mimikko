package org.mimikko.launcher.assistant;

/** Physical-right rounding from m0's ro/rq (36dp), expressed in rendered bitmap pixels. */
final class WeatherClockCornerMask {
    private WeatherClockCornerMask() {}

    static void apply(int[] pixels, int width, int height, float radius) {
        if (width <= 0 || height <= 0 || pixels.length != (long) width * height
                || !Float.isFinite(radius) || radius <= 0) throw new IllegalArgumentException();
        radius = Math.min(radius, Math.min(width, height / 2f));
        float centerX = width - radius;
        float squared = radius * radius;
        for (int y = 0; y < height; y++) {
            if (y >= radius && y + 1 <= height - radius) continue;
            for (int x = Math.max(0, (int) centerX); x < width; x++) {
                int coverage = 0;
                for (int oy = 0; oy < 4; oy++) {
                    for (int ox = 0; ox < 4; ox++) {
                        float dx = Math.max(0, x + (ox + 0.5f) / 4 - centerX);
                        float sampleY = y + (oy + 0.5f) / 4;
                        float dy = Math.max(0, Math.max(radius - sampleY, sampleY - (height - radius)));
                        if (dx * dx + dy * dy <= squared) coverage++;
                    }
                }
                if (coverage == 16) continue;
                int index = y * width + x;
                int argb = pixels[index];
                int alpha = ((argb >>> 24) * coverage + 8) / 16;
                pixels[index] = alpha == 0 ? 0 : (argb & 0x00ffffff) | (alpha << 24);
            }
        }
    }
}
