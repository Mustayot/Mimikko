/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvg
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvg.smali
 * ========================================================================= */
package def;

/* loaded from: classes3.dex */
public class bvg {
    public float a;
    public float b;
    public float c;
    public float d;

    public bvg() {
    }

    public bvg(float f, float f2, float f3, float f4) {
        this.a = f;
        this.b = f2;
        this.c = f3;
        this.d = f4;
    }

    public void a(bvg bvgVar) {
        this.a = bvgVar.a;
        this.b = bvgVar.b;
        this.c = bvgVar.c;
        this.d = bvgVar.d;
    }

    public float aMf() {
        return this.a + this.c;
    }

    public float aMg() {
        return this.b + this.d;
    }

    public boolean contains(float f, float f2) {
        return this.a <= f && this.b <= f2 && f <= this.a + this.c && f2 <= this.b + this.d;
    }

    public float getCenterX() {
        return this.a + (this.c * 0.5f);
    }

    public float getCenterY() {
        return this.b + (this.d * 0.5f);
    }

    public void m(float f, float f2, float f3, float f4) {
        this.a = f;
        this.b = f2;
        this.c = f3;
        this.d = f4;
    }
}
