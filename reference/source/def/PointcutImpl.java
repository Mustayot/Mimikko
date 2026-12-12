/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cfk
 * 原始类名 : PointcutImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cfk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Method;
import java.util.StringTokenizer;

/* compiled from: PointcutImpl.java */
/* loaded from: classes3.dex */
public class PointcutImpl implements org.aspectj.lang.reflect.x {
    private final org.aspectj.lang.reflect.c dZW;
    private final org.aspectj.lang.reflect.z eab;
    private final Method ean;
    private String[] eay;
    private final String name;

    protected cfk(String str, String str2, Method method, org.aspectj.lang.reflect.c cVar, String str3) {
        this.eay = new String[0];
        this.name = str;
        this.eab = new PointcutExpressionImpl(str2);
        this.ean = method;
        this.dZW = cVar;
        this.eay = pg(str3);
    }

    @Override // org.aspectj.lang.reflect.x
    public org.aspectj.lang.reflect.z aVt() {
        return this.eab;
    }

    @Override // org.aspectj.lang.reflect.x
    public String getName() {
        return this.name;
    }

    @Override // org.aspectj.lang.reflect.x
    public int getModifiers() {
        return this.ean.getModifiers();
    }

    @Override // org.aspectj.lang.reflect.x
    public org.aspectj.lang.reflect.c<?>[] aVq() {
        Class<?>[] parameterTypes = this.ean.getParameterTypes();
        org.aspectj.lang.reflect.c<?>[] cVarArr = new org.aspectj.lang.reflect.c[parameterTypes.length];
        for (int i = 0; i < cVarArr.length; i++) {
            cVarArr[i] = org.aspectj.lang.reflect.d.aQ(parameterTypes[i]);
        }
        return cVarArr;
    }

    @Override // org.aspectj.lang.reflect.x
    public org.aspectj.lang.reflect.c aVp() {
        return this.dZW;
    }

    @Override // org.aspectj.lang.reflect.x
    public String[] aWj() {
        return this.eay;
    }

    private String[] pg(String str) {
        StringTokenizer stringTokenizer = new StringTokenizer(str, ",");
        String[] strArr = new String[stringTokenizer.countTokens()];
        for (int i = 0; i < strArr.length; i++) {
            strArr[i] = stringTokenizer.nextToken().trim();
        }
        return strArr;
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(getName());
        stringBuffer.append("(");
        org.aspectj.lang.reflect.c<?>[] aVq = aVq();
        int i = 0;
        while (i < aVq.length) {
            stringBuffer.append(aVq[i].getName());
            if (this.eay != null && this.eay[i] != null) {
                stringBuffer.append(" ");
                stringBuffer.append(this.eay[i]);
            }
            i++;
            if (i < aVq.length) {
                stringBuffer.append(",");
            }
        }
        stringBuffer.append(") : ");
        stringBuffer.append(aVt().aWi());
        return stringBuffer.toString();
    }
}
