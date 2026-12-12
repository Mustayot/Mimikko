package com.mimikko.live2d.framework;

import com.mimikko.mimikkoui.launcher_core_service.LauncherDefine;
import def.bvl;
import jp.live2d.ALive2DModel;

/* loaded from: classes.dex */
public class L2DEyeBlink {
    long bNc;
    long bNd;
    EYE_STATE bNe = EYE_STATE.STATE_FIRST;
    int bNi = LauncherDefine.TAG_LOAD_INIT_EVENT;
    int bNj = 100;
    int bNk = 50;
    int bNl = 150;
    boolean bNf = true;
    String bNg = l.bNH;
    String bNh = l.bNI;

    enum EYE_STATE {
        STATE_FIRST,
        STATE_INTERVAL,
        STATE_CLOSING,
        STATE_CLOSED,
        STATE_OPENING
    }

    public long Yd() {
        long aMp = bvl.aMp();
        double random = Math.random();
        double d = aMp;
        double d2 = (this.bNi * 2) - 1;
        Double.isNaN(d2);
        Double.isNaN(d);
        return (long) (d + (random * d2));
    }

    public void jr(int i) {
        this.bNi = i;
    }

    public void o(int i, int i2, int i3) {
        this.bNj = i;
        this.bNk = i2;
        this.bNl = i3;
    }

    public void a(ALive2DModel aLive2DModel) {
        long aMp = bvl.aMp();
        float f = 1.0f;
        switch (this.bNe) {
            case STATE_CLOSING:
                float f2 = (aMp - this.bNd) / this.bNj;
                if (f2 >= 1.0f) {
                    this.bNe = EYE_STATE.STATE_CLOSED;
                    this.bNd = aMp;
                    f2 = 1.0f;
                }
                f = 1.0f - f2;
                break;
            case STATE_CLOSED:
                if ((aMp - this.bNd) / this.bNk >= 1.0f) {
                    this.bNe = EYE_STATE.STATE_OPENING;
                    this.bNd = aMp;
                }
                f = 0.0f;
                break;
            case STATE_OPENING:
                float f3 = (aMp - this.bNd) / this.bNl;
                if (f3 < 1.0f) {
                    f = f3;
                    break;
                } else {
                    this.bNe = EYE_STATE.STATE_INTERVAL;
                    this.bNc = Yd();
                    break;
                }
            case STATE_INTERVAL:
                if (this.bNc < aMp) {
                    this.bNe = EYE_STATE.STATE_CLOSING;
                    this.bNd = aMp;
                    break;
                }
                break;
            default:
                this.bNe = EYE_STATE.STATE_INTERVAL;
                this.bNc = Yd();
                break;
        }
        if (!this.bNf) {
            f = -f;
        }
        aLive2DModel.d(this.bNg, f);
        aLive2DModel.d(this.bNh, f);
    }
}
