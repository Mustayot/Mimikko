/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.dm
 * 原始类名 : MiscUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/dm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Path;
import android.graphics.PointF;
import android.support.annotation.FloatRange;
import java.util.List;

/* compiled from: MiscUtils.java */
/* loaded from: classes3.dex */
public class MiscUtils {
    public static double a(double d, double d2, @FloatRange(from = 0.0d, to = 1.0d) double d3) {
        return d + (d3 * (d2 - d));
    }

    public static boolean a(float f, float f2, float f3) {
        return f >= f2 && f <= f3;
    }

    public static float lerp(float f, float f2, @FloatRange(from = 0.0d, to = 1.0d) float f3) {
        return f + (f3 * (f2 - f));
    }

    public static int lerp(int i, int i2, @FloatRange(from = 0.0d, to = 1.0d) float f) {
        return (int) (i + (f * (i2 - i)));
    }

    public static PointF a(PointF pointF, PointF pointF2) {
        return new PointF(pointF.x + pointF2.x, pointF.y + pointF2.y);
    }

    public static void a(com.airbnb.lottie.model.content.h hVar, Path path) {
        path.reset();
        PointF dn = hVar.dn();
        path.moveTo(dn.x, dn.y);
        PointF pointF = new PointF(dn.x, dn.y);
        for (int i = 0; i < hVar.m6do().size(); i++) {
            ba baVar = hVar.m6do().get(i);
            PointF cp = baVar.cp();
            PointF cq = baVar.cq();
            PointF cr = baVar.cr();
            if (cp.equals(pointF) && cq.equals(cr)) {
                path.lineTo(cr.x, cr.y);
            } else {
                path.cubicTo(cp.x, cp.y, cq.x, cq.y, cr.x, cr.y);
            }
            pointF.set(cr.x, cr.y);
        }
        if (hVar.isClosed()) {
            path.close();
        }
    }

    static int e(float f, float f2) {
        return floorMod((int) f, (int) f2);
    }

    private static int floorMod(int i, int i2) {
        return i - (i2 * floorDiv(i, i2));
    }

    private static int floorDiv(int i, int i2) {
        int i3 = i / i2;
        return (((i ^ i2) >= 0) || i % i2 == 0) ? i3 : i3 - 1;
    }

    public static int clamp(int i, int i2, int i3) {
        return Math.max(i2, Math.min(i3, i));
    }

    public static float clamp(float f, float f2, float f3) {
        return Math.max(f2, Math.min(f3, f));
    }

    public static void a(be beVar, int i, List<be> list, be beVar2, u uVar) {
        if (beVar.g(uVar.getName(), i)) {
            list.add(beVar2.B(uVar.getName()).a(uVar));
        }
    }
}
