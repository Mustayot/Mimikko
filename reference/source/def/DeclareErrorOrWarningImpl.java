/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cez
 * 原始类名 : DeclareErrorOrWarningImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cez.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: DeclareErrorOrWarningImpl.java */
/* loaded from: classes3.dex */
public class DeclareErrorOrWarningImpl implements org.aspectj.lang.reflect.h {
    private org.aspectj.lang.reflect.c dZW;
    private boolean daA;
    private org.aspectj.lang.reflect.z eab;
    private String msg;

    public cez(String str, String str2, boolean z, org.aspectj.lang.reflect.c cVar) {
        this.eab = new PointcutExpressionImpl(str);
        this.msg = str2;
        this.daA = z;
        this.dZW = cVar;
    }

    @Override // org.aspectj.lang.reflect.h
    public org.aspectj.lang.reflect.c aVp() {
        return this.dZW;
    }

    @Override // org.aspectj.lang.reflect.h
    public org.aspectj.lang.reflect.z aVt() {
        return this.eab;
    }

    @Override // org.aspectj.lang.reflect.h
    public String getMessage() {
        return this.msg;
    }

    @Override // org.aspectj.lang.reflect.h
    public boolean isError() {
        return this.daA;
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("declare ");
        stringBuffer.append(isError() ? "error : " : "warning : ");
        stringBuffer.append(aVt().aWi());
        stringBuffer.append(" : ");
        stringBuffer.append("\"");
        stringBuffer.append(getMessage());
        stringBuffer.append("\"");
        return stringBuffer.toString();
    }
}
