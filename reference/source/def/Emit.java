/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ceg
 * 原始类名 : Emit
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ceg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Emit.java */
/* loaded from: classes3.dex */
public class Emit extends org.ahocorasick.interval.a implements org.ahocorasick.interval.c {
    private final String dxl;

    public ceg(int i, int i2, String str) {
        super(i, i2);
        this.dxl = str;
    }

    public String aUL() {
        return this.dxl;
    }

    @Override // org.ahocorasick.interval.a
    public String toString() {
        return super.toString() + "=" + this.dxl;
    }
}
