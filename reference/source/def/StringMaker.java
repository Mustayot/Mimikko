/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cho
 * 原始类名 : StringMaker
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cho.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Modifier;

/* compiled from: StringMaker.java */
/* loaded from: classes3.dex */
class StringMaker {
    static cho ecd = new StringMaker();
    static cho ece;
    static cho ecf;
    boolean ebU = true;
    boolean ebV = true;
    boolean ebW = false;
    boolean ebX = false;
    boolean ebY = false;
    boolean ebZ = true;
    boolean eca = true;
    boolean ecb = true;
    int ecc;

    cho() {
    }

    static {
        ecd.ebU = true;
        ecd.ebV = false;
        ecd.ebW = false;
        ecd.ebX = false;
        ecd.ebY = true;
        ecd.ebZ = false;
        ecd.eca = false;
        ecd.ecc = 0;
        ece = new StringMaker();
        ece.ebU = true;
        ece.ebV = true;
        ece.ebW = false;
        ece.ebX = false;
        ece.ebY = false;
        ecd.ecc = 1;
        ecf = new StringMaker();
        ecf.ebU = false;
        ecf.ebV = true;
        ecf.ebW = false;
        ecf.ebX = true;
        ecf.ebY = false;
        ecf.ecb = false;
        ecf.ecc = 2;
    }

    String ps(String str) {
        int lastIndexOf = str.lastIndexOf(45);
        return lastIndexOf == -1 ? str : str.substring(lastIndexOf + 1);
    }

    String sR(int i) {
        if (!this.ebX) {
            return "";
        }
        String modifier = Modifier.toString(i);
        if (modifier.length() == 0) {
            return "";
        }
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(modifier);
        stringBuffer.append(" ");
        return stringBuffer.toString();
    }

    String pr(String str) {
        int lastIndexOf = str.lastIndexOf(46);
        return lastIndexOf == -1 ? str : str.substring(lastIndexOf + 1);
    }

    String a(Class cls, String str, boolean z) {
        if (cls == null) {
            return "ANONYMOUS";
        }
        if (!cls.isArray()) {
            if (z) {
                return pr(str).replace(kotlin.text.aa.dRQ, '.');
            }
            return str.replace(kotlin.text.aa.dRQ, '.');
        }
        Class<?> componentType = cls.getComponentType();
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(a(componentType, componentType.getName(), z));
        stringBuffer.append("[]");
        return stringBuffer.toString();
    }

    public String aV(Class cls) {
        return a(cls, cls.getName(), this.ebU);
    }

    public String n(Class cls, String str) {
        return a(cls, str, this.ebY);
    }

    public void d(StringBuffer stringBuffer, Class[] clsArr) {
        for (int i = 0; i < clsArr.length; i++) {
            if (i > 0) {
                stringBuffer.append(", ");
            }
            stringBuffer.append(aV(clsArr[i]));
        }
    }

    public void e(StringBuffer stringBuffer, Class[] clsArr) {
        if (clsArr == null) {
            return;
        }
        if (!this.ebV) {
            if (clsArr.length == 0) {
                stringBuffer.append("()");
                return;
            } else {
                stringBuffer.append("(..)");
                return;
            }
        }
        stringBuffer.append("(");
        d(stringBuffer, clsArr);
        stringBuffer.append(")");
    }

    public void f(StringBuffer stringBuffer, Class[] clsArr) {
        if (!this.ebW || clsArr == null || clsArr.length == 0) {
            return;
        }
        stringBuffer.append(" throws ");
        d(stringBuffer, clsArr);
    }
}
