package com.android.launcher3;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;

import java.io.IOException;

/** Render one granted, already oriented bitmap into the saved slot's exact framing. */
final class WallpaperImportFrame {
    private WallpaperImportFrame() { }

    static final class Result {
        final byte[] imageBytes;
        final boolean reduced;
        Result(byte[] imageBytes, boolean reduced) { this.imageBytes = imageBytes; this.reduced = reduced; }
    }

    static Result encodeImport(Bitmap source, WallpaperCenterCrop target) throws IOException {
        try {
            return new Result(encode(source, target), !target.exact);
        } catch (WallpaperSlotsPlatform.TooLarge oversized) {
            WallpaperCenterCrop reduced = target.reduced();
            if (reduced.width == target.width && reduced.height == target.height) throw oversized;
            return new Result(encode(source, reduced), true);
        }
    }

    static byte[] encode(Bitmap source, WallpaperCenterCrop target) throws IOException {
        int width = source.getWidth(), height = source.getHeight();
        if (width == target.width && height == target.height) return WallpaperSlotsPlatform.normalize(source);
        WallpaperCenterCrop.Placement scaled = target.place(width, height);
        Bitmap cropped = Bitmap.createBitmap(target.width, target.height, Bitmap.Config.ARGB_8888);
        try {
            Canvas canvas = new Canvas(cropped);
            Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
            // Explicit destination bounds also avoid scaling by either bitmap's density.
            canvas.drawBitmap(source, null, new RectF(scaled.left, scaled.top, scaled.right, scaled.bottom), paint);
            return WallpaperSlotsPlatform.normalize(cropped);
        } finally {
            cropped.recycle();
        }
    }
}
