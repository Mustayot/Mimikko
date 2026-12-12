package jp.live2d.motion;

import com.mimikko.live2d.framework.l;
import com.mimikko.mimikkoui.launcher_core_service.LauncherDefine;
import def.bvl;
import jp.live2d.ALive2DModel;

/* loaded from: classes2.dex */
public class EyeBlinkMotion {
    private static /* synthetic */ int[] dMF;
    long a;
    long b;
    EYE_STATE c = EYE_STATE.STATE_FIRST;
    int g = LauncherDefine.TAG_LOAD_INIT_EVENT;
    int h = 100;
    int i = 50;
    int j = 150;
    boolean d = true;
    String e = l.bNH;
    String f = l.bNI;

    enum EYE_STATE {
        STATE_FIRST,
        STATE_INTERVAL,
        STATE_CLOSING,
        STATE_CLOSED,
        STATE_OPENING;

        /* renamed from: values, reason: to resolve conflict with enum method */
        public static EYE_STATE[] valuesCustom() {
            EYE_STATE[] valuesCustom = values();
            int length = valuesCustom.length;
            EYE_STATE[] eye_stateArr = new EYE_STATE[length];
            System.arraycopy(valuesCustom, 0, eye_stateArr, 0, length);
            return eye_stateArr;
        }
    }

    static /* synthetic */ int[] aLW() {
        int[] iArr = dMF;
        if (iArr != null) {
            return iArr;
        }
        int[] iArr2 = new int[EYE_STATE.valuesCustom().length];
        try {
            iArr2[EYE_STATE.STATE_CLOSED.ordinal()] = 4;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr2[EYE_STATE.STATE_CLOSING.ordinal()] = 3;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr2[EYE_STATE.STATE_FIRST.ordinal()] = 1;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr2[EYE_STATE.STATE_INTERVAL.ordinal()] = 2;
        } catch (NoSuchFieldError unused4) {
        }
        try {
            iArr2[EYE_STATE.STATE_OPENING.ordinal()] = 5;
        } catch (NoSuchFieldError unused5) {
        }
        dMF = iArr2;
        return iArr2;
    }

    public long Yd() {
        long aMp = bvl.aMp();
        double random = Math.random();
        double d = aMp;
        double d2 = (this.g * 2) - 1;
        Double.isNaN(d2);
        Double.isNaN(d);
        return (long) (d + (random * d2));
    }

    public void e(ALive2DModel aLive2DModel) {
        long aMp = bvl.aMp();
        float f = 1.0f;
        switch (aLW()[this.c.ordinal()]) {
            case 2:
                if (this.a < aMp) {
                    this.c = EYE_STATE.STATE_CLOSING;
                    this.b = aMp;
                    break;
                }
                break;
            case 3:
                float f2 = (aMp - this.b) / this.h;
                if (f2 >= 1.0f) {
                    this.c = EYE_STATE.STATE_CLOSED;
                    this.b = aMp;
                    f2 = 1.0f;
                }
                f = 1.0f - f2;
                break;
            case 4:
                if ((aMp - this.b) / this.i >= 1.0f) {
                    this.c = EYE_STATE.STATE_OPENING;
                    this.b = aMp;
                }
                f = 0.0f;
                break;
            case 5:
                float f3 = (aMp - this.b) / this.j;
                if (f3 < 1.0f) {
                    f = f3;
                    break;
                }
            default:
                this.c = EYE_STATE.STATE_INTERVAL;
                this.a = Yd();
                break;
        }
        if (!this.d) {
            f = -f;
        }
        aLive2DModel.d(this.e, f);
        aLive2DModel.d(this.f, f);
    }

    public void jr(int i) {
        this.g = i;
    }

    public void o(int i, int i2, int i3) {
        this.h = i;
        this.i = i2;
        this.j = i3;
    }
}
