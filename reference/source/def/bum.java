/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bum
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bum.smali
 * ========================================================================= */
package def;

/* loaded from: classes3.dex */
public class bum extends Exception {
    static final long serialVersionUID = -1;
    String a;

    public bum() {
    }

    public bum(Exception exc) {
        super(exc);
    }

    public bum(Exception exc, String str) {
        super(exc);
        this.a = str;
    }

    public bum(String str) {
        this.a = str;
    }

    @Override // java.lang.Throwable
    public String toString() {
        return String.valueOf(super.toString()) + " / " + this.a;
    }
}
