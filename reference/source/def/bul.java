/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bul
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bul.smali
 * ========================================================================= */
package def;

import java.util.ArrayList;
import java.util.HashMap;
import jp.live2d.Live2D;

/* loaded from: classes3.dex */
public class bul extends buk {
    public static final int b = 30;
    public static final int c = 0;
    public static final int d = 1;
    public static final int e = 2;
    int i;
    short[] k;
    ArrayList l;
    float[] m;
    int n;
    static final /* synthetic */ boolean q = !bul.class.desiredAssertionStatus();
    static int a = 0;
    static boolean[] p = new boolean[1];
    int f = -1;
    int g = 0;
    int h = 0;
    HashMap j = null;
    boolean o = true;

    public class a extends buj {
        int a;
        float[] c;
        float[] dMv;

        public a(buk bukVar) {
            super(bukVar);
            this.a = -2;
            this.dMv = null;
            this.c = null;
        }

        public float[] aLB() {
            return this.c != null ? this.c : this.dMv;
        }
    }

    public bul() {
        a++;
    }

    public int a() {
        return this.f;
    }

    @Override // def.buk
    public buj a(jp.live2d.b bVar) {
        a aVar = new a(this);
        int i = this.g * 2;
        boolean k = k();
        if (aVar.dMv != null) {
            aVar.dMv = null;
        }
        aVar.dMv = new float[i];
        if (aVar.c != null) {
            aVar.c = null;
        }
        aVar.c = k ? new float[i] : null;
        if (jp.live2d.a.f) {
            for (int i2 = this.g - 1; i2 >= 0; i2--) {
                int i3 = (i2 << 1) + 1;
                this.m[i3] = 1.0f - this.m[i3];
            }
        }
        return aVar;
    }

    public Object a(String str) {
        if (this.j == null) {
            return null;
        }
        return this.j.get(str);
    }

    public void a(int i) {
        this.f = i;
    }

    @Override // def.buk
    public void a(bun bunVar, jp.live2d.b bVar, buj bujVar) {
        if (!q && this != bujVar.aLA()) {
            throw new AssertionError();
        }
        if (bujVar.i[0]) {
            return;
        }
        a aVar = (a) bujVar;
        int i = this.f;
        int i2 = i < 0 ? 1 : i;
        float c2 = c(bVar, aVar) * bujVar.bEG * bujVar.oe;
        float[] fArr = aVar.c != null ? aVar.c : aVar.dMv;
        bunVar.gt(this.o);
        bunVar.a(i2, this.h * 3, this.k, fArr, this.m, c2, this.n);
    }

    @Override // def.buk
    public void a(jp.live2d.b bVar, buj bujVar) {
        a aVar = (a) bujVar;
        if (!q && this != aVar.aLA()) {
            throw new AssertionError();
        }
        if (this.y.a(bVar)) {
            super.a(bVar, aVar);
            if (aVar.i[0]) {
                return;
            }
            boolean[] zArr = p;
            zArr[0] = false;
            bvn.a(bVar, this.y, zArr, this.g, this.l, aVar.dMv, 0, 2);
        }
    }

    @Override // def.buk
    public void a(jp.live2d.b bVar, buj bujVar, float f) {
        a aVar = (a) bujVar;
        if (aVar.c != null) {
            float[] fArr = aVar.c;
        } else {
            float[] fArr2 = aVar.dMv;
        }
        throw new RuntimeException("Not Implemented ");
    }

    @Override // def.buk
    public void b(jp.live2d.b bVar, buj bujVar) {
        try {
            if (!q && this != bujVar.aLA()) {
                throw new AssertionError();
            }
            boolean z = bujVar.i[0];
            a aVar = (a) bujVar;
            if (z) {
                return;
            }
            super.b(bVar, aVar);
            if (k()) {
                buo j = j();
                if (aVar.a == -2) {
                    aVar.a = bVar.d(j);
                }
                if (aVar.a < 0) {
                    if (Live2D.dLw) {
                        bvi.error("Not supported base :: %s", j);
                        return;
                    }
                    return;
                }
                buc qX = bVar.qX(aVar.a);
                buh ra = bVar.ra(aVar.a);
                if (qX == null || ra.d()) {
                    aVar.k = false;
                } else {
                    qX.a(bVar, ra, aVar.dMv, aVar.c, this.g, 0, 2);
                    aVar.k = true;
                }
                aVar.oe = ra.aLz();
            }
        } catch (bum e2) {
            throw e2;
        } catch (Exception e3) {
            throw new bum(e3, "DrawError" + i().toString() + " DDTexture/catch@setupTransform");
        }
    }

    public float[] b() {
        return this.m;
    }

    public int c() {
        return this.i;
    }

    public int d() {
        return this.g;
    }

    @Override // def.buk
    public int e() {
        return 2;
    }

    public void f() {
        this.y = new bvb();
        this.y.a();
    }

    public void g() {
        System.out.printf("  texNo( %d ) , numPts( %d ) , numPolygons( %d ) \n", Integer.valueOf(this.f), Integer.valueOf(this.g), Integer.valueOf(this.h));
        System.out.printf("  index array = { ", new Object[0]);
        for (int i = 0; i < this.k.length; i++) {
            System.out.printf("%5d ,", Short.valueOf(this.k[i]));
        }
        System.out.printf("\n  pivot points", new Object[0]);
        for (int i2 = 0; i2 < this.l.size(); i2++) {
            System.out.printf("\n    points[%d] = ", Integer.valueOf(i2));
            for (float f : (float[]) this.l.get(i2)) {
                System.out.printf("%6.2f, ", Float.valueOf(f));
            }
        }
        System.out.printf("\n", new Object[0]);
    }

    public short[] h() {
        return this.k;
    }

    @Override // def.buk, def.buv
    public void readV2(but butVar) {
        super.readV2(butVar);
        this.f = butVar.e();
        this.g = butVar.e();
        this.h = butVar.e();
        int[] iArr = (int[]) butVar.aLO();
        this.k = new short[this.h * 3];
        for (int i = (this.h * 3) - 1; i >= 0; i--) {
            this.k[i] = (short) iArr[i];
        }
        this.l = (ArrayList) butVar.aLO();
        this.m = (float[]) butVar.aLO();
        if (butVar.a() < 8) {
            this.i = 0;
            return;
        }
        this.i = butVar.e();
        if (this.i != 0) {
            if ((this.i & 1) != 0) {
                int e2 = butVar.e();
                if (this.j == null) {
                    this.j = new HashMap();
                }
                this.j.put("BK_OPTION_COLOR", new Integer(e2));
            }
            if ((this.i & 30) != 0) {
                this.n = (this.i & 30) >> 1;
            } else {
                this.n = 0;
            }
            if ((this.i & 32) != 0) {
                this.o = false;
            }
        }
    }
}
