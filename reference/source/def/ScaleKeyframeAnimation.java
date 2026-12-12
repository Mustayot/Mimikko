/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ap
 * 原始类名 : ScaleKeyframeAnimation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ap.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.List;

/* compiled from: ScaleKeyframeAnimation.java */
/* loaded from: classes3.dex */
public class ScaleKeyframeAnimation extends KeyframeAnimation<dz> {
    public ap(List<dp<dz>> list) {
        super(list);
    }

    @Override // def.af
    /* renamed from: f, reason: merged with bridge method [inline-methods] */
    public dz a(dp<dz> dpVar, float f) {
        dz dzVar;
        if (dpVar.ln == null || dpVar.lo == null) {
            throw new IllegalStateException("Missing values for keyframe.");
        }
        dz dzVar2 = dpVar.ln;
        dz dzVar3 = dpVar.lo;
        return (this.hx == null || (dzVar = (dz) this.hx.b(dpVar.eO, dpVar.lq.floatValue(), dzVar2, dzVar3, f, ce(), getProgress())) == null) ? new ScaleXY(dm.lerp(dzVar2.getScaleX(), dzVar3.getScaleX(), f), dm.lerp(dzVar2.getScaleY(), dzVar3.getScaleY(), f)) : dzVar;
    }
}
