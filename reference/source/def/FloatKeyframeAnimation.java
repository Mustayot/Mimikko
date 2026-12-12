/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ah
 * 原始类名 : FloatKeyframeAnimation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ah.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.List;

/* compiled from: FloatKeyframeAnimation.java */
/* loaded from: classes3.dex */
public class FloatKeyframeAnimation extends KeyframeAnimation<Float> {
    public ah(List<dp<Float>> list) {
        super(list);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // def.af
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public Float a(dp<Float> dpVar, float f) {
        Float f2;
        if (dpVar.ln == null || dpVar.lo == null) {
            throw new IllegalStateException("Missing values for keyframe.");
        }
        return (this.hx == null || (f2 = (Float) this.hx.b(dpVar.eO, dpVar.lq.floatValue(), dpVar.ln, dpVar.lo, f, ce(), getProgress())) == null) ? Float.valueOf(dm.lerp(dpVar.ln.floatValue(), dpVar.lo.floatValue(), f)) : f2;
    }
}
