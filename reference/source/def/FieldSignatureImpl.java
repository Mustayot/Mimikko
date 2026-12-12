/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chg
 * 原始类名 : FieldSignatureImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Field;

/* compiled from: FieldSignatureImpl.java */
/* loaded from: classes3.dex */
public class FieldSignatureImpl extends MemberSignatureImpl implements org.aspectj.lang.reflect.l {
    private Field aUl;
    Class ebC;

    chg(int i, String str, Class cls, Class cls2) {
        super(i, str, cls);
        this.ebC = cls2;
    }

    chg(String str) {
        super(str);
    }

    @Override // org.aspectj.lang.reflect.l
    public Class aWE() {
        if (this.ebC == null) {
            this.ebC = sO(3);
        }
        return this.ebC;
    }

    @Override // def.chm
    protected String a(cho choVar) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(choVar.sR(getModifiers()));
        if (choVar.ebV) {
            stringBuffer.append(choVar.aV(aWE()));
        }
        if (choVar.ebV) {
            stringBuffer.append(" ");
        }
        stringBuffer.append(choVar.n(aWs(), aWt()));
        stringBuffer.append(".");
        stringBuffer.append(getName());
        return stringBuffer.toString();
    }

    @Override // org.aspectj.lang.reflect.l
    public Field aWF() {
        if (this.aUl == null) {
            try {
                this.aUl = aWs().getDeclaredField(getName());
            } catch (Exception unused) {
            }
        }
        return this.aUl;
    }
}
