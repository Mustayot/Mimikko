package jp.live2d;

import def.buj;
import def.buk;
import def.bul;
import def.bum;
import def.bun;
import def.bup;
import def.bur;
import def.bus;
import def.but;
import def.buw;
import def.bvi;
import java.io.BufferedInputStream;
import java.io.FileInputStream;
import java.io.InputStream;

/* loaded from: classes2.dex */
public abstract class ALive2DModel {
    public static final int a = 1;
    public static final int b = 2;
    protected static int c;
    protected b dLo;
    protected buw dLn = null;
    protected int f = 0;
    ModelDrawMethodVersion dLp = ModelDrawMethodVersion.NOT_SPECIFIED;

    public enum ModelDrawMethodVersion {
        NOT_SPECIFIED,
        DRAW_2_0,
        DRAW_2_1;

        /* renamed from: values, reason: to resolve conflict with enum method */
        public static ModelDrawMethodVersion[] valuesCustom() {
            ModelDrawMethodVersion[] valuesCustom = values();
            int length = valuesCustom.length;
            ModelDrawMethodVersion[] modelDrawMethodVersionArr = new ModelDrawMethodVersion[length];
            System.arraycopy(valuesCustom, 0, modelDrawMethodVersionArr, 0, length);
            return modelDrawMethodVersionArr;
        }
    }

    public ALive2DModel() {
        this.dLo = null;
        c++;
        this.dLo = new b(this);
    }

    public static void a(ALive2DModel aLive2DModel, InputStream inputStream) {
        try {
            but butVar = new but(inputStream);
            byte aLJ = butVar.aLJ();
            byte aLJ2 = butVar.aLJ();
            byte aLJ3 = butVar.aLJ();
            if (aLJ != 109 || aLJ2 != 111 || aLJ3 != 99) {
                throw new bum("Model load error , Unknown fomart.");
            }
            byte aLJ4 = butVar.aLJ();
            butVar.a(aLJ4);
            if (aLJ4 > 11) {
                aLive2DModel.f |= 2;
                throw new bum(String.format("Model load error , Illegal data version error ( available : %d < loaded . %d )@ALive2DModel#loadModel()\n", 11, Integer.valueOf(aLJ4)));
            }
            buw buwVar = (buw) butVar.aLO();
            if (aLJ4 >= 8 && butVar.e() != -2004318072) {
                aLive2DModel.f |= 1;
                throw new bum("Model load error , EOF not found.");
            }
            aLive2DModel.a(buwVar);
            aLive2DModel.aLj().init();
        } catch (Exception e) {
            throw new bum(e, "Model load error , Unknown error ");
        }
    }

