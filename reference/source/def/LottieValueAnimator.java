/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.dk
 * 原始类名 : LottieValueAnimator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/dk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.FloatRange;
import android.support.annotation.MainThread;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import android.view.Choreographer;

/* compiled from: LottieValueAnimator.java */
/* loaded from: classes3.dex */
public class LottieValueAnimator extends BaseLottieAnimator implements Choreographer.FrameCallback {

    @Nullable
    private com.airbnb.lottie.f eA;
    private float lb = 1.0f;
    private boolean lc = false;
    private long ld = 0;
    private float le = 0.0f;
    private int repeatCount = 0;
    private float lf = -2.14748365E9f;
    private float lg = 2.14748365E9f;

    @VisibleForTesting
    protected boolean lh = false;

    @Override // android.animation.ValueAnimator
    public Object getAnimatedValue() {
        return Float.valueOf(dV());
    }

    @FloatRange(from = 0.0d, to = 1.0d)
    public float dV() {
        if (this.eA == null) {
            return 0.0f;
        }
        return (this.le - this.eA.bo()) / (this.eA.bp() - this.eA.bo());
    }

    @Override // android.animation.ValueAnimator
    @FloatRange(from = 0.0d, to = 1.0d)
    public float getAnimatedFraction() {
        if (this.eA == null) {
            return 0.0f;
        }
        if (cM()) {
            return (getMaxFrame() - this.le) / (getMaxFrame() - getMinFrame());
        }
        return (this.le - getMinFrame()) / (getMaxFrame() - getMinFrame());
    }

    @Override // android.animation.ValueAnimator, android.animation.Animator
    public long getDuration() {
        if (this.eA == null) {
            return 0L;
        }
        return (long) this.eA.bn();
    }

    public float dW() {
        return this.le;
    }

    @Override // android.animation.ValueAnimator, android.animation.Animator
    public boolean isRunning() {
        return this.lh;
    }

    @Override // android.view.Choreographer.FrameCallback
    public void doFrame(long j) {
        postFrameCallback();
        if (this.eA == null || !isRunning()) {
            return;
        }
        long nanoTime = System.nanoTime();
        float dX = (nanoTime - this.ld) / dX();
        float f = this.le;
        if (cM()) {
            dX = -dX;
        }
        this.le = f + dX;
        boolean z = !dm.a(this.le, getMinFrame(), getMaxFrame());
        this.le = dm.clamp(this.le, getMinFrame(), getMaxFrame());
        this.ld = nanoTime;
        dU();
        if (z) {
            if (getRepeatCount() != -1 && this.repeatCount >= getRepeatCount()) {
                this.le = getMaxFrame();
                dY();
                s(cM());
            } else {
                dS();
                this.repeatCount++;
                if (getRepeatMode() == 2) {
                    this.lc = !this.lc;
                    bf();
                } else {
                    this.le = cM() ? getMaxFrame() : getMinFrame();
                }
                this.ld = nanoTime;
            }
        }
        dZ();
    }

    private float dX() {
        if (this.eA == null) {
            return Float.MAX_VALUE;
        }
        return (1.0E9f / this.eA.getFrameRate()) / Math.abs(this.lb);
    }

    public void bj() {
        this.eA = null;
        this.lf = -2.14748365E9f;
        this.lg = 2.14748365E9f;
    }

    public void setComposition(com.airbnb.lottie.f fVar) {
        boolean z = this.eA == null;
        this.eA = fVar;
        if (z) {
            d((int) Math.max(this.lf, fVar.bo()), (int) Math.min(this.lg, fVar.bp()));
        } else {
            d((int) fVar.bo(), (int) fVar.bp());
        }
        setFrame((int) this.le);
        this.ld = System.nanoTime();
    }

    public void setFrame(int i) {
        float f = i;
        if (this.le == f) {
            return;
        }
        this.le = dm.clamp(f, getMinFrame(), getMaxFrame());
        this.ld = System.nanoTime();
        dU();
    }

    public void setMinFrame(int i) {
        d(i, (int) this.lg);
    }

    public void setMaxFrame(int i) {
        d((int) this.lf, i);
    }

    public void d(int i, int i2) {
        float bo = this.eA == null ? -3.4028235E38f : this.eA.bo();
        float bp = this.eA == null ? Float.MAX_VALUE : this.eA.bp();
        float f = i;
        this.lf = dm.clamp(f, bo, bp);
        float f2 = i2;
        this.lg = dm.clamp(f2, bo, bp);
        setFrame((int) dm.clamp(this.le, f, f2));
    }

    public void bf() {
        setSpeed(-getSpeed());
    }

    public void setSpeed(float f) {
        this.lb = f;
    }

    public float getSpeed() {
        return this.lb;
    }

    @Override // android.animation.ValueAnimator
    public void setRepeatMode(int i) {
        super.setRepeatMode(i);
        if (i == 2 || !this.lc) {
            return;
        }
        this.lc = false;
        bf();
    }

    @MainThread
    public void bd() {
        this.lh = true;
        r(cM());
        setFrame((int) (cM() ? getMaxFrame() : getMinFrame()));
        this.ld = System.nanoTime();
        this.repeatCount = 0;
        postFrameCallback();
    }

    @MainThread
    public void bA() {
        dY();
        s(cM());
    }

    @MainThread
    public void bi() {
        dY();
    }

    @MainThread
    public void be() {
        this.lh = true;
        postFrameCallback();
        this.ld = System.nanoTime();
        if (cM() && dW() == getMinFrame()) {
            this.le = getMaxFrame();
        } else {
            if (cM() || dW() != getMaxFrame()) {
                return;
            }
            this.le = getMinFrame();
        }
    }

    @Override // android.animation.ValueAnimator, android.animation.Animator
    @MainThread
    public void cancel() {
        dT();
        dY();
    }

    private boolean cM() {
        return getSpeed() < 0.0f;
    }

    public float getMinFrame() {
        if (this.eA == null) {
            return 0.0f;
        }
        return this.lf == -2.14748365E9f ? this.eA.bo() : this.lf;
    }

    public float getMaxFrame() {
        if (this.eA == null) {
            return 0.0f;
        }
        return this.lg == 2.14748365E9f ? this.eA.bp() : this.lg;
    }

    protected void postFrameCallback() {
        if (isRunning()) {
            t(false);
            Choreographer.getInstance().postFrameCallback(this);
        }
    }

    @MainThread
    protected void dY() {
        t(true);
    }

    @MainThread
    protected void t(boolean z) {
        Choreographer.getInstance().removeFrameCallback(this);
        if (z) {
            this.lh = false;
        }
    }

    private void dZ() {
        if (this.eA == null) {
            return;
        }
        if (this.le < this.lf || this.le > this.lg) {
            throw new IllegalStateException(String.format("Frame must be [%f,%f]. It is %f", Float.valueOf(this.lf), Float.valueOf(this.lg), Float.valueOf(this.le)));
        }
    }
}
