package jp.live2d.physics;

import def.bvk;
import java.util.ArrayList;
import jp.live2d.ALive2DModel;

/* loaded from: classes2.dex */
public class PhysicsHair {
    c dMN = new c();
    c dMO = new c();
    float c = 0.0f;
    float d = 0.0f;
    float e = 0.0f;
    float dLQ = 0.0f;
    float g = 0.0f;
    float h = 0.0f;
    long i = 0;
    long j = 0;
    ArrayList dMP = new ArrayList();
    ArrayList l = new ArrayList();

    public enum Src {
        SRC_TO_X,
        SRC_TO_Y,
        SRC_TO_G_ANGLE;

        /* renamed from: values, reason: to resolve conflict with enum method */
        public static Src[] valuesCustom() {
            Src[] valuesCustom = values();
            int length = valuesCustom.length;
            Src[] srcArr = new Src[length];
            System.arraycopy(valuesCustom, 0, srcArr, 0, length);
            return srcArr;
        }
    }

    public enum Target {
        TARGET_FROM_ANGLE,
        TARGET_FROM_ANGLE_V;

        /* renamed from: values, reason: to resolve conflict with enum method */
        public static Target[] valuesCustom() {
            Target[] valuesCustom = values();
            int length = valuesCustom.length;
            Target[] targetArr = new Target[length];
            System.arraycopy(valuesCustom, 0, targetArr, 0, length);
            return targetArr;
        }
    }

    static class a {
        String a;
        float b;
        float c;

        a(String str, float f, float f2) {
            this.a = str;
            this.b = f;
            this.c = f2;
        }

        void a(ALive2DModel aLive2DModel, PhysicsHair physicsHair) {
        }
    }

    static class b {
        String a;
        float b;
        float c;

        b(String str, float f, float f2) {
            this.a = str;
            this.b = f;
            this.c = f2;
        }

        void a(ALive2DModel aLive2DModel, PhysicsHair physicsHair) {
        }
    }

    static class c {
        float a = 1.0f;
        float b = 0.0f;
        float c = 0.0f;
        float d = 0.0f;
        float e = 0.0f;
        float dLQ = 0.0f;
        float g = 0.0f;
        float h = 0.0f;
        float od = 0.0f;
        float bEG = 0.0f;
        float k = 0.0f;
        float oe = 0.0f;
        float of = 0.0f;

        c() {
        }

        void a() {
            this.bEG = this.b;
            this.k = this.c;
            this.oe = this.d;
            this.of = this.e;
        }
    }

    static class d extends a {
        private static /* synthetic */ int[] dMT;
        Src dMS;

        d(Src src, String str, float f, float f2) {
            super(str, f, f2);
            this.dMS = src;
        }

        static /* synthetic */ int[] aLW() {
            int[] iArr = dMT;
            if (iArr != null) {
                return iArr;
            }
            int[] iArr2 = new int[Src.valuesCustom().length];
            try {
                iArr2[Src.SRC_TO_G_ANGLE.ordinal()] = 3;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr2[Src.SRC_TO_X.ordinal()] = 1;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr2[Src.SRC_TO_Y.ordinal()] = 2;
            } catch (NoSuchFieldError unused3) {
            }
            dMT = iArr2;
            return iArr2;
        }

        @Override // jp.live2d.physics.PhysicsHair.a
        void a(ALive2DModel aLive2DModel, PhysicsHair physicsHair) {
            float mG = this.b * aLive2DModel.mG(this.a);
            c aMc = physicsHair.aMc();
            switch (aLW()[this.dMS.ordinal()]) {
                case 2:
                    aMc.c += (mG - aMc.c) * this.c;
                    break;
                case 3:
                    float aMe = physicsHair.aMe();
                    physicsHair.a(aMe + ((mG - aMe) * this.c));
                    break;
                default:
                    aMc.b += (mG - aMc.b) * this.c;
                    break;
            }
        }
    }

    static class e extends b {
        private static /* synthetic */ int[] dMT;
        Target dMU;

        e(Target target, String str, float f, float f2) {
            super(str, f, f2);
            this.dMU = target;
        }

