/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bv
 * 原始类名 : BaseAnimatableValue
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* compiled from: BaseAnimatableValue.java */
/* loaded from: classes3.dex */
abstract class BaseAnimatableValue<V, O> implements AnimatableValue<V, O> {
    final List<dp<V>> hw;

    bv(V v) {
        this(Collections.singletonList(new Keyframe(v)));
    }

    bv(List<dp<V>> list) {
        this.hw = list;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        if (!this.hw.isEmpty()) {
            sb.append("values=");
            sb.append(Arrays.toString(this.hw.toArray()));
        }
        return sb.toString();
    }
}
