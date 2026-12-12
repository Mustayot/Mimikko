/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cfa
 * 原始类名 : DeclareParentsImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cfa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Type;

/* compiled from: DeclareParentsImpl.java */
/* loaded from: classes3.dex */
public class DeclareParentsImpl implements org.aspectj.lang.reflect.i {
    private org.aspectj.lang.reflect.c<?> dZW;
    private org.aspectj.lang.reflect.ac eac;
    private Type[] ead;
    private String eae;
    private String eaf;
    private boolean eag;
    private boolean eah;

    public cfa(String str, String str2, boolean z, org.aspectj.lang.reflect.c<?> cVar) {
        this.eah = false;
        this.eac = new TypePatternImpl(str);
        this.eag = z;
        this.dZW = cVar;
        this.eae = str2;
        try {
            this.ead = cfm.n(str2, cVar.aVv());
        } catch (ClassNotFoundException e) {
            this.eah = true;
            this.eaf = e.getMessage();
        }
    }

    @Override // org.aspectj.lang.reflect.i
    public org.aspectj.lang.reflect.c aVp() {
        return this.dZW;
    }

    @Override // org.aspectj.lang.reflect.i
    public org.aspectj.lang.reflect.ac aVZ() {
        return this.eac;
    }

    @Override // org.aspectj.lang.reflect.i
    public boolean aVl() {
        return this.eag;
    }

    @Override // org.aspectj.lang.reflect.i
    public boolean aWa() {
        return !this.eag;
    }

    @Override // org.aspectj.lang.reflect.i
    public Type[] aWb() throws ClassNotFoundException {
        if (this.eah) {
            throw new ClassNotFoundException(this.eaf);
        }
        return this.ead;
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("declare parents : ");
        stringBuffer.append(aVZ().aWi());
        stringBuffer.append(aVl() ? " extends " : " implements ");
        stringBuffer.append(this.eae);
        return stringBuffer.toString();
    }
}
