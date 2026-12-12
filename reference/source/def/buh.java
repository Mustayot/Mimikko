/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.buh
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/buh.smali
 * ========================================================================= */
package def;

/* loaded from: classes3.dex */
public class buh {
    buc dMx;
    int f;
    protected boolean g = false;
    protected boolean h = true;
    protected float od = 1.0f;
    protected float bEG = 1.0f;
    protected float k = 1.0f;

    public buh(buc bucVar) {
        this.dMx = bucVar;
    }

    public void a(float f) {
        this.od = f;
    }

    public void a(int i) {
        this.f = i;
    }

    public void a(boolean z) {
        this.h = z;
    }

    public boolean a() {
        return this.h && !this.g;
    }

    public buc aLx() {
        return this.dMx;
    }

    public float aLy() {
        return this.bEG;
    }

    public float aLz() {
        return this.k;
    }

    public void b(boolean z) {
        this.g = z;
    }

    public void by(float f) {
        this.bEG = f;
    }

    public void bz(float f) {
        this.k = f;
    }

    public int c() {
        return this.f;
    }

    public boolean d() {
        return this.g;
    }

    public float e() {
        return this.od;
    }
}
