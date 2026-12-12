/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bm
 * 原始类名 : AnimatablePathValue
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import java.util.Collections;
import java.util.List;

/* compiled from: AnimatablePathValue.java */
/* loaded from: classes3.dex */
public class AnimatablePathValue implements AnimatableValue<PointF, PointF> {
    private final List<dp<PointF>> hw;

    public bm() {
        this.hw = Collections.singletonList(new Keyframe(new PointF(0.0f, 0.0f)));
    }

    public bm(List<dp<PointF>> list) {
        this.hw = list;
    }

    @Override // def.bu
    public af<PointF, PointF> cB() {
        if (this.hw.get(0).ec()) {
            return new PointKeyframeAnimation(this.hw);
        }
        return new PathKeyframeAnimation(this.hw);
    }
}
