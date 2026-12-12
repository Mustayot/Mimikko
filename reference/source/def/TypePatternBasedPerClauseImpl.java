/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cfn
 * 原始类名 : TypePatternBasedPerClauseImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cfn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import org.aspectj.lang.reflect.PerClauseKind;

/* compiled from: TypePatternBasedPerClauseImpl.java */
/* loaded from: classes3.dex */
public class TypePatternBasedPerClauseImpl extends PerClauseImpl implements org.aspectj.lang.reflect.ad {
    private org.aspectj.lang.reflect.ac dZY;

    public cfn(PerClauseKind perClauseKind, String str) {
        super(perClauseKind);
        this.dZY = new TypePatternImpl(str);
    }

    @Override // org.aspectj.lang.reflect.ad
    public org.aspectj.lang.reflect.ac aVW() {
        return this.dZY;
    }

    @Override // def.cfh
    public String toString() {
        return "pertypewithin(" + this.dZY.aWi() + ")";
    }
}
