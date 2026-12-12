/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aud
 * 原始类名 : Live2dModel
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aud.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.Log;
import com.mimikko.live2d.framework.L2DEyeBlink;
import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import java.io.IOException;
import java.io.InputStream;
import java.nio.FloatBuffer;
import java.util.HashMap;
import javax.microedition.khronos.opengles.GL10;

/* compiled from: Live2dModel.java */
/* loaded from: classes3.dex */
public class Live2dModel extends com.mimikko.live2d.framework.c {
    private static FloatBuffer bPq;
    private static FloatBuffer bPr;
    public String TAG = "ServantModel ";
    private auj bPs = null;
    private String bPt;

    public aud() {
        if (aub.bOU) {
            this.bMN = true;
            this.bMH.gu(false);
            this.bMI.gu(false);
        }
    }

    public void release() {
        if (this.bME == null) {
            return;
        }
        try {
            this.bME.aLh();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void a(GL10 gl10, String str) throws Exception {
        this.bMO = true;
        this.initialized = false;
        Log.i(this.TAG, "modelSettingPath:" + str);
        this.bPt = str.substring(0, str.lastIndexOf(atp.bKk) + 1);
        ((aue) com.mimikko.live2d.framework.o.Ys()).d(gl10);
        if (aub.bOU) {
            Log.d(this.TAG, "json : " + str);
        }
        try {
            InputStream D = auc.Yt().D(auh.open(str));
            this.bPs = new ModelSettingJson(D);
            D.close();
            if (this.bPs.YC() != null) {
                this.TAG += this.bPs.YC();
            }
            if (aub.bOU) {
                Log.d(this.TAG, "Load model. " + this.bPt + this.bPs.YD());
            }
            String e = auh.e(this.bPt, this.bPs.YD());
            if (!auh.eT(e)) {
                e = auc.Yt().eQ("model");
            }
            eM(e);
            String[] YF = this.bPs.YF();
            String[] strArr = new String[YF.length];
            for (int i = 0; i < YF.length; i++) {
                strArr[i] = this.bPt + YF[i];
            }
            for (int i2 = 0; i2 < strArr.length; i2++) {
                s(i2, strArr[i2]);
            }
            String e2 = auh.e(this.bPt, this.bPs.YH());
            if (!auh.eT(e2)) {
                e2 = auc.Yt().eQ(auk.bPV);
            }
            if (auh.eT(e2)) {
                eO(e2);
            }
            String e3 = auh.e(this.bPt, this.bPs.YG());
            if (!auh.eT(e3)) {
                e3 = auc.Yt().eQ(auk.bPU);
            }
            if (auh.eT(e3)) {
                eP(e3);
            }
            String e4 = auh.e(this.bPt, this.bPs.YI());
            if (!auh.eT(e4)) {
                e4 = auc.Yt().eQ(auk.bPW);
            }
            if (auh.eT(e4)) {
                eN(e4);
            }
            HashMap hashMap = new HashMap();
            if (this.bPs.t(hashMap)) {
                if (hashMap.get(SocializeProtocolConstants.WIDTH) != null) {
                    this.bMF.aQ(((Float) hashMap.get(SocializeProtocolConstants.WIDTH)).floatValue());
                }
                if (hashMap.get(SocializeProtocolConstants.HEIGHT) != null) {
                    this.bMF.aP(((Float) hashMap.get(SocializeProtocolConstants.HEIGHT)).floatValue());
                }
                if (hashMap.get("x") != null) {
                    this.bMF.setX(((Float) hashMap.get("x")).floatValue());
                }
                if (hashMap.get("y") != null) {
                    this.bMF.setY(((Float) hashMap.get("y")).floatValue());
                }
                if (hashMap.get("center_x") != null) {
                    this.bMF.aN(((Float) hashMap.get("center_x")).floatValue());
                }
                if (hashMap.get("center_y") != null) {
                    this.bMF.aO(((Float) hashMap.get("center_y")).floatValue());
                }
                if (hashMap.get("top") != null) {
                    this.bMF.aJ(((Float) hashMap.get("top")).floatValue());
                }
                if (hashMap.get("bottom") != null) {
                    this.bMF.aK(((Float) hashMap.get("bottom")).floatValue());
                }
                if (hashMap.get("left") != null) {
                    this.bMF.aL(((Float) hashMap.get("left")).floatValue());
                }
                if (hashMap.get("right") != null) {
                    this.bMF.aM(((Float) hashMap.get("right")).floatValue());
                }
            }
            for (int i3 = 0; i3 < this.bPs.YQ(); i3++) {
                this.bME.d(this.bPs.jF(i3), this.bPs.jE(i3));
            }
            for (int i4 = 0; i4 < this.bPs.YR(); i4++) {
                this.bME.g(this.bPs.jH(i4), this.bPs.jG(i4));
            }
            this.bMJ = new L2DEyeBlink();
            this.bMO = false;
            this.initialized = true;
        } catch (IOException e5) {
            e5.printStackTrace();
            throw new Exception();
        }
    }

    public void update() {
        if (this.bME == null) {
            if (aub.bOU) {
                Log.d(this.TAG, "Failed to update.");
                return;
            }
            return;
        }
        double aMp = bvl.aMp() - this.bMX;
        Double.isNaN(aMp);
        double d = (aMp / 1000.0d) * 2.0d * 3.141592653589793d;
        this.bME.aLe();
        this.bMH.b(this.bME);
        this.bMI.b(this.bME);
        this.bME.aLf();
        this.bME.d(com.mimikko.live2d.framework.l.bNE, this.bMV * 30.0f, 1.0f);
        this.bME.d(com.mimikko.live2d.framework.l.bNF, this.bMW * 30.0f, 1.0f);
        this.bME.d(com.mimikko.live2d.framework.l.bNG, this.bMV * this.bMW * (-30.0f), 1.0f);
        this.bME.d(com.mimikko.live2d.framework.l.bOa, this.bMV * 10.0f, 1.0f);
        this.bME.d(com.mimikko.live2d.framework.l.bNL, this.bMV, 1.0f);
        this.bME.d(com.mimikko.live2d.framework.l.bNM, this.bMW, 1.0f);
        this.bME.d(com.mimikko.live2d.framework.l.bNE, (float) (Math.sin(d / 6.5345d) * 15.0d), 0.5f);
        this.bME.d(com.mimikko.live2d.framework.l.bNF, (float) (Math.sin(d / 3.5345d) * 8.0d), 0.5f);
        this.bME.d(com.mimikko.live2d.framework.l.bNG, (float) (Math.sin(d / 5.5345d) * 10.0d), 0.5f);
        this.bME.d(com.mimikko.live2d.framework.l.bOa, (float) (Math.sin(d / 15.5345d) * 4.0d), 0.5f);
        this.bME.c(com.mimikko.live2d.framework.l.bOc, (float) ((Math.sin(d / 3.2345d) * 0.5d) + 0.5d), 1.0f);
        this.bME.d(com.mimikko.live2d.framework.l.bNG, this.bMS * 90.0f, 0.5f);
        if (this.bMK != null) {
            this.bMK.a(this.bME);
        }
        if (this.bMQ) {
            this.bME.c(com.mimikko.live2d.framework.l.bNW, this.bMR, 0.8f);
        }
        if (this.bMM != null) {
            this.bMM.a(this.bME);
        }
        this.bME.update();
    }

    private void b(GL10 gl10) {
        int mK;
        if (this.bML == null) {
            return;
        }
        gl10.glDisable(3553);
        gl10.glDisableClientState(32888);
        gl10.glEnableClientState(32884);
        gl10.glEnableClientState(32886);
        gl10.glPushMatrix();
        if (this.bMF != null) {
            gl10.glMultMatrixf(this.bMF.getArray(), 0);
        }
        int count = this.bML.getCount();
        for (int i = 0; i < count; i++) {
            com.mimikko.live2d.framework.a js = this.bML.js(i);
            if (js != null && (mK = this.bME.mK(js.XX())) >= 0) {
                float[] qT = this.bME.qT(mK);
                float canvasWidth = this.bME.getCanvasWidth();
                float canvasHeight = this.bME.getCanvasHeight();
                float f = 0.0f;
                float f2 = 0.0f;
                float f3 = canvasWidth;
                for (int i2 = 0; i2 < qT.length; i2 += 2) {
                    float f4 = qT[i2];
                    float f5 = qT[i2 + 1];
                    if (f4 < f3) {
                        f3 = f4;
                    }
                    if (f4 > f) {
                        f = f4;
                    }
                    if (f5 < canvasHeight) {
                        canvasHeight = f5;
                    }
                    if (f5 > f2) {
                        f2 = f5;
                    }
                }
                gl10.glLineWidth(5);
                gl10.glVertexPointer(2, 5126, 0, aug.a(bPq, new float[]{f3, canvasHeight, f, canvasHeight, f, f2, f3, f2, f3, canvasHeight}));
                gl10.glColorPointer(4, 5126, 0, aug.a(bPr, new float[]{1.0f, 0.0f, 0.0f, 0.5f, 1.0f, 0.0f, 0.0f, 0.5f, 1.0f, 0.0f, 0.0f, 0.5f, 1.0f, 0.0f, 0.0f, 0.5f, 1.0f, 0.0f, 0.0f, 0.5f}));
                gl10.glDrawArrays(3, 0, 5);
            }
        }
        gl10.glPopMatrix();
        gl10.glEnable(3553);
        gl10.glEnableClientState(32888);
        gl10.glEnableClientState(32884);
        gl10.glDisableClientState(32886);
    }

    public void c(GL10 gl10) {
        ((btw) this.bME).d(gl10);
        gl10.glPushMatrix();
        if (this.bMF != null) {
            gl10.glMultMatrixf(this.bMF.getArray(), 0);
        }
        this.bME.aLi();
        gl10.glPopMatrix();
        if (aub.bOW) {
            b(gl10);
        }
    }

    public com.mimikko.live2d.framework.a y(float f, float f2) {
        if (this.bML == null) {
            return null;
        }
        int count = this.bML.getCount();
        for (int i = 0; i < count; i++) {
            com.mimikko.live2d.framework.a js = this.bML.js(i);
            if (js != null && b(js.XX(), f, f2)) {
                return js;
            }
        }
        return null;
    }

    public boolean b(String str, float f, float f2) {
        return a(str, f, f2);
    }

    public void Yu() {
        this.bMP = 0.1f;
    }

    public void c(String str, int i, int i2) {
        jp.live2d.motion.a R = R(null, str);
        if (R != null) {
            R.rh(i);
            R.ri(i2);
            this.bMH.a(R, false);
        }
    }

    public void eS(String str) {
        jp.live2d.motion.a R;
        this.bMI.aLZ();
        if (str == null || str.contains("complete")) {
            return;
        }
        String eR = aum.eR(str);
        boolean eT = auh.eT(eR);
        bgl.d(this.TAG, "startLipSyncMotion: " + eR + ", isFileExist=" + eT);
        if (!eT || (R = R(null, eR)) == null) {
            return;
        }
        R.rh(0);
        R.ri(0);
        this.bMI.a(R, false);
    }
}
