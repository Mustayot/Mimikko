package org.mimikko.launcher.companion;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/** Active storage words of a bounded software ARGB_8888 destination Bitmap, not producer pixels. */
final class VisualBitmapWords {
    private static final int PIXEL_BYTES = 4;
    private static final int MAX_SIDE = 1024;
    private static final int MAX_COPY_BYTES = 8 * 1024 * 1024;

    private VisualBitmapWords() {}

    static int copySize(boolean packedSoftware8888, int width, int height, int stride, int byteCount)
            throws IOException {
        if (!packedSoftware8888 || width < 1 || height < 1 || width > MAX_SIDE || height > MAX_SIDE
                || stride < width * PIXEL_BYTES || stride % PIXEL_BYTES != 0) {
            throw new IOException("Unsupported software Bitmap layout");
        }
        long total = (long) stride * height;
        if (total > MAX_COPY_BYTES || total != byteCount) {
            throw new IOException("Invalid software Bitmap byte count");
        }
        return (int) total;
    }

    static int[] activeWords(boolean packedSoftware8888, int width, int height, int stride, int byteCount,
            ByteBuffer copy) throws IOException {
        int total = copySize(packedSoftware8888, width, height, stride, byteCount);
        if (copy == null || copy.position() != total || copy.limit() != total || copy.capacity() != total) {
            throw new IOException("Incomplete software Bitmap storage copy");
        }
        // This order is only a stable grouping of four bytes for equality, not an ARGB decode.
        ByteBuffer view = copy.asReadOnlyBuffer().order(ByteOrder.BIG_ENDIAN);
        int[] result = new int[width * height];
        for (int y = 0; y < height; y++) {
            int row = y * stride;
            for (int x = 0; x < width; x++) {
                result[y * width + x] = view.getInt(row + x * PIXEL_BYTES);
            }
        }
        return result;
    }
}
