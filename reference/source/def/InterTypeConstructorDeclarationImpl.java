/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cfd
 * 原始类名 : InterTypeConstructorDeclarationImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cfd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Type;

/* compiled from: InterTypeConstructorDeclarationImpl.java */
/* loaded from: classes3.dex */
public class InterTypeConstructorDeclarationImpl extends InterTypeDeclarationImpl implements org.aspectj.lang.reflect.n {
    private Method ean;

    public cfd(org.aspectj.lang.reflect.c<?> cVar, String str, int i, Method method) {
        super(cVar, str, i);
        this.ean = method;
    }

    @Override // org.aspectj.lang.reflect.n
    public org.aspectj.lang.reflect.c<?>[] aVq() {
        Class<?>[] parameterTypes = this.ean.getParameterTypes();
        org.aspectj.lang.reflect.c<?>[] cVarArr = new org.aspectj.lang.reflect.c[parameterTypes.length - 1];
        for (int i = 1; i < parameterTypes.length; i++) {
            cVarArr[i - 1] = org.aspectj.lang.reflect.d.aQ(parameterTypes[i]);
        }
        return cVarArr;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // org.aspectj.lang.reflect.n
    public Type[] getGenericParameterTypes() {
        Type[] genericParameterTypes = this.ean.getGenericParameterTypes();
        org.aspectj.lang.reflect.c[] cVarArr = new org.aspectj.lang.reflect.c[genericParameterTypes.length - 1];
        for (int i = 1; i < genericParameterTypes.length; i++) {
            if (genericParameterTypes[i] instanceof Class) {
                cVarArr[i - 1] = org.aspectj.lang.reflect.d.aQ((Class) genericParameterTypes[i]);
            } else {
                cVarArr[i - 1] = genericParameterTypes[i];
            }
        }
        return cVarArr;
    }

    @Override // org.aspectj.lang.reflect.n
    public org.aspectj.lang.reflect.c<?>[] aVr() {
        Class<?>[] exceptionTypes = this.ean.getExceptionTypes();
        org.aspectj.lang.reflect.c<?>[] cVarArr = new org.aspectj.lang.reflect.c[exceptionTypes.length];
        for (int i = 0; i < exceptionTypes.length; i++) {
            cVarArr[i] = org.aspectj.lang.reflect.d.aQ(exceptionTypes[i]);
        }
        return cVarArr;
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(Modifier.toString(getModifiers()));
        stringBuffer.append(" ");
        stringBuffer.append(this.eao);
        stringBuffer.append(".new");
        stringBuffer.append("(");
        org.aspectj.lang.reflect.c<?>[] aVq = aVq();
        for (int i = 0; i < aVq.length - 1; i++) {
            stringBuffer.append(aVq[i].toString());
            stringBuffer.append(", ");
        }
        if (aVq.length > 0) {
            stringBuffer.append(aVq[aVq.length - 1].toString());
        }
        stringBuffer.append(")");
        return stringBuffer.toString();
    }
}
