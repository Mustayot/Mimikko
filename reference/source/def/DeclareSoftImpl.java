/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cfc
 * 原始类名 : DeclareSoftImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cfc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: DeclareSoftImpl.java */
/* loaded from: classes3.dex */
public class DeclareSoftImpl implements org.aspectj.lang.reflect.k {
    private org.aspectj.lang.reflect.c<?> dZW;
    private org.aspectj.lang.reflect.z eak;
    private org.aspectj.lang.reflect.c<?> eal;
    private String eam;

    public cfc(org.aspectj.lang.reflect.c<?> cVar, String str, String str2) {
        this.dZW = cVar;
        this.eak = new PointcutExpressionImpl(str);
        try {
            this.eal = org.aspectj.lang.reflect.d.aQ(Class.forName(str2, false, cVar.aVv().getClassLoader()));
        } catch (ClassNotFoundException unused) {
            this.eam = str2;
        }
    }

    @Override // org.aspectj.lang.reflect.k
    public org.aspectj.lang.reflect.c aVp() {
        return this.dZW;
    }

    @Override // org.aspectj.lang.reflect.k
    public org.aspectj.lang.reflect.c aWd() throws ClassNotFoundException {
        if (this.eam != null) {
            throw new ClassNotFoundException(this.eam);
        }
        return this.eal;
    }

    @Override // org.aspectj.lang.reflect.k
    public org.aspectj.lang.reflect.z aVt() {
        return this.eak;
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("declare soft : ");
        if (this.eam != null) {
            stringBuffer.append(this.eal.getName());
        } else {
            stringBuffer.append(this.eam);
        }
        stringBuffer.append(" : ");
        stringBuffer.append(aVt().aWi());
        return stringBuffer.toString();
    }
}
