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
    private static final int PREVIEW_SHADER = 0xff191919; // Archived skin_bg_shader_color (jw).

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
        if (radius < 0 || radius > 25) throw new IllegalArgumentException("Theme blur radius");
        Bitmap small = effectRaster(input, effectScale(radius));
        int width = small.getWidth(), height = small.getHeight();
        int[] pixels = new int[width * height], horizontal = new int[pixels.length];
        small.getPixels(pixels, 0, width, 0, 0, width, height);
        for (int y = 0; y < height; y++) stack(pixels, horizontal, y * width, 1, width, radius);
        for (int x = 0; x < width; x++) stack(horizontal, pixels, x, width, height, radius);
        return Bitmap.createBitmap(pixels, width, height, Bitmap.Config.ARGB_8888);
    }

    // SkinManager.oh: effective radius is persisted blur progress / 10.
    private static float effectScale(int radius) {
        if (radius <= 6) return 1f;
        if (radius <= 12) return 0.8f;
        if (radius <= 18) return 0.6f;
        if (radius <= 21) return 0.4f;
        return 0.2f;
    }

    // BlurUtil allocates the floored raster and draws a filtered, uniformly
    // scaled, centered source. Keep at least one pixel for very small imports.
    // Import/open already bound the source long edge; never upscale here.
    private static Bitmap effectRaster(Bitmap image, float scale) {
        int width = image.getWidth(), height = image.getHeight();
        int w = Math.max(1, (int) (width * scale)), h = Math.max(1, (int) (height * scale));
        if (width == w && height == h) return image;
        int coverWidth = width * h / height, coverHeight = height * w / width;
        if (coverWidth <= w) coverWidth = w;
        else coverHeight = h;
        float uniform = (float) coverWidth / width;
        int dx = Math.max(0, (coverWidth - w) / 2);
        int dy = Math.max(0, (coverHeight - h) / 2);
        Bitmap small = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        Canvas raster = new Canvas(small);
        raster.translate(-dx, -dy);
        raster.scale(uniform, uniform);
        raster.drawBitmap(image, 0f, 0f, new Paint(Paint.FILTER_BITMAP_FLAG));
        return small;
    }

    // FastBlur's CPU fallback: a triangular kernel with clamped edges,
    // integer division after each axis and the original raster's alpha.
    // A weighted sum and left/right running sums keep work linear in pixels.
    // Do not call deprecated RenderScript or claim its Gaussian pixel parity.
    private static void stack(int[] from, int[] to, int start, int stride, int length, int radius) {
        int divisor = (radius + 1) * (radius + 1);
        for (int shift = 16; shift >= 0; shift -= 8) {
            int weighted = 0, left = 0, right = 0;
            for (int k = -radius; k <= radius; k++) {
                int value = (from[start + stride * clamp(k, length)] >>> shift) & 255;
                weighted += value * (radius + 1 - Math.abs(k));
                if (k <= 0) left += value;
                else right += value;
            }
            int mask = 255 << shift;
            for (int i = 0; i < length; i++) {
                int at = start + i * stride;
                to[at] = (to[at] & ~mask) | ((weighted / divisor) << shift);
                int entering = (from[start + stride * clamp(i + radius + 1, length)] >>> shift) & 255;
                int center = (from[start + stride * clamp(i + 1, length)] >>> shift) & 255;
                int leaving = (from[start + stride * clamp(i - radius, length)] >>> shift) & 255;
                weighted += right + entering - left;
                left += center - leaving;
                right += entering - center;
            }
        }
    }

    private static int clamp(int value, int length) {
        return Math.max(0, Math.min(length - 1, value));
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
                if (!readable) {
                    // The editor must show the whole confirmed frame, not crop it a second time.
                    float scale = Math.min((float) frame.width() / width, (float) frame.height() / height);
                    float dx = width * scale / 2, dy = height * scale / 2;
                    sample.set(frame.exactCenterX() - dx, frame.exactCenterY() - dy,
                            frame.exactCenterX() + dx, frame.exactCenterY() + dy);
                    paint.setAlpha(255);
                    canvas.drawBitmap(image, null, sample, paint);
                    // DiyImageView paints a charcoal shader OVER the bitmap
                    // with alpha progress + 51. Higher progress darkens it.
                    paint.setColor(PREVIEW_SHADER);
                    paint.setAlpha(51 + opacity);
                    canvas.drawRect(frame, paint);
                    return;
                }
                // Retain the distinct already-qualified readable native shell.
                paint.setAlpha(51 + opacity);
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
