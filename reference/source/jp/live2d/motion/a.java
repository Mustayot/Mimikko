package jp.live2d.motion;

import def.bvl;
import def.bvo;
import jp.live2d.ALive2DModel;
import jp.live2d.motion.d;

/* loaded from: classes2.dex */
public abstract class a {
    static final /* synthetic */ boolean d = !a.class.desiredAssertionStatus();
    int a = 1000;
    int b = 1000;
    float c = 1.0f;

    public a() {
        aLQ();
    }

    public static float p(float f, float f2, float f3) {
        float f4 = f / f2;
        float f5 = f3 / f2;
        float f6 = 1.0f - f5;
        float f7 = 1.0f - (f6 * f6);
        float f8 = f6 * 0.33333334f;
        float f9 = f8 * f7;
        float f10 = (f5 * 0.6666667f) + f8;
        float f11 = 1.0f - f7;
        float f12 = f9 + (f10 * f11);
        float f13 = f6 * 0.6666667f;
        float f14 = (((f5 + f13) * f7) + (((f5 * 0.33333334f) + f13) * f11)) * 3.0f;
        float f15 = 3.0f * f12;
        float f16 = ((1.0f - f14) + f15) - 0.0f;
        float f17 = (f14 - (f12 * 6.0f)) + 0.0f;
        float f18 = f15 - 0.0f;
        if (f4 <= 0.0f) {
            return 0.0f;
        }
        if (f4 >= 1.0f) {
            return 1.0f;
        }
        float f19 = f4 * f4;
        return (f16 * f4 * f19) + (f17 * f19) + (f18 * f4) + 0.0f;
    }

    public abstract void a(ALive2DModel aLive2DModel, long j, float f, d.a aVar);

    public void a(ALive2DModel aLive2DModel, d.a aVar) {
        if (!aVar.b || aVar.c) {
            return;
        }
        long aMp = bvl.aMp();
        if (aVar.d < 0) {
            aVar.d = aMp;
            aVar.e = aMp;
            int aLU = aLU();
            if (aVar.f < 0) {
                aVar.f = aLU <= 0 ? -1L : aVar.d + aLU;
            }
        }
        float au = this.c * (this.a == 0 ? 1.0f : bvo.au((aMp - aVar.e) / this.a)) * ((this.b == 0 || aVar.f < 0) ? 1.0f : bvo.au((aVar.f - aMp) / this.b));
        if (!d && (0.0f > au || au > 1.0f)) {
            throw new AssertionError();
        }
        a(aLive2DModel, aMp, au, aVar);
        if (aVar.f <= 0 || aVar.f >= aMp) {
            return;
        }
        aVar.c = true;
    }

    public void aLQ() {
    }

    public int aLR() {
        return this.b;
    }

    public int aLS() {
        return this.b;
    }

    public float aLT() {
        return this.c;
    }

    public int aLU() {
        return -1;
    }

    public int aLV() {
        return -1;
    }

    public void bB(float f) {
        this.c = f;
    }

    public void rh(int i) {
        this.a = i;
    }

    public void ri(int i) {
        this.b = i;
    }
}