    public static void a(ALive2DModel aLive2DModel, String str) {
        BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(str), 8192);
        a(aLive2DModel, bufferedInputStream);
        bufferedInputStream.close();
    }

    public int a(bus busVar) {
        return this.dLo.a(busVar);
    }

    public void a(int i, float f, float f2) {
        this.dLo.o(i, (this.dLo.qQ(i) * (1.0f - f2)) + (f * f2));
    }

    public void a(buw buwVar) {
        this.dLn = buwVar;
    }

    public void a(ModelDrawMethodVersion modelDrawMethodVersion) {
        this.dLp = modelDrawMethodVersion;
    }

    public void a(String[] strArr, String[] strArr2, float f, float f2) {
        float f3 = 0.0f;
        if (f == 0.0f) {
            for (int i = 0; i < strArr.length; i++) {
                g(strArr2[i], mG(strArr[i]) != 0.0f ? 1 : 0);
            }
            return;
        }
        if (strArr.length == 1) {
            boolean z = mG(strArr[0]) != 0.0f;
            String str = strArr2[0];
            float mJ = mJ(str);
            float f4 = f / f2;
            if (z) {
                f3 = mJ + f4;
                if (f3 > 1.0f) {
                    f3 = 1.0f;
                }
            } else {
                float f5 = mJ - f4;
                if (f5 >= 0.0f) {
                    f3 = f5;
                }
            }
            g(str, f3);
            return;
        }
        int i2 = -1;
        float f6 = 0.0f;
        for (int i3 = 0; i3 < strArr.length; i3++) {
            if (mG(strArr[i3]) != 0.0f) {
                if (i2 >= 0) {
                    break;
                }
                float mJ2 = mJ(strArr2[i3]) + (f / f2);
                if (mJ2 > 1.0f) {
                    i2 = i3;
                    f6 = 1.0f;
                } else {
                    f6 = mJ2;
                    i2 = i3;
                }
            }
        }
        if (i2 < 0) {
            System.out.printf("No Parts Visible/ use default[%s]", strArr[0]);
            aLe();
            d(strArr[0], 1.0f);
            aLf();
            i2 = 0;
            f6 = 1.0f;
        }
        for (int i4 = 0; i4 < strArr.length; i4++) {
            String str2 = strArr2[i4];
            if (i2 == i4) {
                g(str2, f6);
            } else {
                float mJ3 = mJ(str2);
                float f7 = f6 < 0.5f ? (((-0.5f) * f6) / 0.5f) + 1.0f : ((1.0f - f6) * 0.5f) / 0.5f;
                float f8 = 1.0f - f6;
                float f9 = (1.0f - f7) * f8 > 0.15f ? 1.0f - (0.15f / f8) : f7;
                if (mJ3 > f9) {
                    mJ3 = f9;
                }
                g(str2, mJ3);
            }
        }
    }

    public buw aLd() {
        if (this.dLn == null) {
            this.dLn = new buw();
            this.dLn.initDirect();
        }
        return this.dLn;
    }

    public void aLe() {
        this.dLo.aLe();
    }

    public void aLf() {
        this.dLo.aLf();
    }

    public int aLg() {
        bvi.error("please override generateModelTextureNo()", new Object[0]);
        return -1;
    }

    public abstract void aLh();

    public abstract void aLi();

    public b aLj() {
        return this.dLo;
    }

    public int aLk() {
        return this.f;
    }

    public abstract bun aLl();

    public boolean aLm() {
        return aLl().aLm();
    }

    public ModelDrawMethodVersion aLn() {
        return this.dLp;
    }

    public void b(int i, float f, float f2) {
        this.dLo.o(i, this.dLo.qQ(i) + (f * f2));
    }

    public void c(int i, float f, float f2) {
        this.dLo.o(i, this.dLo.qQ(i) * (((f - 1.0f) * f2) + 1.0f));
    }

    public void c(String str, float f, float f2) {
        a(this.dLo.b(bur.mO(str)), f, f2);
    }

    public void d(String str, float f) {
        this.dLo.o(this.dLo.b(bur.mO(str)), f);
    }

    public void d(String str, float f, float f2) {
        b(this.dLo.b(bur.mO(str)), f, f2);
    }

    public void e(String str, float f) {
        d(str, f, 1.0f);
    }

    public void e(String str, float f, float f2) {
        c(this.dLo.b(bur.mO(str)), f, f2);
    }

    public void f(String str, float f) {
        e(str, f, 1.0f);
    }

    public void g(String str, float f) {
        int a2 = this.dLo.a(bus.mP(str));
        if (a2 < 0) {
            return;
        }
        r(a2, f);
    }

    public float getCanvasHeight() {
        if (this.dLn == null) {
            return 0.0f;
        }
        return this.dLn.getCanvasHeight();
    }

    public float getCanvasWidth() {
        if (this.dLn == null) {
            return 0.0f;
        }
        return this.dLn.getCanvasWidth();
    }

    public void gs(boolean z) {
        aLl().gs(z);
    }

    public void init() {
        this.dLo.init();
    }

    public float mG(String str) {
        return this.dLo.qQ(this.dLo.b(bur.mO(str)));
    }

    public int mH(String str) {
        return this.dLo.b(bur.mO(str));
    }

    public int mI(String str) {
        return this.dLo.a(bus.mP(str));
    }

    public float mJ(String str) {
        int a2 = this.dLo.a(bus.mP(str));
        if (a2 < 0) {
            return 0.0f;
        }
        return qR(a2);
    }

    public int mK(String str) {
        return this.dLo.c(bup.mN(str));
    }

    public void o(int i, float f) {
        this.dLo.o(i, f);
    }

    public void p(int i, float f) {
        b(i, f, 1.0f);
    }

    public void q(int i, float f) {
        c(i, f, 1.0f);
    }

    public void qP(int i) {
        bvi.error("please override ALive2DModel#releaseModelTextureNo() \n", new Object[0]);
    }

    public float qQ(int i) {
        return this.dLo.qQ(i);
    }

    public float qR(int i) {
        return this.dLo.qR(i);
    }

    public buk qS(int i) {
        return this.dLo.qS(i);
    }

    public float[] qT(int i) {
        buj rb = this.dLo.rb(i);
        if (rb instanceof bul.a) {
            return ((bul.a) rb).aLB();
        }
        return null;
    }

    public short[] qU(int i) {
        buk qS = this.dLo.qS(i);
        if (qS instanceof bul) {
            return ((bul) qS).h();
        }
        return null;
    }

    public void r(int i, float f) {
        this.dLo.r(i, f);
    }

    public void update() {
        this.dLo.update();
    }
}
