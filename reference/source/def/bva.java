/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bva
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bva.smali
 * ========================================================================= */
package def;

/* loaded from: classes3.dex */
public class bva implements buv {
    static final int a = -2;
    int b = 0;
    bur c = null;
    float[] d = null;
    int e = -2;
    int f = -1;
    int g = 0;
    float h = 0.0f;

    public int a(int i) {
        if (this.f != i) {
            this.e = -2;
        }
        return this.e;
    }

    public bur a() {
        return this.c;
    }

    public void a(float f) {
        this.h = f;
    }

    public void a(int i, int i2) {
        this.e = i;
        this.f = i2;
    }

    public void a(int i, float[] fArr) {
        this.b = i;
        this.d = fArr;
    }

    public void a(bur burVar) {
        this.c = burVar;
    }

    public int b() {
        return this.b;
    }

    public void b(int i) {
        this.g = i;
    }

    public float[] c() {
        return this.d;
    }

    public int d() {
        return this.g;
    }

    public float e() {
        return this.h;
    }

    @Override // def.buv
    public void readV2(but butVar) {
        this.c = (bur) butVar.aLO();
        this.b = butVar.e();
        this.d = (float[]) butVar.aLO();
    }
}
