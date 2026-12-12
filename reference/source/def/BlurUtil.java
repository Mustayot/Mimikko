/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bhx
 * 原始类名 : BlurUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bhx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.renderscript.RSRuntimeException;
import android.support.annotation.NonNull;

/* compiled from: BlurUtil.java */
/* loaded from: classes3.dex */
public class BlurUtil {
    private static final String TAG = "BlurUtil";
    public static final float cTO = 0.125f;
    public static final int cmh = 25;

    public static Bitmap b(@NonNull Context context, Bitmap bitmap) {
        return a(context, bitmap, bitmap.getWidth(), bitmap.getHeight(), 25, 0.125f);
    }

    public static Bitmap b(@NonNull Context context, Drawable drawable) {
        return a(context, drawable, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), 25, 0.125f);
    }

    public static Bitmap a(@NonNull Context context, Bitmap bitmap, int i, float f) {
        return a(context, bitmap, bitmap.getWidth(), bitmap.getHeight(), i, f);
    }

    public static Bitmap a(Context context, Bitmap bitmap, int i, int i2, int i3, float f) {
        if (bitmap == null) {
            return null;
        }
        if (i3 <= 0) {
            return bitmap;
        }
        Bitmap createBitmap = Bitmap.createBitmap((int) (i * f), (int) (i2 * f), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        a(canvas, bitmap, createBitmap);
        Paint paint = new Paint();
        paint.setFlags(2);
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint);
        if (Build.VERSION.SDK_INT >= 18) {
            try {
                return bhz.a(context, createBitmap, i3);
            } catch (RSRuntimeException unused) {
                return bhy.a(createBitmap, i3, true);
            }
        }
        return bhy.a(createBitmap, i3, true);
    }

    private static void a(Canvas canvas, Bitmap bitmap, Bitmap bitmap2) {
        a(canvas, bitmap.getWidth(), bitmap.getHeight(), bitmap2.getWidth(), bitmap2.getHeight());
    }

    private static void a(Canvas canvas, int i, int i2, int i3, int i4) {
        int i5 = (i * i4) / i2;
        int i6 = (i2 * i3) / i;
        if (i5 <= i3) {
            i5 = i3;
        } else {
            i6 = i4;
        }
        float f = i5 / i;
        canvas.translate(-(i5 > i3 ? (i5 - i3) / 2 : 0), -(i6 > i4 ? (i6 - i4) / 2 : 0));
        canvas.scale(f, f);
    }

    public static Bitmap a(Context context, Drawable drawable, int i, int i2, int i3, float f) {
        if (drawable == null) {
            return null;
        }
        if (i3 <= 0) {
            return bgq.D(drawable);
        }
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        if (intrinsicHeight <= 0 || intrinsicWidth < 0) {
            return null;
        }
        Bitmap createBitmap = Bitmap.createBitmap((int) (i * f), (int) (i2 * f), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        a(canvas, intrinsicWidth, intrinsicHeight, createBitmap.getWidth(), createBitmap.getHeight());
        drawable.setBounds(0, 0, intrinsicWidth, intrinsicHeight);
        drawable.draw(canvas);
        if (Build.VERSION.SDK_INT >= 18) {
            try {
                return bhz.a(context, createBitmap, i3);
            } catch (RSRuntimeException unused) {
                return bhy.a(createBitmap, i3, true);
            }
        }
        return bhy.a(createBitmap, i3, true);
    }
}
