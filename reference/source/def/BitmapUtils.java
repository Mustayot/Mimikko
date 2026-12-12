/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bgq
 * 原始类名 : BitmapUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bgq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;

/* compiled from: BitmapUtils.java */
/* loaded from: classes3.dex */
public class BitmapUtils {
    public static boolean G(@Nullable Bitmap bitmap) {
        return (bitmap == null || bitmap.isRecycled()) ? false : true;
    }

    public static void F(@Nullable Bitmap bitmap) {
        if (bitmap == null || bitmap.isRecycled()) {
            return;
        }
        bitmap.recycle();
    }

    @Nullable
    public static Bitmap a(@Nullable Bitmap bitmap, int i, int i2, boolean z) {
        if (!G(bitmap)) {
            return null;
        }
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        if (width == i && height == i2) {
            return bitmap;
        }
        float f = width;
        float f2 = i;
        float f3 = height;
        float f4 = i2;
        float min = Math.min((f * 1.0f) / f2, (f3 * 1.0f) / f4);
        float f5 = (f - (f2 * min)) / 2.0f;
        Bitmap createBitmap = Bitmap.createBitmap(i, i2, Bitmap.Config.ARGB_8888);
        Paint paint = new Paint();
        paint.setAntiAlias(true);
        paint.setFilterBitmap(true);
        Canvas canvas = new Canvas(createBitmap);
        float f6 = 1.0f / min;
        canvas.scale(f6, f6);
        canvas.translate(-f5, -((f3 - (f4 * min)) / 2.0f));
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint);
        canvas.setBitmap(null);
        if (z) {
            F(bitmap);
        }
        return createBitmap;
    }

    @Nullable
    public static Bitmap b(@Nullable Bitmap bitmap, int i, int i2) {
        return a(bitmap, i, i2, false);
    }

    @NonNull
    public static Bitmap D(@NonNull Drawable drawable) {
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        Bitmap createBitmap = Bitmap.createBitmap(intrinsicWidth, intrinsicHeight, drawable.getOpacity() != -1 ? Bitmap.Config.ARGB_8888 : Bitmap.Config.RGB_565);
        Canvas canvas = new Canvas(createBitmap);
        drawable.setBounds(0, 0, intrinsicWidth, intrinsicHeight);
        drawable.draw(canvas);
        return createBitmap;
    }

    @Nullable
    public static Bitmap b(@Nullable Bitmap bitmap, int i, int i2, boolean z) {
        if (!G(bitmap)) {
            return null;
        }
        float width = bitmap.getWidth() * 1.0f;
        float height = bitmap.getHeight();
        float f = i;
        float f2 = i2;
        if (width / height == (f * 1.0f) / f2) {
            return bitmap;
        }
        float min = Math.min(Math.min(width / f, (height * 1.0f) / f2), 1.0f);
        return b(bitmap, (int) (f * min), (int) (f2 * min));
    }

    public static Bitmap c(@Nullable Bitmap bitmap, int i, int i2) {
        return b(bitmap, i, i2, false);
    }

    public static Bitmap a(@NonNull Drawable drawable, @NonNull Rect rect, float f) {
        bhg.checkNotNull(drawable, "BitmapUtils crop src should not null");
        bhg.checkNotNull(rect, "BitmapUtils targetRect should not null");
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        int width = rect.width();
        int height = rect.height();
        if (intrinsicWidth == width && intrinsicHeight == height && rect.left == 0 && rect.top == 0) {
            return D(drawable);
        }
        if (intrinsicWidth <= 0 || intrinsicHeight <= 0) {
            intrinsicWidth = width;
            intrinsicHeight = height;
        }
        drawable.setBounds(0, 0, intrinsicWidth, intrinsicHeight);
        if (f <= 0.0f) {
            f = rect.left == 0 ? (intrinsicWidth * 1.0f) / width : (intrinsicHeight * 1.0f) / height;
        }
        Bitmap createBitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        canvas.translate(-rect.left, -rect.top);
        float f2 = 1.0f / f;
        canvas.scale(f2, f2);
        drawable.draw(canvas);
        canvas.setBitmap(null);
        return createBitmap;
    }

    @Nullable
    public static Bitmap c(@Nullable Drawable drawable, int i, int i2) {
        if (drawable == null) {
            return null;
        }
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        if (intrinsicWidth <= 0 && intrinsicHeight <= 0) {
            return a(drawable, new Rect(0, 0, i, i2), 0.0f);
        }
        float f = intrinsicWidth;
        float f2 = i;
        float f3 = intrinsicHeight;
        float f4 = i2;
        float min = Math.min((f * 1.0f) / f2, (1.0f * f3) / f4);
        int i3 = (int) (((f / min) - f2) / 2.0f);
        int i4 = (int) (((f3 / min) - f4) / 2.0f);
        return a(drawable, new Rect(i3, i4, i + i3, i2 + i4), min);
    }

    public static Bitmap b(@Nullable Drawable drawable, @NonNull Rect rect, float f) {
        if (drawable == null) {
            return null;
        }
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        if (intrinsicWidth <= 0 && intrinsicHeight <= 0) {
            return a(drawable, rect, f);
        }
        if (f <= 0.0f) {
            if (rect.left == 0) {
                f = (intrinsicWidth * 1.0f) / rect.width();
            } else {
                f = (intrinsicHeight * 1.0f) / rect.height();
            }
        }
        Rect rect2 = new Rect();
        rect2.left = (int) (rect.left * f);
        rect2.top = (int) (rect.top * f);
        rect2.right = (int) (rect2.left + (rect.width() * f));
        rect2.bottom = (int) (rect2.top + (rect.height() * f));
        return a(drawable, rect2, 1.0f);
    }
}
