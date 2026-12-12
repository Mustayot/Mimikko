/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.buk
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/buk.smali
 * ========================================================================= */
package def;

import jp.live2d.Live2D;

/* loaded from: classes3.dex */
public abstract class buk implements buv {
    public static final int r = -2;
    public static final int s = 500;
    public static final int t = 2;
    public static final int u = 3;
    public static final int v = 4;
    static int w = 500;
    static int x = 500;
    bup A;
    buo B;
    int[] D;
    float[] E;
    protected int z;
    protected bvb y = null;
    bup C = null;

    public static int l() {
        return w;
    }

    public static int m() {
        return x;
    }

    private void u(int[] iArr) {
        for (int length = iArr.length - 1; length >= 0; length--) {
            int i = iArr[length];
            if (i < w) {
                w = i;
            } else if (i > x) {
                x = i;
            }
        }
    }

    public abstract buj a(jp.live2d.b bVar);

    public abstract void a(bun bunVar, jp.live2d.b bVar, buj bujVar);

    public void a(buo buoVar) {
        this.B = buoVar;
    }

    public void a(bup bupVar) {
        this.A = bupVar;
    }

    public void a(jp.live2d.b bVar, buj bujVar) {
        bujVar.i[0] = false;
        bujVar.g = bvn.a(bVar, this.y, bujVar.i, this.D);
        if (Live2D.dLF || !bujVar.i[0]) {
            bujVar.h = bvn.a(bVar, this.y, bujVar.i, this.E);
        }
    }

    public abstract void a(jp.live2d.b bVar, buj bujVar, float f);

    public void b(bup bupVar) {
        this.C = bupVar;
    }

    public void b(jp.live2d.b bVar, buj bujVar) {
    }

    public float c(jp.live2d.b bVar, buj bujVar) {
        return bujVar.h;
    }

    public int d(jp.live2d.b bVar, buj bujVar) {
        return bujVar.g;
    }

    public abstract int e();

    public bup i() {
        return this.A;
    }

    public buo j() {
        return this.B;
    }

    public boolean k() {
        return (this.B == null || this.B == buo.aLC()) ? false : true;
    }

    public bup n() {
        return this.C;
    }

    @Override // def.buv
    public void readV2(but butVar) {
        this.A = (bup) butVar.aLO();
        this.B = (buo) butVar.aLO();
        this.y = (bvb) butVar.aLO();
        this.z = butVar.e();
        this.D = butVar.aLL();
        this.E = butVar.aLM();
        if (butVar.a() >= 11) {
            this.C = (bup) butVar.aLO();
        }
        u(this.D);
    }
}
