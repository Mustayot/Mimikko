/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cfi
 * 原始类名 : PointcutBasedPerClauseImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cfi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import org.aspectj.lang.reflect.PerClauseKind;

/* compiled from: PointcutBasedPerClauseImpl.java */
/* loaded from: classes3.dex */
public class PointcutBasedPerClauseImpl extends PerClauseImpl implements org.aspectj.lang.reflect.y {
    private final org.aspectj.lang.reflect.z dZD;

    public cfi(PerClauseKind perClauseKind, String str) {
        super(perClauseKind);
        this.dZD = new PointcutExpressionImpl(str);
    }

    @Override // org.aspectj.lang.reflect.y
    public org.aspectj.lang.reflect.z aVt() {
        return this.dZD;
    }

    @Override // def.cfh
    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        switch (aWh()) {
            case PERCFLOW:
                stringBuffer.append("percflow(");
                break;
            case PERCFLOWBELOW:
                stringBuffer.append("percflowbelow(");
                break;
            case PERTARGET:
                stringBuffer.append("pertarget(");
                break;
            case PERTHIS:
                stringBuffer.append("perthis(");
                break;
        }
        stringBuffer.append(this.dZD.aWi());
        stringBuffer.append(")");
        return stringBuffer.toString();
    }
}
