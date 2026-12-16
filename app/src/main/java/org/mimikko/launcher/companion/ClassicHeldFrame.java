package org.mimikko.launcher.companion;

import java.nio.ByteBuffer;

/** Exact held candidate back-buffer check, then the existing transparent staging mask. */
final class ClassicHeldFrame {
    private static final int MAX_PIXELS = 4096 * 4096;
    private static final int MAX_TILE_BYTES = 64 * 1024;
    private static final int MAX_TILE_WIDTH = 1024;
    private static final int RGBA_BYTES = 4;

    interface Buffer {
        boolean hasError();
        int alphaBits();
        int packAlignment();
        void packAlignment(int alignment);
        void readRgba(int x, int y, int columns, int rows, ByteBuffer pixels);
        void clearTransparent();
    }

    private ClassicHeldFrame() {}

    static void mask(Buffer buffer, int viewWidth, int viewHeight, int pixelWidth, int pixelHeight) {
        if (pixelWidth != viewWidth || pixelHeight != viewHeight || pixelWidth < 1 || pixelHeight < 1
                || (long) pixelWidth * pixelHeight > MAX_PIXELS) {
            throw new IllegalStateException("Classic trial EGL buffer does not match its bounded scene");
        }
        requireClean(buffer, "Classic trial producer GL error");
        int alphaBits = buffer.alphaBits();
        requireClean(buffer, "Classic trial alpha framebuffer query failed");
        // EGL requests a minimum, not an exact channel width. Use the actual byte readback
        // to test the wider formats too, and fail closed if the GL conversion is unsupported.
        if (alphaBits < 8) {
            throw new IllegalStateException("Classic trial requires at least 8 alpha bits for byte readback");
        }
        int alignment = buffer.packAlignment();
        requireClean(buffer, "Classic trial pixel pack query failed");
        if (alignment != 1 && alignment != 2 && alignment != 4 && alignment != 8) {
            throw new IllegalStateException("Classic trial pixel pack alignment unavailable");
        }
        boolean covered;
        try {
            buffer.packAlignment(1);
            requireClean(buffer, "Classic trial pixel pack setup failed");
            covered = anyAlpha(buffer, pixelWidth, pixelHeight);
        } finally {
            buffer.packAlignment(alignment);
        }
        requireClean(buffer, "Classic trial pixel pack restore failed");
        if (!covered) throw new IllegalStateException("Classic trial producer is fully transparent");

        buffer.clearTransparent();
        requireClean(buffer, "Classic trial masking failed");
    }

    private static boolean anyAlpha(Buffer buffer, int width, int height) {
        int tileWidth = Math.min(width, MAX_TILE_WIDTH);
        int tileHeight = Math.min(height, MAX_TILE_BYTES / (tileWidth * RGBA_BYTES));
        ByteBuffer pixels = ByteBuffer.allocateDirect(tileWidth * tileHeight * RGBA_BYTES);
        for (int y = 0; y < height; ) {
            int rows = Math.min(tileHeight, height - y);
            for (int x = 0; x < width; ) {
                int columns = Math.min(tileWidth, width - x);
                int bytes = rows * columns * RGBA_BYTES;
                pixels.clear();
                pixels.limit(bytes);
                buffer.readRgba(x, y, columns, rows, pixels);
                requireClean(buffer, "Classic trial producer readback failed");
                // Alpha 1 counts. Hidden RGB, including nonzero RGB under alpha zero, does not.
                for (int alpha = 3; alpha < bytes; alpha += RGBA_BYTES) {
                    if (pixels.get(alpha) != 0) return true;
                }
                x += columns;
            }
            y += rows;
        }
        return false;
    }

    private static void requireClean(Buffer buffer, String reason) {
        if (buffer.hasError()) throw new IllegalStateException(reason);
    }
}
