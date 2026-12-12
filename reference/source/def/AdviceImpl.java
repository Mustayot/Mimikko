/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cew
 * 原始类名 : AdviceImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cew.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Method;
import java.lang.reflect.Type;
import org.aspectj.lang.reflect.AdviceKind;

/* compiled from: AdviceImpl.java */
/* loaded from: classes3.dex */
public class AdviceImpl implements org.aspectj.lang.reflect.a {
    private static final String dZA = "org.aspectj.runtime.internal";
    private final AdviceKind dZB;
    private final Method dZC;
    private org.aspectj.lang.reflect.z dZD;
    private boolean dZE;
    private Type[] dZF;
    private org.aspectj.lang.reflect.c[] dZG;
    private org.aspectj.lang.reflect.c[] dZH;

    protected cew(Method method, String str, AdviceKind adviceKind) {
        this.dZE = false;
        this.dZB = adviceKind;
        this.dZC = method;
        this.dZD = new PointcutExpressionImpl(str);
    }

    protected cew(Method method, String str, AdviceKind adviceKind, String str2) {
        this(method, str, adviceKind);
        this.dZE = true;
    }

    @Override // org.aspectj.lang.reflect.a
    public org.aspectj.lang.reflect.c aVp() {
        return org.aspectj.lang.reflect.d.aQ(this.dZC.getDeclaringClass());
    }

    @Override // org.aspectj.lang.reflect.a
    public Type[] getGenericParameterTypes() {
        if (this.dZF == null) {
            Type[] genericParameterTypes = this.dZC.getGenericParameterTypes();
            int i = 0;
            for (Type type : genericParameterTypes) {
                if ((type instanceof Class) && ((Class) type).getPackage().getName().equals(dZA)) {
                    i++;
                }
            }
            this.dZF = new Type[genericParameterTypes.length - i];
            for (int i2 = 0; i2 < this.dZF.length; i2++) {
                if (genericParameterTypes[i2] instanceof Class) {
                    this.dZF[i2] = org.aspectj.lang.reflect.d.aQ((Class) genericParameterTypes[i2]);
                } else {
                    this.dZF[i2] = genericParameterTypes[i2];
                }
            }
        }
        return this.dZF;
    }

    @Override // org.aspectj.lang.reflect.a
    public org.aspectj.lang.reflect.c<?>[] aVq() {
        if (this.dZG == null) {
            Class<?>[] parameterTypes = this.dZC.getParameterTypes();
            int i = 0;
            for (Class<?> cls : parameterTypes) {
                if (cls.getPackage().getName().equals(dZA)) {
                    i++;
                }
            }
            this.dZG = new org.aspectj.lang.reflect.c[parameterTypes.length - i];
            for (int i2 = 0; i2 < this.dZG.length; i2++) {
                this.dZG[i2] = org.aspectj.lang.reflect.d.aQ(parameterTypes[i2]);
            }
        }
        return this.dZG;
    }

    @Override // org.aspectj.lang.reflect.a
    public org.aspectj.lang.reflect.c<?>[] aVr() {
        if (this.dZH == null) {
            Class<?>[] exceptionTypes = this.dZC.getExceptionTypes();
            this.dZH = new org.aspectj.lang.reflect.c[exceptionTypes.length];
            for (int i = 0; i < exceptionTypes.length; i++) {
                this.dZH[i] = org.aspectj.lang.reflect.d.aQ(exceptionTypes[i]);
            }
        }
        return this.dZH;
    }

    @Override // org.aspectj.lang.reflect.a
    public AdviceKind aVs() {
        return this.dZB;
    }

    @Override // org.aspectj.lang.reflect.a
    public String getName() {
        String name = this.dZC.getName();
        if (!name.startsWith("ajc$")) {
            return name;
        }
        cfw cfwVar = (cfw) this.dZC.getAnnotation(cfw.class);
        return cfwVar != null ? cfwVar.value() : "";
    }

    @Override // org.aspectj.lang.reflect.a
    public org.aspectj.lang.reflect.z aVt() {
        return this.dZD;
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        if (getName().length() > 0) {
            stringBuffer.append("@AdviceName(\"");
            stringBuffer.append(getName());
            stringBuffer.append("\") ");
        }
        if (aVs() == AdviceKind.AROUND) {
            stringBuffer.append(this.dZC.getGenericReturnType().toString());
            stringBuffer.append(" ");
        }
        switch (aVs()) {
            case AFTER:
                stringBuffer.append("after(");
                break;
            case AFTER_RETURNING:
                stringBuffer.append("after(");
                break;
            case AFTER_THROWING:
                stringBuffer.append("after(");
                break;
            case AROUND:
                stringBuffer.append("around(");
                break;
            case BEFORE:
                stringBuffer.append("before(");
                break;
        }
        org.aspectj.lang.reflect.c<?>[] aVq = aVq();
        int length = aVq.length;
        if (this.dZE) {
            length--;
        }
        int i = 0;
        int i2 = 0;
        while (i2 < length) {
            stringBuffer.append(aVq[i2].getName());
            i2++;
            if (i2 < length) {
                stringBuffer.append(",");
            }
        }
        stringBuffer.append(") ");
        switch (aVs()) {
            case AFTER_RETURNING:
                stringBuffer.append("returning");
                if (this.dZE) {
                    stringBuffer.append("(");
                    stringBuffer.append(aVq[length - 1].getName());
                    stringBuffer.append(") ");
                }
            case AFTER_THROWING:
                stringBuffer.append("throwing");
                if (this.dZE) {
                    stringBuffer.append("(");
                    stringBuffer.append(aVq[length - 1].getName());
                    stringBuffer.append(") ");
                    break;
                }
                break;
        }
        org.aspectj.lang.reflect.c<?>[] aVr = aVr();
        if (aVr.length > 0) {
            stringBuffer.append("throws ");
            while (i < aVr.length) {
                stringBuffer.append(aVr[i].getName());
                i++;
                if (i < aVr.length) {
                    stringBuffer.append(",");
                }
            }
            stringBuffer.append(" ");
        }
        stringBuffer.append(": ");
        stringBuffer.append(aVt().aWi());
        return stringBuffer.toString();
    }
}
