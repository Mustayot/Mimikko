/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chb
 * 原始类名 : AdviceSignatureImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Method;
import java.util.StringTokenizer;

/* compiled from: AdviceSignatureImpl.java */
/* loaded from: classes3.dex */
class AdviceSignatureImpl extends CodeSignatureImpl implements org.aspectj.lang.reflect.b {
    private Method dZC;
    Class returnType;

    chb(int i, String str, Class cls, Class[] clsArr, String[] strArr, Class[] clsArr2, Class cls2) {
        super(i, str, cls, clsArr, strArr, clsArr2);
        this.dZC = null;
        this.returnType = cls2;
    }

    chb(String str) {
        super(str);
        this.dZC = null;
    }

    @Override // org.aspectj.lang.reflect.b
    public Class getReturnType() {
        if (this.returnType == null) {
            this.returnType = sO(6);
        }
        return this.returnType;
    }

    @Override // def.chm
    protected String a(cho choVar) {
        StringBuffer stringBuffer = new StringBuffer();
        if (choVar.ebV) {
            stringBuffer.append(choVar.aV(getReturnType()));
        }
        if (choVar.ebV) {
            stringBuffer.append(" ");
        }
        stringBuffer.append(choVar.n(aWs(), aWt()));
        stringBuffer.append(".");
        stringBuffer.append(pi(getName()));
        choVar.e(stringBuffer, getParameterTypes());
        choVar.f(stringBuffer, getExceptionTypes());
        return stringBuffer.toString();
    }

    private String pi(String str) {
        if (str.indexOf(36) == -1) {
            return str;
        }
        StringTokenizer stringTokenizer = new StringTokenizer(str, "$");
        while (stringTokenizer.hasMoreTokens()) {
            String nextToken = stringTokenizer.nextToken();
            if (nextToken.startsWith("before") || nextToken.startsWith("after") || nextToken.startsWith("around")) {
                return nextToken;
            }
        }
        return str;
    }

    @Override // org.aspectj.lang.reflect.b
    public Method aWA() {
        if (this.dZC == null) {
            try {
                this.dZC = aWs().getDeclaredMethod(getName(), getParameterTypes());
            } catch (Exception unused) {
            }
        }
        return this.dZC;
    }
}
