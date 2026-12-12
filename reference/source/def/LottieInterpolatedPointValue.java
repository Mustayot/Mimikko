/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.dt
 * 原始类名 : LottieInterpolatedPointValue
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/dt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import android.view.animation.Interpolator;

/* compiled from: LottieInterpolatedPointValue.java */
/* loaded from: classes3.dex */
public class LottieInterpolatedPointValue extends LottieInterpolatedValue<PointF> {
    private final PointF hD;

    public dt(PointF pointF, PointF pointF2) {
        super(pointF, pointF2);
        this.hD = new PointF();
    }

    public dt(PointF pointF, PointF pointF2, Interpolator interpolator) {
        super(pointF, pointF2, interpolator);
        this.hD = new PointF();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // def.du
    public PointF a(PointF pointF, PointF pointF2, float f) {
        this.hD.set(dm.lerp(pointF.x, pointF2.x, f), dm.lerp(pointF.y, pointF2.y, f));
        return this.hD;
    }
}
