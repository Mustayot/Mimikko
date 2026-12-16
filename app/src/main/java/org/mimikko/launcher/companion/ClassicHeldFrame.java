package org.mimikko.launcher.companion;

import java.nio.ByteBuffer;

import javax.microedition.khronos.opengles.GL10;

/** Exact held candidate back-buffer check, then the existing transparent staging mask. */
final class ClassicHeldFrame {
    private static final int MAX_PIXELS = 4096 * 4096;
    private static final int MAX_TILE_BYTES = 64 * 1024;
    private static final int MAX_TILE_WIDTH = 1024;
    private static final int RGBA_BYTES = 4;

    private ClassicHeldFrame() {}

    static void mask(GL10 gl, int viewWidth, int viewHeight, int pixelWidth, int pixelHeight) {
        if (pixelWidth != viewWidth || pixelHeight != viewHeight || pixelWidth < 1 || pixelHeight < 1
                || (long) pixelWidth * pixelHeight > MAX_PIXELS) {
            throw new IllegalStateException("Classic trial EGL buffer does not match its bounded scene");
        }
        requireClean(gl, "Classic trial producer GL error");
        int[] alphaBits = {0};
        gl.glGetIntegerv(GL10.GL_ALPHA_BITS, alphaBits, 0);
        requireClean(gl, "Classic trial alpha framebuffer query failed");
        // EGL requests a minimum, not an exact channel width. Use the actual byte readback
        // to test the wider formats too, and fail closed if the GL conversion is unsupported.
        if (alphaBits[0] < 8) {
            throw new IllegalStateException("Classic trial requires at least 8 alpha bits for byte readback");
        }
        int[] previousPack = {0};
        gl.glGetIntegerv(GL10.GL_PACK_ALIGNMENT, previousPack, 0);
        requireClean(gl, "Classic trial pixel pack query failed");
        int alignment = previousPack[0];
        if (alignment != 1 && alignment != 2 && alignment != 4 && alignment != 8) {
            throw new IllegalStateException("Classic trial pixel pack alignment unavailable");
        }
        boolean covered;
        try {
            gl.glPixelStorei(GL10.GL_PACK_ALIGNMENT, 1);
            requireClean(gl, "Classic trial pixel pack setup failed");
            covered = anyAlpha(gl, pixelWidth, pixelHeight);
        } finally {
            gl.glPixelStorei(GL10.GL_PACK_ALIGNMENT, alignment);
        }
        requireClean(gl, "Classic trial pixel pack restore failed");
        if (!covered) throw new IllegalStateException("Classic trial producer is fully transparent");

        gl.glDisable(GL10.GL_SCISSOR_TEST);
        gl.glColorMask(true, true, true, true);
        gl.glClearColor(0, 0, 0, 0);
        gl.glClear(GL10.GL_COLOR_BUFFER_BIT);
        requireClean(gl, "Classic trial masking failed");
    }

    private static boolean anyAlpha(GL10 gl, int width, int height) {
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
                gl.glReadPixels(x, y, columns, rows, GL10.GL_RGBA, GL10.GL_UNSIGNED_BYTE, pixels);
                requireClean(gl, "Classic trial producer readback failed");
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

    private static void requireClean(GL10 gl, String reason) {
        if (gl.glGetError() != GL10.GL_NO_ERROR) throw new IllegalStateException(reason);
    }
}
