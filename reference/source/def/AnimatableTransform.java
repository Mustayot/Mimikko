/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bt
 * 原始类名 : AnimatableTransform
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import android.support.annotation.Nullable;

/* compiled from: AnimatableTransform.java */
/* loaded from: classes3.dex */
public class AnimatableTransform implements com.airbnb.lottie.model.content.b, w {
    private final bm iJ;
    private final bu<PointF, PointF> iK;
    private final bo iL;
    private final bj iM;
    private final bl iN;

    @Nullable
    private final bj iO;

    @Nullable
    private final bj iP;

    @Override // com.airbnb.lottie.model.content.b
    @Nullable
    public m a(com.airbnb.lottie.h hVar, com.airbnb.lottie.model.layer.a aVar) {
        return null;
    }

    public bt() {
        this(new AnimatablePathValue(), new AnimatablePathValue(), new AnimatableScaleValue(), new AnimatableFloatValue(), new AnimatableIntegerValue(), new AnimatableFloatValue(), new AnimatableFloatValue());
    }

    public bt(bm bmVar, bu<PointF, PointF> buVar, bo boVar, bj bjVar, bl blVar, @Nullable bj bjVar2, @Nullable bj bjVar3) {
        this.iJ = bmVar;
        this.iK = buVar;
        this.iL = boVar;
        this.iM = bjVar;
        this.iN = blVar;
        this.iO = bjVar2;
        this.iP = bjVar3;
    }

    public bm cD() {
        return this.iJ;
    }

    public bu<PointF, PointF> cE() {
        return this.iK;
    }

    public bo cF() {
        return this.iL;
    }

    public bj cG() {
        return this.iM;
    }

    public bl cH() {
        return this.iN;
    }

    @Nullable
    public bj cI() {
        return this.iO;
    }

    @Nullable
    public bj cJ() {
        return this.iP;
    }

    public at cK() {
        return new TransformKeyframeAnimation(this);
    }
}
