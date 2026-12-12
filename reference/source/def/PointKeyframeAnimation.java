/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ao
 * 原始类名 : PointKeyframeAnimation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ao.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import java.util.List;

/* compiled from: PointKeyframeAnimation.java */
/* loaded from: classes3.dex */
public class PointKeyframeAnimation extends KeyframeAnimation<PointF> {
    private final PointF hD;

    public ao(List<dp<PointF>> list) {
        super(list);
        this.hD = new PointF();
    }

    @Override // def.af
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public PointF a(dp<PointF> dpVar, float f) {
        PointF pointF;
        if (dpVar.ln == null || dpVar.lo == null) {
            throw new IllegalStateException("Missing values for keyframe.");
        }
        PointF pointF2 = dpVar.ln;
        PointF pointF3 = dpVar.lo;
        if (this.hx != null && (pointF = (PointF) this.hx.b(dpVar.eO, dpVar.lq.floatValue(), pointF2, pointF3, f, ce(), getProgress())) != null) {
            return pointF;
        }
        this.hD.set(pointF2.x + ((pointF3.x - pointF2.x) * f), pointF2.y + (f * (pointF3.y - pointF2.y)));
        return this.hD;
    }
}
