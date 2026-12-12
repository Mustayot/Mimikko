/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ag
 * 原始类名 : ColorKeyframeAnimation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ag.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.List;

/* compiled from: ColorKeyframeAnimation.java */
/* loaded from: classes3.dex */
public class ColorKeyframeAnimation extends KeyframeAnimation<Integer> {
    public ag(List<dp<Integer>> list) {
        super(list);
    }

    @Override // def.af
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public Integer a(dp<Integer> dpVar, float f) {
        Integer num;
        if (dpVar.ln == null || dpVar.lo == null) {
            throw new IllegalStateException("Missing values for keyframe.");
        }
        int intValue = dpVar.ln.intValue();
        int intValue2 = dpVar.lo.intValue();
        return (this.hx == null || (num = (Integer) this.hx.b(dpVar.eO, dpVar.lq.floatValue(), Integer.valueOf(intValue), Integer.valueOf(intValue2), f, ce(), getProgress())) == null) ? Integer.valueOf(dj.a(f, intValue, intValue2)) : num;
    }
}
