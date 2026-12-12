/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.dp
 * 原始类名 : Keyframe
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/dp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.PointF;
import android.support.annotation.FloatRange;
import android.support.annotation.Nullable;
import android.view.animation.Interpolator;

/* compiled from: Keyframe.java */
/* loaded from: classes3.dex */
public class Keyframe<T> {

    @Nullable
    private final com.airbnb.lottie.f eA;
    public final float eO;

    @Nullable
    public final T ln;

    @Nullable
    public final T lo;

    @Nullable
    public final Interpolator lp;

    @Nullable
    public Float lq;
    private float lr;
    private float ls;
    public PointF lt;
    public PointF lu;

    public dp(com.airbnb.lottie.f fVar, @Nullable T t, @Nullable T t2, @Nullable Interpolator interpolator, float f, @Nullable Float f2) {
        this.lr = Float.MIN_VALUE;
        this.ls = Float.MIN_VALUE;
        this.lt = null;
        this.lu = null;
        this.eA = fVar;
        this.ln = t;
        this.lo = t2;
        this.lp = interpolator;
        this.eO = f;
        this.lq = f2;
    }

    public dp(T t) {
        this.lr = Float.MIN_VALUE;
        this.ls = Float.MIN_VALUE;
        this.lt = null;
        this.lu = null;
        this.eA = null;
        this.ln = t;
        this.lo = t;
        this.lp = null;
        this.eO = Float.MIN_VALUE;
        this.lq = Float.valueOf(Float.MAX_VALUE);
    }

    public float dz() {
        if (this.eA == null) {
            return 0.0f;
        }
        if (this.lr == Float.MIN_VALUE) {
            this.lr = (this.eO - this.eA.bo()) / this.eA.bv();
        }
        return this.lr;
    }

    public float ch() {
        if (this.eA == null) {
            return 1.0f;
        }
        if (this.ls == Float.MIN_VALUE) {
            if (this.lq == null) {
                this.ls = 1.0f;
            } else {
                this.ls = dz() + ((this.lq.floatValue() - this.eO) / this.eA.bv());
            }
        }
        return this.ls;
    }

    public boolean ec() {
        return this.lp == null;
    }

    public boolean h(@FloatRange(from = 0.0d, to = 1.0d) float f) {
        return f >= dz() && f < ch();
    }

    public String toString() {
        return "Keyframe{startValue=" + this.ln + ", endValue=" + this.lo + ", startFrame=" + this.eO + ", endFrame=" + this.lq + ", interpolator=" + this.lp + '}';
    }
}
