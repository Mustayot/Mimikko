package com.android.launcher3;

import java.io.IOException;

/** The two app-owned still formats. Legacy JPEG admission remains byte-for-byte compatible. */
enum WallpaperImageFormat {
    JPEG(".jpg"), WEBP(".webp");

    final String extension;
    WallpaperImageFormat(String extension) { this.extension = extension; }

    static WallpaperImageFormat of(byte[] b, int limit) throws IOException {
        if (b == null || b.length < 4 || b.length > limit) throw invalid();
        if (b[0] == -1 && b[1] == (byte) 0xd8 && b[b.length - 2] == -1
                && b[b.length - 1] == (byte) 0xd9) return JPEG;
        if (b.length < 26 || !tag(b, 0, "RIFF") || u32(b, 4) != b.length - 8
                || !tag(b, 8, "WEBP")) throw invalid();
        // Admit only the layouts emitted by the wallpaper encoder, not arbitrary WebP media.
        int pos = 12, canvasW = 0, canvasH = 0;
        boolean extended = false, profile = false, alpha = false, image = false;
        int flags = 0;
        while (pos < b.length) {
            if (b.length - pos < 8 || image) throw invalid();
            long size = u32(b, pos + 4);
            int data = pos + 8;
            long end = data + size + (size & 1);
            if (size == 0 || end > b.length || ((size & 1) != 0 && b[(int) end - 1] != 0)) throw invalid();
            if (tag(b, pos, "VP8X")) {
                if (pos != 12 || size != 10 || (u32(b, data) & ~0x30L) != 0) throw invalid();
                extended = true;
                flags = b[data] & 255;
                canvasW = 1 + u24(b, data + 4);
                canvasH = 1 + u24(b, data + 7);
            } else if (tag(b, pos, "ICCP")) {
                if (!extended || (flags & 0x20) == 0 || profile || alpha) throw invalid();
                profile = true;
            } else if (tag(b, pos, "ALPH")) {
                if (!extended || (flags & 0x10) == 0 || alpha || (b[data] & 0xc3) > 1
                        || (b[data] & 0x30) > 0x10) throw invalid();
                alpha = true;
            } else {
                int w, h;
                if (tag(b, pos, "VP8L")) {
                    if (size <= 5 || alpha || b[data] != 0x2f) throw invalid();
                    long dims = u32(b, data + 1);
                    if ((dims >>> 29) != 0 || (extended && ((flags & 16) != 0) != ((dims & (1L << 28)) != 0))) throw invalid();
                    w = 1 + (int) (dims & 0x3fff);
                    h = 1 + (int) ((dims >>> 14) & 0x3fff);
                } else if (tag(b, pos, "VP8 ")) {
                    if (size <= 10 || (((flags & 16) != 0) != alpha) || (b[data] & 1) != 0
                            || (b[data + 3] & 255) != 0x9d || b[data + 4] != 1 || b[data + 5] != 0x2a
                            || (u24(b, data) >>> 5) > size - 10) throw invalid();
                    w = (b[data + 6] & 255) | ((b[data + 7] & 63) << 8);
                    h = (b[data + 8] & 255) | ((b[data + 9] & 63) << 8);

                } else throw invalid();
                if (extended && (canvasW != w || canvasH != h || profile != ((flags & 32) != 0))) throw invalid();
                if (w <= 0 || h <= 0 || w > 2400 || h > 2400 || (long) w * h > 1080 * 1920) throw invalid();
                image = true;
            }
            pos = (int) end;
        }
        if (!image) throw invalid();
        return WEBP;
    }

    private static boolean tag(byte[] b, int i, String tag) {
        for (int n = 0; n < 4; n++) if (b[i + n] != tag.charAt(n)) return false;
        return true;
    }
    private static int u24(byte[] b, int i) {
        return (b[i] & 255) | ((b[i + 1] & 255) << 8) | ((b[i + 2] & 255) << 16);
    }
    private static long u32(byte[] b, int i) { return u24(b, i) | ((long) (b[i + 3] & 255) << 24); }
    private static IOException invalid() { return new IOException("Unsupported wallpaper image"); }
}
