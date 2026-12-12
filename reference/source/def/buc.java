/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.buc
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/buc.smali
 * ========================================================================= */
package def;

/* loaded from: classes3.dex */
public abstract class buc implements buv {
    public static final int k = -2;
    public static final int l = 1;
    public static final int m = 2;
    protected buo n = null;
    protected buo o = null;
    protected boolean p = true;
    float[] q = null;

    public abstract buh a(jp.live2d.b bVar);

    public void a(buo buoVar) {
        this.o = buoVar;
    }

    protected void a(but butVar) {
        if (butVar.a() >= 10) {
            this.q = butVar.aLM();
        }
    }

    public abstract void a(jp.live2d.b bVar, buh buhVar);

    public abstract void a(jp.live2d.b bVar, buh buhVar, float[] fArr, float[] fArr2, int i, int i2, int i3);

    protected void a(jp.live2d.b bVar, bvb bvbVar, buh buhVar, boolean[] zArr) {
        buhVar.by(this.q == null ? 1.0f : bvn.a(bVar, bvbVar, zArr, this.q));
    }

    public abstract int b();

    public void b(buo buoVar) {
        this.n = buoVar;
    }

    public abstract void b(jp.live2d.b bVar, buh buhVar);

    public buo d() {
        return this.o;
    }

    public buo e() {
        return this.n;
    }

    public boolean f() {
        return (this.o == null || this.o == buo.aLC()) ? false : true;
    }

    @Override // def.buv
    public void readV2(but butVar) {
        this.n = (buo) butVar.aLO();
        this.o = (buo) butVar.aLO();
    }
}
