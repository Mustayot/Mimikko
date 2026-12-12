package com.mimikko.live2d.framework;

import def.bgl;
import java.util.HashMap;
import java.util.Map;
import jp.live2d.ALive2DModel;
import jp.live2d.Live2D;

/* compiled from: L2DBaseModel.java */
/* loaded from: classes.dex */
public class c {
    protected L2DEyeBlink bMJ;
    protected j bMK;
    protected e bML;
    protected k bMM;
    protected float bMR;
    protected long bMX;
    protected ALive2DModel bME = null;
    protected g bMF = null;
    protected boolean bMN = false;
    protected boolean initialized = false;
    protected boolean bMO = false;
    protected float bMP = 0.0f;
    protected boolean bMQ = false;
    protected float bMS = 0.0f;
    protected float bMT = 0.0f;
    protected float bMU = 0.0f;
    protected float bMV = 0.0f;
    protected float bMW = 0.0f;
    protected h bMH = new h();
    protected h bMI = new h();
    protected Map<String, jp.live2d.motion.a> motions = new HashMap();
    protected Map<String, jp.live2d.motion.a> bMG = new HashMap();

    public g XY() {
        return this.bMF;
    }

    public boolean isInitialized() {
        return this.initialized;
    }

    public void cF(boolean z) {
        this.initialized = z;
    }

    public boolean XZ() {
        return this.bMO;
    }

    public void cG(boolean z) {
        this.bMO = z;
    }

    public ALive2DModel Ya() {
        return this.bME;
    }

    public void cH(boolean z) {
        this.bMQ = z;
    }

    public void aC(float f) {
        this.bMR = f;
    }

    public void i(float f, float f2, float f3) {
        this.bMS = f;
        this.bMT = f2;
        this.bMU = f3;
    }

    public void s(float f, float f2) {
        this.bMV = f;
        this.bMW = f2;
    }

    public jp.live2d.motion.d Yb() {
        return this.bMH;
    }

    public jp.live2d.motion.d Yc() {
        return this.bMI;
    }

    public void eM(String str) {
        if (this.bME != null) {
            this.bME.aLh();
        }
        b Ys = o.Ys();
        if (this.bMN) {
            Ys.log("Load model : " + str);
        }
        this.bME = Ys.eL(str);
        this.bME.aLf();
        if (Live2D.getError() != Live2D.dLG) {
            Ys.log("Error : Failed to loadModelData().");
            return;
        }
        this.bMF = new g(this.bME.getCanvasWidth(), this.bME.getCanvasHeight());
        this.bMF.aQ(2.0f);
        this.bMF.w(0.0f, 0.0f);
    }

    public void s(int i, String str) {
        b Ys = o.Ys();
        if (this.bMN) {
            Ys.log("Load Texture : " + str);
        }
        Ys.a(this.bME, i, str);
    }

    public jp.live2d.motion.a R(String str, String str2) {
        b Ys = o.Ys();
        if (this.bMN) {
            Ys.log("Load Motion : " + str2);
        }
        byte[] eJ = Ys.eJ(str2);
        jp.live2d.motion.b ah = eJ != null ? jp.live2d.motion.b.ah(eJ) : null;
        if (str != null) {
            this.motions.put(str, ah);
        }
        return ah;
    }

    public void S(String str, String str2) {
        b Ys = o.Ys();
        if (this.bMN) {
            Ys.log("Load Expression : " + str2);
        }
        try {
            this.bMG.put(str, d.X(Ys.eJ(str2)));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void eN(String str) {
        b Ys = o.Ys();
        if (this.bMN) {
            Ys.log("Load Pose : " + str);
        }
        try {
            this.bMM = k.aa(Ys.eJ(str));
        } catch (Exception e) {
            bgl.e("L2DBaseModel", "loadPose: ", e);
        }
    }

    public void eO(String str) {
        b Ys = o.Ys();
        if (this.bMN) {
            Ys.log("Load Physics : " + str);
        }
        try {
            this.bMK = j.Z(Ys.eJ(str));
        } catch (Exception e) {
            bgl.e("L2DBaseModel", "loadPhysics: ", e);
        }
    }

    public void eP(String str) {
        b Ys = o.Ys();
        if (this.bMN) {
            Ys.log("Load HitAreas : " + str);
        }
        try {
            this.bML = e.Y(Ys.eJ(str));
        } catch (Exception e) {
            bgl.e("L2DBaseModel", "loadHitAreas: ", e);
        }
    }

    public boolean a(String str, float f, float f2) {
        int mK = this.bME.mK(str);
        if (mK < 0) {
            return false;
        }
        float[] qT = this.bME.qT(mK);
        float canvasWidth = this.bME.getCanvasWidth();
        float canvasHeight = this.bME.getCanvasHeight();
        float f3 = 0.0f;
        float f4 = 0.0f;
        float f5 = canvasWidth;
        for (int i = 0; i < qT.length; i += 2) {
            float f6 = qT[i];
            float f7 = qT[i + 1];
            if (f6 < f5) {
                f5 = f6;
            }
            if (f6 > f3) {
                f3 = f6;
            }
            if (f7 < canvasHeight) {
                canvasHeight = f7;
            }
            if (f7 > f4) {
                f4 = f7;
            }
        }
        float aF = this.bMF != null ? this.bMF.aF(f) : 0.0f;
        float aG = this.bMF != null ? this.bMF.aG(f2) : 0.0f;
        return f5 <= aF && aF <= f3 && canvasHeight <= aG && aG <= f4;
    }
}
