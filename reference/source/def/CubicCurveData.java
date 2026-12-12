/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ba
 * 原始类名 : CubicCurveData
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ba.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import android.support.annotation.RestrictTo;

/* compiled from: CubicCurveData.java */
@RestrictTo({RestrictTo.Scope.LIBRARY})
/* loaded from: classes3.dex */
public class CubicCurveData {
    private final PointF ie;

    /* renamed from: if, reason: not valid java name */
    private final PointF f1if;
    private final PointF ig;

    public ba() {
        this.ie = new PointF();
        this.f1if = new PointF();
        this.ig = new PointF();
    }

    public ba(PointF pointF, PointF pointF2, PointF pointF3) {
        this.ie = pointF;
        this.f1if = pointF2;
        this.ig = pointF3;
    }

    public void a(float f, float f2) {
        this.ie.set(f, f2);
    }

    public PointF cp() {
        return this.ie;
    }

    public void b(float f, float f2) {
        this.f1if.set(f, f2);
    }

    public PointF cq() {
        return this.f1if;
    }

    public void c(float f, float f2) {
        this.ig.set(f, f2);
    }

    public PointF cr() {
        return this.ig;
    }
}