        static /* synthetic */ int[] aLW() {
            int[] iArr = dMT;
            if (iArr != null) {
                return iArr;
            }
            int[] iArr2 = new int[Target.valuesCustom().length];
            try {
                iArr2[Target.TARGET_FROM_ANGLE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr2[Target.TARGET_FROM_ANGLE_V.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            dMT = iArr2;
            return iArr2;
        }

        @Override // jp.live2d.physics.PhysicsHair.b
        void a(ALive2DModel aLive2DModel, PhysicsHair physicsHair) {
            String str;
            float f;
            float e;
            if (aLW()[this.dMU.ordinal()] != 2) {
                str = this.a;
                f = this.b;
                e = physicsHair.Wi();
            } else {
                str = this.a;
                f = this.b;
                e = physicsHair.e();
            }
            aLive2DModel.c(str, f * e, this.c);
        }
    }

    public PhysicsHair() {
        q(0.3f, 0.5f, 0.1f);
    }

    public PhysicsHair(float f, float f2, float f3) {
        q(f, f2, f3);
    }

    float Wi() {
        return this.dLQ;
    }

    void a(float f) {
        this.d = f;
    }

    void a(ALive2DModel aLive2DModel, float f) {
        float f2 = 1.0f / f;
        this.dMN.d = (this.dMN.b - this.dMN.bEG) * f2;
        this.dMN.e = (this.dMN.c - this.dMN.k) * f2;
        this.dMN.dLQ = (this.dMN.d - this.dMN.oe) * f2;
        this.dMN.g = (this.dMN.e - this.dMN.of) * f2;
        this.dMN.h = this.dMN.dLQ * this.dMN.a;
        this.dMN.od = this.dMN.g * this.dMN.a;
        this.dMN.a();
        double d2 = -((float) Math.atan2(this.dMN.c - this.dMO.c, this.dMN.b - this.dMO.b));
        float cos = (float) Math.cos(d2);
        float sin = (float) Math.sin(d2);
        double d3 = this.dMO.a * 9.8f;
        double cos2 = Math.cos(r0 - (this.d * bvk.b));
        Double.isNaN(d3);
        float f3 = (float) (d3 * cos2);
        float f4 = f3 * sin;
        float f5 = f3 * cos;
        float f6 = (-this.dMN.h) * sin * sin;
        float f7 = (-this.dMN.od) * sin * cos;
        float f8 = (-this.dMO.d) * this.e;
        float f9 = (-this.dMO.e) * this.e;
        this.dMO.h = f4 + f6 + f8;
        this.dMO.od = f5 + f7 + f9;
        this.dMO.dLQ = this.dMO.h / this.dMO.a;
        this.dMO.g = this.dMO.od / this.dMO.a;
        this.dMO.d += this.dMO.dLQ * f;
        this.dMO.e += this.dMO.g * f;
        this.dMO.b += this.dMO.d * f;
        this.dMO.c += this.dMO.e * f;
        float sqrt = (float) Math.sqrt(((this.dMN.b - this.dMO.b) * (this.dMN.b - this.dMO.b)) + ((this.dMN.c - this.dMO.c) * (this.dMN.c - this.dMO.c)));
        this.dMO.b = this.dMN.b + ((this.c * (this.dMO.b - this.dMN.b)) / sqrt);
        this.dMO.c = this.dMN.c + ((this.c * (this.dMO.c - this.dMN.c)) / sqrt);
        this.dMO.d = (this.dMO.b - this.dMO.bEG) * f2;
        this.dMO.e = (this.dMO.c - this.dMO.k) * f2;
        this.dMO.a();
    }

    public void a(ALive2DModel aLive2DModel, long j) {
        if (this.i == 0) {
            this.j = j;
            this.i = j;
            this.c = (float) Math.sqrt(((this.dMN.b - this.dMO.b) * (this.dMN.b - this.dMO.b)) + ((this.dMN.c - this.dMO.c) * (this.dMN.c - this.dMO.c)));
            return;
        }
        float f = (j - this.j) / 1000.0f;
        if (f != 0.0f) {
            for (int size = this.dMP.size() - 1; size >= 0; size--) {
                ((a) this.dMP.get(size)).a(aLive2DModel, this);
            }
            a(aLive2DModel, f);
            this.dLQ = aLy();
            this.h = (this.dLQ - this.g) / f;
            this.g = this.dLQ;
        }
        for (int size2 = this.l.size() - 1; size2 >= 0; size2--) {
            ((b) this.l.get(size2)).a(aLive2DModel, this);
        }
        this.j = j;
    }

    public void a(Src src, String str, float f, float f2) {
        this.dMP.add(new d(src, str, f, f2));
    }

    public void a(Target target, String str, float f, float f2) {
        this.l.add(new e(target, str, f, f2));
    }

    float aLy() {
        return (float) ((Math.atan2(this.dMN.b - this.dMO.b, -(this.dMN.c - this.dMO.c)) * (-180.0d)) / 3.141592653589793d);
    }

    c aMc() {
        return this.dMN;
    }

    c aMd() {
        return this.dMO;
    }

    float aMe() {
        return this.d;
    }

    float e() {
        return this.h;
    }

    public void q(float f, float f2, float f3) {
        this.c = f;
        this.e = f2;
        this.dMN.a = f3;
        this.dMO.a = f3;
        this.dMO.c = f;
        setup();
    }

    public void setup() {
        this.g = aLy();
        this.dMO.a();
    }
}
