/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aj
 * 原始类名 : IntegerKeyframeAnimation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.List;

/* compiled from: IntegerKeyframeAnimation.java */
/* loaded from: classes3.dex */
public class IntegerKeyframeAnimation extends KeyframeAnimation<Integer> {
    public aj(List<dp<Integer>> list) {
        super(list);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // def.af
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public Integer a(dp<Integer> dpVar, float f) {
        Integer num;
        if (dpVar.ln == null || dpVar.lo == null) {
            throw new IllegalStateException("Missing values for keyframe.");
        }
        return (this.hx == null || (num = (Integer) this.hx.b(dpVar.eO, dpVar.lq.floatValue(), dpVar.ln, dpVar.lo, f, ce(), getProgress())) == null) ? Integer.valueOf(dm.lerp(dpVar.ln.intValue(), dpVar.lo.intValue(), f)) : num;
    }
}
