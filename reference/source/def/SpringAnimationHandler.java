/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.gr
 * 原始类名 : SpringAnimationHandler
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/gr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.animation.FloatPropertyCompat;
import android.support.animation.SpringAnimation;
import android.support.animation.SpringForce;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import com.android.launcher3.ba;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.ArrayList;

/* compiled from: SpringAnimationHandler.java */
/* loaded from: classes3.dex */
public class SpringAnimationHandler<T> {
    private static final boolean DEBUG = false;
    private static final float Rr = 0.175f;
    public static final int Rs = 0;
    public static final int Rt = 1;
    private static final String TAG = "SpringAnimationHandler";
    private int Ru;
    private a<T> Rx;
    private VelocityTracker mVelocityTracker;
    private float Rv = 0.0f;
    private boolean Rw = false;
    private ArrayList<SpringAnimation> Ry = new ArrayList<>();

    /* compiled from: SpringAnimationHandler.java */
    public interface R<T> {
        void a(SpringAnimation springAnimation);

        void a(SpringAnimation springAnimation, T t);

        SpringAnimation q(T t);
    }

    /* compiled from: SpringAnimationHandler.java */
    @Retention(RetentionPolicy.SOURCE)
    /* loaded from: classes.dex */
    public @interface ArchTaskExecutor {
    }

    public gr(int i, a<T> aVar) {
        this.Ru = i;
        this.Rx = aVar;
    }

    public void a(SpringAnimation springAnimation, boolean z) {
        if (z) {
            this.Rx.a(springAnimation);
        }
        springAnimation.setStartVelocity(this.Rv);
        this.Ry.add(springAnimation);
    }

    public void a(View view, T t) {
        SpringAnimation springAnimation = (SpringAnimation) view.getTag(ba.j.spring_animation_tag);
        if (springAnimation == null) {
            springAnimation = this.Rx.q(t);
            view.setTag(ba.j.spring_animation_tag, springAnimation);
        }
        this.Rx.a(springAnimation, t);
        a(springAnimation, false);
    }

    public void remove(View view) {
        b((SpringAnimation) view.getTag(ba.j.spring_animation_tag));
    }

    public void b(SpringAnimation springAnimation) {
        if (springAnimation.canSkipToEnd()) {
            springAnimation.skipToEnd();
        }
        this.Ry.remove(springAnimation);
    }

    public void addMovement(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0 || actionMasked == 3) {
            reset();
        }
        oF().addMovement(motionEvent);
        this.Rw = true;
    }

    public void h(float f, int i) {
        b(f, i, this.Rw);
    }

    private void b(float f, int i, boolean z) {
        if (this.Rw) {
            this.Rv = oD();
        }
        int size = this.Ry.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.Ry.get(i2).setStartValue(i);
            if (z) {
                this.Ry.get(i2).setStartVelocity(this.Rv);
            }
            this.Ry.get(i2).animateToFinalPosition(f);
        }
        reset();
    }

    public void a(float f, int i, float f2) {
        this.Rv = f2;
        this.Rw = false;
        b(f, i, true);
    }

    public boolean isRunning() {
        return !this.Ry.isEmpty() && this.Ry.get(0).isRunning();
    }

    public void skipToEnd() {
        int size = this.Ry.size();
        for (int i = 0; i < size; i++) {
            if (this.Ry.get(i).canSkipToEnd()) {
                this.Ry.get(i).skipToEnd();
            }
        }
    }

    public void reset() {
        if (this.mVelocityTracker != null) {
            this.mVelocityTracker.recycle();
            this.mVelocityTracker = null;
        }
        this.Rv = 0.0f;
        this.Rw = false;
    }

    private float oD() {
        float xVelocity;
        oF().computeCurrentVelocity(1000);
        if (oE()) {
            xVelocity = oF().getYVelocity();
        } else {
            xVelocity = oF().getXVelocity();
        }
        return xVelocity * Rr;
    }

    private boolean oE() {
        return this.Ru == 0;
    }

    private VelocityTracker oF() {
        if (this.mVelocityTracker == null) {
            this.mVelocityTracker = VelocityTracker.obtain();
        }
        return this.mVelocityTracker;
    }

    public static SpringAnimation a(View view, FloatPropertyCompat floatPropertyCompat, float f) {
        SpringAnimation springAnimation = new SpringAnimation(view, floatPropertyCompat, f);
        springAnimation.setSpring(new SpringForce(f));
        return springAnimation;
    }
}
