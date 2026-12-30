package com.android.launcher3;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.media.ExifInterface;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;

/** M234-only bounded decode. Neither the ordinary Photo preview nor saved JPEGs change. */
final class WallpaperImportDecode {
    private static final int INPUT_LIMIT = 12 * 1024 * 1024;
    private static final long RASTER_BYTES = 4 * WallpaperCenterCrop.EXACT_PIXELS;
    private WallpaperImportDecode() { }

    static int sample(int width, int height, WallpaperCenterCrop target, boolean quarterTurn) {
        if (width < 1 || height < 1 || width > 16384 || height > 16384
                || (long) width * height > 64_000_000L) throw new IllegalArgumentException();
        // Preserve aspect and as much useful input detail as fits one bounded raster.
        int n = 1;
        while ((long) ((width + n - 1) / n) * ((height + n - 1) / n)
                > WallpaperCenterCrop.EXACT_PIXELS) n *= 2;
        int w = quarterTurn ? height : width, h = quarterTurn ? width : height;
        while (w / (2 * n) >= target.width && h / (2 * n) >= target.height) n *= 2;
        return n;
    }

    static Bitmap decode(InputStream input, WallpaperCenterCrop target) throws IOException {
        if (input == null) throw new IOException();
        // The header, orientation and raster all come from the same bounded read.
        byte[] data = new byte[INPUT_LIMIT + 1];
        int size = 0;
        while (size < data.length) {
            int count = input.read(data, size, data.length - size);
            if (count < 0) break;
            if (count == 0) throw new IOException();
            size += count;
        }
        if (size == data.length || size == 0) throw new IOException();
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeByteArray(data, 0, size, options);
        PhotoOrientation orientation = orientation(data, size);
        try {
            options.inSampleSize = sample(options.outWidth, options.outHeight, target,
                    orientation.degrees == 90 || orientation.degrees == 270);
        } catch (IllegalArgumentException invalid) {
            throw new IOException("Unsupported wallpaper dimensions", invalid);
        }
        options.inJustDecodeBounds = false;
        options.inPreferredConfig = Bitmap.Config.ARGB_8888;
        options.inScaled = false;
        Bitmap decoded = BitmapFactory.decodeByteArray(data, 0, size, options);
        Bitmap result = null;
        try {
            requireBounded(decoded);
            if (orientation == PhotoOrientation.NORMAL) {
                result = decoded;
            } else {
                Matrix matrix = new Matrix();
                matrix.preRotate(orientation.degrees);
                if (orientation.mirrorX) matrix.postScale(-1, 1);
                Bitmap rotated = Bitmap.createBitmap(decoded, 0, 0,
                        decoded.getWidth(), decoded.getHeight(), matrix, true);
                try {
                    requireBounded(rotated);
                    result = rotated;
                } finally {
                    if (rotated != null && rotated != decoded && rotated != result) rotated.recycle();
                }
            }
            return result;
        } finally {
            if (decoded != null && decoded != result) decoded.recycle();
        }
    }

    private static void requireBounded(Bitmap bitmap) throws IOException {
        if (bitmap == null || bitmap.getWidth() < 1 || bitmap.getHeight() < 1
                || (long) bitmap.getWidth() * bitmap.getHeight() > WallpaperCenterCrop.EXACT_PIXELS
                || bitmap.getAllocationByteCount() > RASTER_BYTES)
            throw new IOException("Wallpaper raster exceeds limit");
    }

    private static PhotoOrientation orientation(byte[] data, int size) {
        if (size < 2 || data[0] != (byte) 0xff || data[1] != (byte) 0xd8)
            return PhotoOrientation.NORMAL;
        try {
            ExifInterface exif = new ExifInterface(new ByteArrayInputStream(data, 0, size));
            return PhotoOrientation.fromExif(exif.getAttributeInt(ExifInterface.TAG_ORIENTATION, 1));
        } catch (IOException | RuntimeException unavailable) {
            return PhotoOrientation.NORMAL;
        }
    }
}
