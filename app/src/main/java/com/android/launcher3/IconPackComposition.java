package com.android.launcher3;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;

/** Composes borrowed images with L3's background, mask, and overlay ordering. */
final class IconPackComposition {
    private IconPackComposition() {}

    static Bitmap compose(Bitmap icon, Bitmap background, Bitmap mask, Bitmap overlay,
            float scale) {
        Bitmap result = icon;
        try {
            if (background != null) {
                int width = background.getWidth();
                int height = background.getHeight();
                int scaledWidth = (int) (width * scale);
                int scaledHeight = (int) (height * scale);
                int x = (width - scaledWidth) / 2;
                int y = (height - scaledHeight) / 2;
                result = merge(background, icon, width, height,
                        new Rect(x, y, x + scaledWidth, y + scaledHeight), false);
            }
            if (mask != null) {
                int width = Math.min(result.getWidth(), mask.getWidth());
                int height = Math.min(result.getHeight(), mask.getHeight());
                Bitmap next = merge(result, mask, width, height, bounds(width, height), true);
                if (result != icon) result.recycle();
                result = next;
            }
            if (overlay != null) {
                int width = result.getWidth();
                int height = result.getHeight();
                Bitmap next = merge(result, overlay, width, height, bounds(width, height), false);
                if (result != icon) result.recycle();
                result = next;
            }
            return result;
        } catch (RuntimeException invalidImage) {
            if (result != icon) result.recycle();
            return icon;
        }
    }

    private static Rect bounds(int width, int height) {
        return new Rect(0, 0, width, height);
    }

    private static Bitmap merge(Bitmap underneath, Bitmap over, int width, int height,
            Rect destination, boolean cutout) {
        Bitmap result = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(result);
        try {
            Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
            canvas.drawBitmap(underneath, null, bounds(width, height), paint);
            if (cutout) paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
            canvas.drawBitmap(over, null, destination, paint);
            return result;
        } catch (RuntimeException invalidImage) {
            result.recycle();
            throw invalidImage;
        } finally {
            canvas.setBitmap(null);
        }
    }
}
