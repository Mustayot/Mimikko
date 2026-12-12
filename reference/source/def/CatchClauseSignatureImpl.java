/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chc
 * 原始类名 : CatchClauseSignatureImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: CatchClauseSignatureImpl.java */
/* loaded from: classes3.dex */
class CatchClauseSignatureImpl extends SignatureImpl implements org.aspectj.lang.reflect.e {
    Class ebs;
    String ebt;

    chc(Class cls, Class cls2, String str) {
        super(0, "catch", cls);
        this.ebs = cls2;
        this.ebt = str;
    }

    chc(String str) {
        super(str);
    }

    @Override // org.aspectj.lang.reflect.e
    public Class aWB() {
        if (this.ebs == null) {
            this.ebs = sO(3);
        }
        return this.ebs;
    }

    @Override // org.aspectj.lang.reflect.e
    public String aWC() {
        if (this.ebt == null) {
            this.ebt = sM(4);
        }
        return this.ebt;
    }

    @Override // def.chm
    protected String a(cho choVar) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("catch(");
        stringBuffer.append(choVar.aV(aWB()));
        stringBuffer.append(")");
        return stringBuffer.toString();
    }
}
