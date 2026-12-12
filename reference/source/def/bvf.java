/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvf
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvf.smali
 * ========================================================================= */
package def;

/* loaded from: classes3.dex */
public class bvf {
    public int a;
    public int b;
    public int c;
    public int d;

    public bvf() {
    }

    public bvf(int i, int i2, int i3, int i4) {
        this.a = i;
        this.b = i2;
        this.c = i3;
        this.d = i4;
    }

    public bvf(bvf bvfVar) {
        this.a = bvfVar.a;
        this.b = bvfVar.b;
        this.c = bvfVar.c;
        this.d = bvfVar.d;
    }

    public void a(bvf bvfVar) {
        this.a = bvfVar.a;
        this.b = bvfVar.b;
        this.c = bvfVar.c;
        this.d = bvfVar.d;
    }

    public int getBottom() {
        return this.b + this.d;
    }

    public float getCenterX() {
        return (this.a + this.a + this.c) * 0.5f;
    }

    public float getCenterY() {
        return (this.b + this.b + this.d) * 0.5f;
    }

    public int getRight() {
        return this.a + this.c;
    }

    public void setRect(int i, int i2, int i3, int i4) {
        this.a = i;
        this.b = i2;
        this.c = i3;
        this.d = i4;
    }
}
