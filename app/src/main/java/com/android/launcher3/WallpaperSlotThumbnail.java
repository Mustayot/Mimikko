package com.android.launcher3;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;

/** Reads only the existing store-checked JPEG, never the original import URI. */
final class WallpaperSlotThumbnail {
    private WallpaperSlotThumbnail() { }

    static Bitmap decode(byte[] jpeg) {
        BitmapFactory.Options opts = new BitmapFactory.Options();
        opts.inJustDecodeBounds = true;
        BitmapFactory.decodeByteArray(jpeg, 0, jpeg.length, opts);
        int sample = sample(opts.outWidth, opts.outHeight);
        if (sample == 0) return null;
        opts.inJustDecodeBounds = false;
        opts.inSampleSize = sample;
        return BitmapFactory.decodeByteArray(jpeg, 0, jpeg.length, opts);
    }

    static int sample(int width, int height) {
        if (width <= 0 || height <= 0 || width > 4096 || height > 4096) return 0;
        int side = Math.max(width, height);
        int n = 1;
        while (side > 384 * n) n *= 2;
        return n;
    }
}
