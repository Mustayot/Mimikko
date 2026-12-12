/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cfb
 * 原始类名 : DeclarePrecedenceImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cfb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.StringTokenizer;

/* compiled from: DeclarePrecedenceImpl.java */
/* loaded from: classes3.dex */
public class DeclarePrecedenceImpl implements org.aspectj.lang.reflect.j {
    private org.aspectj.lang.reflect.c<?> dZW;
    private org.aspectj.lang.reflect.ac[] eai;
    private String eaj;

    public cfb(String str, org.aspectj.lang.reflect.c cVar) {
        this.dZW = cVar;
        this.eaj = str;
        StringTokenizer stringTokenizer = new StringTokenizer(str.startsWith("(") ? str.substring(1, str.length() - 1) : str, ",");
        this.eai = new org.aspectj.lang.reflect.ac[stringTokenizer.countTokens()];
        for (int i = 0; i < this.eai.length; i++) {
            this.eai[i] = new TypePatternImpl(stringTokenizer.nextToken().trim());
        }
    }

    @Override // org.aspectj.lang.reflect.j
    public org.aspectj.lang.reflect.c aVp() {
        return this.dZW;
    }

    @Override // org.aspectj.lang.reflect.j
    public org.aspectj.lang.reflect.ac[] aWc() {
        return this.eai;
    }

    public String toString() {
        return "declare precedence : " + this.eaj;
    }
}
