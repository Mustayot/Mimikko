/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ar
 * 原始类名 : SplitDimensionPathKeyframeAnimation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ar.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import java.util.Collections;

/* compiled from: SplitDimensionPathKeyframeAnimation.java */
/* loaded from: classes3.dex */
public class SplitDimensionPathKeyframeAnimation extends BaseKeyframeAnimation<PointF, PointF> {
    private final PointF hD;
    private final af<Float, Float> hJ;
    private final af<Float, Float> hK;

    public ar(af<Float, Float> afVar, af<Float, Float> afVar2) {
        super(Collections.emptyList());
        this.hD = new PointF();
        this.hJ = afVar;
        this.hK = afVar2;
        setProgress(getProgress());
    }

    @Override // def.af
    public void setProgress(float f) {
        this.hJ.setProgress(f);
        this.hK.setProgress(f);
        this.hD.set(this.hJ.getValue().floatValue(), this.hK.getValue().floatValue());
        for (int i = 0; i < this.listeners.size(); i++) {
            this.listeners.get(i).bP();
        }
    }

    @Override // def.af
    /* renamed from: cl, reason: merged with bridge method [inline-methods] */
    public PointF getValue() {
        return a(null, 0.0f);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // def.af
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public PointF a(dp<PointF> dpVar, float f) {
        return this.hD;
    }
}
