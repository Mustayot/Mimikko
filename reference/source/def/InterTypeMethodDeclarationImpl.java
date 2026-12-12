/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cfg
 * 原始类名 : InterTypeMethodDeclarationImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cfg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Type;
import java.lang.reflect.TypeVariable;

/* compiled from: InterTypeMethodDeclarationImpl.java */
/* loaded from: classes3.dex */
public class InterTypeMethodDeclarationImpl extends InterTypeDeclarationImpl implements org.aspectj.lang.reflect.q {
    private Type[] dZF;
    private org.aspectj.lang.reflect.c<?>[] dZG;
    private org.aspectj.lang.reflect.c<?>[] dZH;
    private Method ean;
    private int eas;
    private org.aspectj.lang.reflect.c<?> eat;
    private Type eau;
    private String name;

    public cfg(org.aspectj.lang.reflect.c<?> cVar, String str, int i, String str2, Method method) {
        super(cVar, str, i);
        this.eas = 1;
        this.name = str2;
        this.ean = method;
    }

    public cfg(org.aspectj.lang.reflect.c<?> cVar, org.aspectj.lang.reflect.c<?> cVar2, Method method, int i) {
        super(cVar, cVar2, i);
        this.eas = 1;
        this.eas = 0;
        this.name = method.getName();
        this.ean = method;
    }

    @Override // org.aspectj.lang.reflect.q
    public String getName() {
        return this.name;
    }

    @Override // org.aspectj.lang.reflect.q
    public org.aspectj.lang.reflect.c<?> aWg() {
        return org.aspectj.lang.reflect.d.aQ(this.ean.getReturnType());
    }

    @Override // org.aspectj.lang.reflect.q
    public Type getGenericReturnType() {
        Type genericReturnType = this.ean.getGenericReturnType();
        return genericReturnType instanceof Class ? org.aspectj.lang.reflect.d.aQ((Class) genericReturnType) : genericReturnType;
    }

    @Override // org.aspectj.lang.reflect.q
    public org.aspectj.lang.reflect.c<?>[] aVq() {
        Class<?>[] parameterTypes = this.ean.getParameterTypes();
        org.aspectj.lang.reflect.c<?>[] cVarArr = new org.aspectj.lang.reflect.c[parameterTypes.length - this.eas];
        for (int i = this.eas; i < parameterTypes.length; i++) {
            cVarArr[i - this.eas] = org.aspectj.lang.reflect.d.aQ(parameterTypes[i]);
        }
        return cVarArr;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // org.aspectj.lang.reflect.q
    public Type[] getGenericParameterTypes() {
        Type[] genericParameterTypes = this.ean.getGenericParameterTypes();
        org.aspectj.lang.reflect.c[] cVarArr = new org.aspectj.lang.reflect.c[genericParameterTypes.length - this.eas];
        for (int i = this.eas; i < genericParameterTypes.length; i++) {
            if (genericParameterTypes[i] instanceof Class) {
                cVarArr[i - this.eas] = org.aspectj.lang.reflect.d.aQ((Class) genericParameterTypes[i]);
            } else {
                cVarArr[i - this.eas] = genericParameterTypes[i];
            }
        }
        return cVarArr;
    }

    @Override // org.aspectj.lang.reflect.q
    public TypeVariable<Method>[] getTypeParameters() {
        return this.ean.getTypeParameters();
    }

    @Override // org.aspectj.lang.reflect.q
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
        stringBuffer.append(aWg().toString());
        stringBuffer.append(" ");
        stringBuffer.append(this.eao);
        stringBuffer.append(".");
        stringBuffer.append(getName());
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
