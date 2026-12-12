/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bdb
 * 原始类名 : CupcakeGestureDetector
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bdb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.ViewConfiguration;

/* compiled from: CupcakeGestureDetector.java */
/* loaded from: classes3.dex */
public class CupcakeGestureDetector implements GestureDetector {
    float aSe;
    private final float aSf;
    private final float akt;
    float aoq;
    private boolean aor;
    protected bdf cHm;
    private VelocityTracker mVelocityTracker;

    @Override // def.bde
    public boolean GL() {
        return false;
    }

    @Override // def.bde
    public void a(bdf bdfVar) {
        this.cHm = bdfVar;
    }

    public bdb(Context context) {
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.aSf = viewConfiguration.getScaledMinimumFlingVelocity();
        this.akt = viewConfiguration.getScaledTouchSlop();
    }

    float v(MotionEvent motionEvent) {
        return motionEvent.getX();
    }

    float w(MotionEvent motionEvent) {
        return motionEvent.getY();
    }

    @Override // def.bde
    public boolean isDragging() {
        return this.aor;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x00ca, code lost:
    
        return true;
     */
    @Override // def.bde
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        switch (motionEvent.getAction()) {
            case 0:
                this.mVelocityTracker = VelocityTracker.obtain();
                if (this.mVelocityTracker != null) {
                    this.mVelocityTracker.addMovement(motionEvent);
                }
                this.aSe = v(motionEvent);
                this.aoq = w(motionEvent);
                this.aor = false;
                break;
            case 1:
                if (this.aor && this.mVelocityTracker != null) {
                    this.aSe = v(motionEvent);
                    this.aoq = w(motionEvent);
                    this.mVelocityTracker.addMovement(motionEvent);
                    this.mVelocityTracker.computeCurrentVelocity(1000);
                    float xVelocity = this.mVelocityTracker.getXVelocity();
                    float yVelocity = this.mVelocityTracker.getYVelocity();
                    if (Math.max(Math.abs(xVelocity), Math.abs(yVelocity)) >= this.aSf) {
                        this.cHm.c(this.aSe, this.aoq, -xVelocity, -yVelocity);
                    }
                }
                if (this.mVelocityTracker != null) {
                    this.mVelocityTracker.recycle();
                    this.mVelocityTracker = null;
                    break;
                }
                break;
            case 2:
                float v = v(motionEvent);
                float w = w(motionEvent);
                float f = v - this.aSe;
                float f2 = w - this.aoq;
                if (!this.aor) {
                    this.aor = Math.sqrt((double) ((f * f) + (f2 * f2))) >= ((double) this.akt);
                }
                if (this.aor) {
                    this.cHm.r(f, f2);
                    this.aSe = v;
                    this.aoq = w;
                    if (this.mVelocityTracker != null) {
                        this.mVelocityTracker.addMovement(motionEvent);
                        break;
                    }
                }
                break;
            case 3:
                if (this.mVelocityTracker != null) {
                    this.mVelocityTracker.recycle();
                    this.mVelocityTracker = null;
                    break;
                }
                break;
        }
    }
}
