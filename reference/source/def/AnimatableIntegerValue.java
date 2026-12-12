/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bl
 * 原始类名 : AnimatableIntegerValue
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.List;

/* compiled from: AnimatableIntegerValue.java */
/* loaded from: classes3.dex */
public class AnimatableIntegerValue extends BaseAnimatableValue<Integer, Integer> {
    @Override // def.bv
    public /* bridge */ /* synthetic */ String toString() {
        return super.toString();
    }

    public bl() {
        super(100);
    }

    public bl(List<dp<Integer>> list) {
        super((List) list);
    }

    @Override // def.bu
    public af<Integer, Integer> cB() {
        return new IntegerKeyframeAnimation(this.hw);
    }
}
