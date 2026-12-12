/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chp
 * 原始类名 : UnlockSignatureImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: UnlockSignatureImpl.java */
/* loaded from: classes3.dex */
class UnlockSignatureImpl extends SignatureImpl implements org.aspectj.lang.reflect.ae {
    private Class ebs;

    chp(Class cls) {
        super(8, cfr.eaW, cls);
        this.ebs = cls;
    }

    chp(String str) {
        super(str);
    }

    @Override // def.chm
    protected String a(cho choVar) {
        if (this.ebs == null) {
            this.ebs = sO(3);
        }
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("unlock(");
        stringBuffer.append(choVar.aV(this.ebs));
        stringBuffer.append(")");
        return stringBuffer.toString();
    }

    public Class aWB() {
        if (this.ebs == null) {
            this.ebs = sO(3);
        }
        return this.ebs;
    }
}
