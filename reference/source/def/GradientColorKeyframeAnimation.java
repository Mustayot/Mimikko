/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ai
 * 原始类名 : GradientColorKeyframeAnimation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ai.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.List;

/* compiled from: GradientColorKeyframeAnimation.java */
/* loaded from: classes3.dex */
public class GradientColorKeyframeAnimation extends KeyframeAnimation<com.airbnb.lottie.model.content.c> {
    private final com.airbnb.lottie.model.content.c hz;

    public ai(List<dp<com.airbnb.lottie.model.content.c>> list) {
        super(list);
        com.airbnb.lottie.model.content.c cVar = list.get(0).ln;
        int size = cVar != null ? cVar.getSize() : 0;
        this.hz = new com.airbnb.lottie.model.content.c(new float[size], new int[size]);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // def.af
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public com.airbnb.lottie.model.content.c a(dp<com.airbnb.lottie.model.content.c> dpVar, float f) {
        this.hz.a(dpVar.ln, dpVar.lo, f);
        return this.hz;
    }
}
