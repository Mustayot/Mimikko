/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.dn
 * 原始类名 : Utils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/dn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.res.Resources;
import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.PointF;
import android.support.annotation.Nullable;
import java.io.Closeable;

/* compiled from: Utils.java */
/* loaded from: classes3.dex */
public final class Utils {
    public static final int lj = 1000000000;
    private static final PathMeasure hG = new PathMeasure();
    private static final Path hI = new Path();
    private static final Path lk = new Path();
    private static final float[] points = new float[4];
    private static final float ll = (float) Math.sqrt(2.0d);
    private static float lm = -1.0f;

    public static boolean a(int i, int i2, int i3, int i4, int i5, int i6) {
        if (i < i4) {
            return false;
        }
        if (i > i4) {
            return true;
        }
        if (i2 < i5) {
            return false;
        }
        return i2 > i5 || i3 >= i6;
    }

    public static int b(float f, float f2, float f3, float f4) {
        int i = f != 0.0f ? (int) (527 * f) : 17;
        if (f2 != 0.0f) {
            i = (int) (i * 31 * f2);
        }
        if (f3 != 0.0f) {
            i = (int) (i * 31 * f3);
        }
        return f4 != 0.0f ? (int) (i * 31 * f4) : i;
    }

    private dn() {
    }

    public static Path a(PointF pointF, PointF pointF2, PointF pointF3, PointF pointF4) {
        Path path = new Path();
        path.moveTo(pointF.x, pointF.y);
        if (pointF3 != null && pointF4 != null && (pointF3.length() != 0.0f || pointF4.length() != 0.0f)) {
            path.cubicTo(pointF3.x + pointF.x, pointF.y + pointF3.y, pointF2.x + pointF4.x, pointF2.y + pointF4.y, pointF2.x, pointF2.y);
        } else {
            path.lineTo(pointF2.x, pointF2.y);
        }
        return path;
    }

    public static void closeQuietly(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (RuntimeException e) {
                throw e;
            } catch (Exception unused) {
            }
        }
    }

    public static float b(Matrix matrix) {
        points[0] = 0.0f;
        points[1] = 0.0f;
        points[2] = ll;
        points[3] = ll;
        matrix.mapPoints(points);
        return ((float) Math.hypot(points[2] - points[0], points[3] - points[1])) / 2.0f;
    }

    public static void a(Path path, @Nullable ad adVar) {
        if (adVar == null) {
            return;
        }
        a(path, adVar.bZ().getValue().floatValue() / 100.0f, adVar.ca().getValue().floatValue() / 100.0f, adVar.cb().getValue().floatValue() / 360.0f);
    }

    public static void a(Path path, float f, float f2, float f3) {
        com.airbnb.lottie.e.beginSection("applyTrimPathIfNeeded");
        hG.setPath(path, false);
        float length = hG.getLength();
        if (f == 1.0f && f2 == 0.0f) {
            com.airbnb.lottie.e.n("applyTrimPathIfNeeded");
            return;
        }
        if (length < 1.0f || Math.abs((f2 - f) - 1.0f) < 0.01d) {
            com.airbnb.lottie.e.n("applyTrimPathIfNeeded");
            return;
        }
        float f4 = f * length;
        float f5 = f2 * length;
        float f6 = f3 * length;
        float min = Math.min(f4, f5) + f6;
        float max = Math.max(f4, f5) + f6;
        if (min >= length && max >= length) {
            min = dm.e(min, length);
            max = dm.e(max, length);
        }
        if (min < 0.0f) {
            min = dm.e(min, length);
        }
        if (max < 0.0f) {
            max = dm.e(max, length);
        }
        if (min == max) {
            path.reset();
            com.airbnb.lottie.e.n("applyTrimPathIfNeeded");
            return;
        }
        if (min >= max) {
            min -= length;
        }
        hI.reset();
        hG.getSegment(min, max, hI, true);
        if (max > length) {
            lk.reset();
            hG.getSegment(0.0f, max % length, lk, true);
            hI.addPath(lk);
        } else if (min < 0.0f) {
            lk.reset();
            hG.getSegment(min + length, length, lk, true);
            hI.addPath(lk);
        }
        path.set(hI);
        com.airbnb.lottie.e.n("applyTrimPathIfNeeded");
    }

    public static float eb() {
        if (lm == -1.0f) {
            lm = Resources.getSystem().getDisplayMetrics().density;
        }
        return lm;
    }
}
