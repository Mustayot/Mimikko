/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.at
 * 原始类名 : TransformKeyframeAnimation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/at.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Matrix;
import android.graphics.PointF;
import android.support.annotation.Nullable;
import def.BaseKeyframeAnimation;

/* compiled from: TransformKeyframeAnimation.java */
/* loaded from: classes3.dex */
public class TransformKeyframeAnimation {
    private final af<PointF, PointF> hL;
    private final af<?, PointF> hM;
    private final af<dz, dz> hN;
    private final af<Float, Float> hO;
    private final af<Integer, Integer> hP;

    @Nullable
    private final af<?, Float> hQ;

    @Nullable
    private final af<?, Float> hR;
    private final Matrix matrix = new Matrix();

    public at(bt btVar) {
        this.hL = btVar.cD().cB();
        this.hM = btVar.cE().cB();
        this.hN = btVar.cF().cB();
        this.hO = btVar.cG().cB();
        this.hP = btVar.cH().cB();
        if (btVar.cI() != null) {
            this.hQ = btVar.cI().cB();
        } else {
            this.hQ = null;
        }
        if (btVar.cJ() != null) {
            this.hR = btVar.cJ().cB();
        } else {
            this.hR = null;
        }
    }

    public void a(com.airbnb.lottie.model.layer.a aVar) {
        aVar.a(this.hL);
        aVar.a(this.hM);
        aVar.a(this.hN);
        aVar.a(this.hO);
        aVar.a(this.hP);
        if (this.hQ != null) {
            aVar.a(this.hQ);
        }
        if (this.hR != null) {
            aVar.a(this.hR);
        }
    }

    public void a(af.a aVar) {
        this.hL.b(aVar);
        this.hM.b(aVar);
        this.hN.b(aVar);
        this.hO.b(aVar);
        this.hP.b(aVar);
        if (this.hQ != null) {
            this.hQ.b(aVar);
        }
        if (this.hR != null) {
            this.hR.b(aVar);
        }
    }

    public void setProgress(float f) {
        this.hL.setProgress(f);
        this.hM.setProgress(f);
        this.hN.setProgress(f);
        this.hO.setProgress(f);
        this.hP.setProgress(f);
        if (this.hQ != null) {
            this.hQ.setProgress(f);
        }
        if (this.hR != null) {
            this.hR.setProgress(f);
        }
    }

    public af<?, Integer> cm() {
        return this.hP;
    }

    @Nullable
    public af<?, Float> cn() {
        return this.hQ;
    }

    @Nullable
    public af<?, Float> co() {
        return this.hR;
    }

    public Matrix getMatrix() {
        this.matrix.reset();
        PointF value = this.hM.getValue();
        if (value.x != 0.0f || value.y != 0.0f) {
            this.matrix.preTranslate(value.x, value.y);
        }
        float floatValue = this.hO.getValue().floatValue();
        if (floatValue != 0.0f) {
            this.matrix.preRotate(floatValue);
        }
        dz value2 = this.hN.getValue();
        if (value2.getScaleX() != 1.0f || value2.getScaleY() != 1.0f) {
            this.matrix.preScale(value2.getScaleX(), value2.getScaleY());
        }
        PointF value3 = this.hL.getValue();
        if (value3.x != 0.0f || value3.y != 0.0f) {
            this.matrix.preTranslate(-value3.x, -value3.y);
        }
        return this.matrix;
    }

    public Matrix c(float f) {
        PointF value = this.hM.getValue();
        PointF value2 = this.hL.getValue();
        dz value3 = this.hN.getValue();
        float floatValue = this.hO.getValue().floatValue();
        this.matrix.reset();
        this.matrix.preTranslate(value.x * f, value.y * f);
        double d = f;
        this.matrix.preScale((float) Math.pow(value3.getScaleX(), d), (float) Math.pow(value3.getScaleY(), d));
        this.matrix.preRotate(floatValue * f, value2.x, value2.y);
        return this.matrix;
    }

    public <T> boolean b(T t, @Nullable dy<T> dyVar) {
        if (t == com.airbnb.lottie.l.fH) {
            this.hL.a(dyVar);
            return true;
        }
        if (t == com.airbnb.lottie.l.fI) {
            this.hM.a(dyVar);
            return true;
        }
        if (t == com.airbnb.lottie.l.fL) {
            this.hN.a(dyVar);
            return true;
        }
        if (t == com.airbnb.lottie.l.fM) {
            this.hO.a(dyVar);
            return true;
        }
        if (t == com.airbnb.lottie.l.fF) {
            this.hP.a(dyVar);
            return true;
        }
        if (t == com.airbnb.lottie.l.fX && this.hQ != null) {
            this.hQ.a(dyVar);
            return true;
        }
        if (t != com.airbnb.lottie.l.fY || this.hR == null) {
            return false;
        }
        this.hR.a(dyVar);
        return true;
    }
}
