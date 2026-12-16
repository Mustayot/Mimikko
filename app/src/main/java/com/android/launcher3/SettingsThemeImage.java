package com.android.launcher3;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;

import java.io.ByteArrayOutputStream;
import java.io.IOException;

/** Bounded app-private representation of a user-selected Settings background. */
final class SettingsThemeImage {
    private static final int IMAGE_SIDE = 640;
    private static final int EFFECT_SIDE = 320;

    static byte[] importPhoto(Bitmap chosen, SquareCrop selection) throws IOException {
        Bitmap normalized = SquareCropView.copy(chosen, selection, IMAGE_SIDE);
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        if (!normalized.compress(Bitmap.CompressFormat.JPEG, 88, out) || out.size() > SettingsTheme.MAX_PHOTO) {
            throw new IOException("Could not prepare theme image");
        }
        byte[] photo = out.toByteArray();
        return photo; // Re-encode the image, never keep its source metadata or URI.
    }

    static Bitmap open(byte[] photo) throws IOException {
        if (photo.length == 0 || photo.length > SettingsTheme.MAX_PHOTO) throw new IOException();
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeByteArray(photo, 0, photo.length, options);
        if (options.outWidth < 1 || options.outHeight < 1
                || options.outWidth > IMAGE_SIDE || options.outHeight > IMAGE_SIDE
                || !"image/jpeg".equals(options.outMimeType)) {
            throw new IOException("Invalid theme image");
        }
        Bitmap image = BitmapFactory.decodeByteArray(photo, 0, photo.length);
        if (image == null || image.getWidth() != options.outWidth || image.getHeight() != options.outHeight) {
            throw new IOException("Could not load theme image");
        }
        return image;
    }

    static Bitmap blur(Bitmap input, int radius) {
        if (input == null || radius == 0) return input;
        Bitmap small = shrink(input, EFFECT_SIDE);
        int width = small.getWidth(), height = small.getHeight();
        int[] pixels = new int[width * height], horizontal = new int[pixels.length];
        small.getPixels(pixels, 0, width, 0, 0, width, height);
        for (int y = 0; y < height; y++) box(pixels, horizontal, y * width, 1, width, radius);
        for (int x = 0; x < width; x++) box(horizontal, pixels, x, width, height, radius);
        return Bitmap.createBitmap(pixels, width, height, Bitmap.Config.ARGB_8888);
    }

    private static void box(int[] from, int[] to, int start, int stride, int length, int radius) {
        int red = 0, green = 0, blue = 0, count = 2 * radius + 1;
        for (int k = -radius; k <= radius; k++) {
            int color = from[start + stride * clamp(k, length)];
            red += (color >>> 16) & 255;
            green += (color >>> 8) & 255;
            blue += color & 255;
        }
        for (int i = 0; i < length; i++) {
            to[start + i * stride] = 0xff000000 | (red / count << 16) | (green / count << 8) | blue / count;
            int first = from[start + stride * clamp(i - radius, length)];
            int last = from[start + stride * clamp(i + radius + 1, length)];
            red += ((last >>> 16) & 255) - ((first >>> 16) & 255);
            green += ((last >>> 8) & 255) - ((first >>> 8) & 255);
            blue += (last & 255) - (first & 255);
        }
    }

    private static int clamp(int value, int length) {
        return Math.max(0, Math.min(length - 1, value));
    }

    private static Bitmap shrink(Bitmap image, int side) {
        int width = image.getWidth(), height = image.getHeight();
        int largest = Math.max(width, height);
        if (largest <= side) return image;
        return Bitmap.createScaledBitmap(image, Math.max(1, width * side / largest),
                Math.max(1, height * side / largest), true);
    }

    static int headingColor(int accent) {
        int red = 191 + ((accent >>> 16) & 255) / 4;
        int green = 191 + ((accent >>> 8) & 255) / 4;
        int blue = 191 + (accent & 255) / 4;
        return 0xff000000 | (red << 16) | (green << 8) | blue;
    }

    static Drawable paper(Bitmap image, int opacity, boolean readable) {
        return new Drawable() {
            private final Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG);
            private final Rect source = new Rect();
            private final RectF sample = new RectF();

            @Override public void draw(Canvas canvas) {
                Rect frame = getBounds();
                if (frame.isEmpty()) return;
                paint.setColor(0xfffffdfd);
                canvas.drawRect(frame, paint);
                if (image == null) return;
                int width = image.getWidth(), height = image.getHeight();
                paint.setAlpha(51 + opacity);
                if (!readable) {
                    // The editor must show the whole confirmed frame, not crop it a second time.
                    float scale = Math.min((float) frame.width() / width, (float) frame.height() / height);
                    float dx = width * scale / 2, dy = height * scale / 2;
                    sample.set(frame.exactCenterX() - dx, frame.exactCenterY() - dy,
                            frame.exactCenterX() + dx, frame.exactCenterY() + dy);
                    canvas.drawBitmap(image, null, sample, paint);
                    return;
                }
                int cropWidth = Math.min(width, Math.max(1, height * frame.width() / frame.height()));
                int cropHeight = Math.min(height, Math.max(1, width * frame.height() / frame.width()));
                int left = (width - cropWidth) / 2, top = (height - cropHeight) / 2;
                source.set(left, top, left + cropWidth, top + cropHeight);
                canvas.drawBitmap(image, source, frame, paint);
                // Native dark labels retain contrast over arbitrary user photos.
                paint.setColor(0xb8ffffff);
                canvas.drawRect(frame, paint);
            }

            @Override public void setAlpha(int alpha) {}
            @Override public void setColorFilter(ColorFilter filter) {}
            @Override public int getOpacity() { return PixelFormat.OPAQUE; }
        };
    }

    private SettingsThemeImage() {}
}
