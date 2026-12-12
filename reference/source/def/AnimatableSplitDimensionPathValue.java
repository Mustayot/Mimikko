/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bq
 * 原始类名 : AnimatableSplitDimensionPathValue
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;

/* compiled from: AnimatableSplitDimensionPathValue.java */
/* loaded from: classes3.dex */
public class AnimatableSplitDimensionPathValue implements AnimatableValue<PointF, PointF> {
    private final bj iD;
    private final bj iE;

    public bq(bj bjVar, bj bjVar2) {
        this.iD = bjVar;
        this.iE = bjVar2;
    }

    @Override // def.bu
    public af<PointF, PointF> cB() {
        return new SplitDimensionPathKeyframeAnimation(this.iD.cB(), this.iE.cB());
    }
}
