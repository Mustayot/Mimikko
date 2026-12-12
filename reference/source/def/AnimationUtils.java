/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avl
 * 原始类名 : AnimationUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.os.Handler;
import android.util.Property;
import android.view.View;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.AnimationSet;
import android.view.animation.CycleInterpolator;
import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;
import android.view.animation.OvershootInterpolator;
import android.view.animation.RotateAnimation;
import android.view.animation.ScaleAnimation;
import android.view.animation.TranslateAnimation;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.UserCardPresenter;

/* compiled from: AnimationUtils.java */
/* loaded from: classes3.dex */
public class AnimationUtils {
    private static avl bUq;

    private avl() {
    }

    public static avl aaF() {
        if (bUq == null) {
            bUq = new AnimationUtils();
        }
        return bUq;
    }

    public static void aH(View view) {
        if (view == null) {
            return;
        }
        if (view.getAnimation() != null) {
            view.getAnimation().cancel();
        }
        view.setVisibility(0);
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        alphaAnimation.setInterpolator(new CycleInterpolator(2.0f));
        alphaAnimation.setDuration(UserCardPresenter.cxy);
        alphaAnimation.setFillAfter(true);
        alphaAnimation.setFillEnabled(false);
        view.startAnimation(alphaAnimation);
    }

    public static RotateAnimation aI(View view) {
        if (view == null) {
            return null;
        }
        if (view.getAnimation() != null) {
            view.getAnimation().cancel();
        }
        RotateAnimation rotateAnimation = new RotateAnimation(0.0f, 360.0f, 1, 0.5f, 1, 0.5f);
        rotateAnimation.setInterpolator(new LinearInterpolator());
        rotateAnimation.setRepeatCount(-1);
        rotateAnimation.setDuration(4000L);
        view.startAnimation(rotateAnimation);
        return rotateAnimation;
    }

    public static void a(View view, float f, float f2, long j, long j2, Interpolator interpolator, Animation.AnimationListener animationListener) {
        if (view == null) {
            return;
        }
        if (view.getAnimation() != null) {
            view.getAnimation().cancel();
        }
        RotateAnimation rotateAnimation = new RotateAnimation(f, f2, 1, 0.5f, 1, 0.5f);
        if (interpolator != null) {
            rotateAnimation.setInterpolator(interpolator);
        }
        rotateAnimation.setDuration(j);
        rotateAnimation.setFillAfter(false);
        rotateAnimation.setStartOffset(j2);
        if (animationListener != null) {
            rotateAnimation.setAnimationListener(animationListener);
        }
        view.startAnimation(rotateAnimation);
    }

    public static void a(View view, float f, boolean z) {
        a(view, 0.0f, 0.0f, f, 0.0f, 300, z, 0, null);
    }

    public static void a(View view, float f, int i, boolean z) {
        a(view, 0.0f, 0.0f, f, 0.0f, i, z, 0, null);
    }

    public static void a(View view, float f, boolean z, Animation.AnimationListener animationListener) {
        a(view, 0.0f, 0.0f, f, 0.0f, 300, z, 0, animationListener);
    }

    public static void b(View view, float f, boolean z) {
        a(view, 0.0f, 0.0f, 0.0f, f, 300, z, 0, null);
    }

    public static void a(View view, float f, boolean z, int i, Animation.AnimationListener animationListener) {
        a(view, 0.0f, 0.0f, 0.0f, f, i, z, 0, animationListener);
    }

    public static void b(View view, float f, boolean z, Animation.AnimationListener animationListener) {
        a(view, 0.0f, 0.0f, 0.0f, f, 300, z, 0, animationListener);
    }

    public static void c(View view, float f, boolean z) {
        a(view, 0.0f, 0.0f, f, 0.0f, 300, z, 0, null);
    }

    public static void a(View view, float f, boolean z, int i) {
        a(view, 0.0f, 0.0f, f, 0.0f, i, z, 0, null);
    }

    public static void b(View view, float f, boolean z, int i, Animation.AnimationListener animationListener) {
        a(view, 0.0f, 0.0f, f, 0.0f, i, z, 0, animationListener);
    }

    public static void c(View view, float f, boolean z, Animation.AnimationListener animationListener) {
        a(view, 0.0f, 0.0f, 0.0f, f, 300, z, 0, animationListener);
    }

    public static void a(View view, float f, int i, boolean z, Animation.AnimationListener animationListener) {
        a(view, 0.0f, 0.0f, 0.0f, f, i, z, 0, animationListener);
    }

    public static void d(View view, float f, boolean z) {
        a(view, -f, 0.0f, 0.0f, 0.0f, 1000, z, 0, null);
    }

    public static void a(View view, float f, boolean z, Interpolator interpolator) {
        a(view, -f, 0.0f, 0.0f, 0.0f, 1000, z, 0, null, interpolator);
    }

    public static void d(View view, float f, boolean z, Animation.AnimationListener animationListener) {
        a(view, -f, 0.0f, 0.0f, 0.0f, 1000, z, 0, animationListener);
    }

    public static void e(View view, float f, boolean z) {
        a(view, 0.0f, 0.0f - f, 0.0f, 0.0f, 1000, z, 0, null);
    }

    public static void b(View view, float f, boolean z, int i) {
        a(view, 0.0f, 0.0f - f, 0.0f, 0.0f, 1000, z, i, null);
    }

    public static void e(View view, float f, boolean z, Animation.AnimationListener animationListener) {
        a(view, 0.0f, 0.0f - f, 0.0f, 0.0f, 1000, z, 0, animationListener);
    }

    public static void c(View view, float f, boolean z, int i, Animation.AnimationListener animationListener) {
        a(view, 0.0f, 0.0f - f, 0.0f, 0.0f, 1000, z, i, animationListener);
    }

    public static void a(View view, float f, float f2, float f3, float f4, int i, boolean z, int i2, Animation.AnimationListener animationListener) {
        if (view == null) {
            return;
        }
        if (view.getAnimation() != null) {
            view.getAnimation().cancel();
        }
        TranslateAnimation translateAnimation = new TranslateAnimation(f, f2, f3, f4);
        translateAnimation.setDuration(i);
        translateAnimation.setFillAfter(z);
        if (animationListener != null) {
            translateAnimation.setAnimationListener(animationListener);
        }
        translateAnimation.setStartOffset(i2);
        view.startAnimation(translateAnimation);
    }

    public static void a(View view, float f, float f2, float f3, float f4, int i, boolean z, int i2, Animation.AnimationListener animationListener, Interpolator interpolator) {
        if (view == null) {
            return;
        }
        if (view.getAnimation() != null) {
            view.getAnimation().cancel();
        }
        TranslateAnimation translateAnimation = new TranslateAnimation(f, f2, f3, f4);
        translateAnimation.setDuration(i);
        translateAnimation.setFillAfter(z);
        if (animationListener != null) {
            translateAnimation.setAnimationListener(animationListener);
        }
        if (interpolator != null) {
            translateAnimation.setInterpolator(interpolator);
        }
        translateAnimation.setStartOffset(i2);
        view.startAnimation(translateAnimation);
    }

    public static void aJ(View view) {
        l(view, 300);
    }

    public static void l(View view, int i) {
        if (view == null) {
            return;
        }
        if (view.getAnimation() != null) {
            view.getAnimation().cancel();
        }
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        alphaAnimation.setDuration(i);
        view.startAnimation(alphaAnimation);
    }

    public static void a(View view, int i, Animation.AnimationListener animationListener) {
        if (view == null) {
            return;
        }
        if (view.getAnimation() != null) {
            view.getAnimation().cancel();
        }
        AlphaAnimation alphaAnimation = new AlphaAnimation(1.0f, 0.0f);
        alphaAnimation.setDuration(i);
        if (animationListener != null) {
            alphaAnimation.setAnimationListener(animationListener);
        }
        view.startAnimation(alphaAnimation);
    }

    public static void a(View view, Animation.AnimationListener animationListener) {
        a(view, 300, animationListener);
    }

    public static void a(View view, float f, float f2, float f3, float f4, boolean z, Interpolator interpolator) {
        if (view == null) {
            return;
        }
        if (view.getAnimation() != null) {
            view.getAnimation().cancel();
        }
        ScaleAnimation scaleAnimation = new ScaleAnimation(f, f2, f3, f4, view.getWidth() / 2, view.getHeight() / 2);
        scaleAnimation.setDuration(300L);
        scaleAnimation.setFillAfter(z);
        if (interpolator != null) {
            scaleAnimation.setInterpolator(interpolator);
        }
        view.startAnimation(scaleAnimation);
    }

    public static void a(View view, float f, float f2, float f3, float f4, boolean z, long j, Interpolator interpolator) {
        if (view == null) {
            return;
        }
        if (view.getAnimation() != null) {
            view.getAnimation().cancel();
        }
        ScaleAnimation scaleAnimation = new ScaleAnimation(f, f2, f3, f4, view.getPivotX(), view.getPivotY());
        scaleAnimation.setDuration(j);
        scaleAnimation.setFillAfter(z);
        if (interpolator != null) {
            scaleAnimation.setInterpolator(interpolator);
        }
        view.startAnimation(scaleAnimation);
    }

    public static void c(final View view, float f, float f2) {
        ValueAnimator ofFloat = ValueAnimator.ofFloat(f, f2);
        ofFloat.setTarget(view);
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: def.avl.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                view.getLayoutParams().height = (int) Float.parseFloat(valueAnimator.getAnimatedValue().toString());
                view.requestLayout();
            }
        });
        ofFloat.setDuration(300L).start();
    }

    public static void a(View view, Animator.AnimatorListener animatorListener) {
        a(view, 300, animatorListener, null, new OvershootInterpolator(), 0L);
    }

    public static void a(View view, int i, Animator.AnimatorListener animatorListener) {
        a(view, i, animatorListener, null, new OvershootInterpolator(), 0L);
    }

    public static void a(final View view, int i, Animator.AnimatorListener animatorListener, ValueAnimator.AnimatorUpdateListener animatorUpdateListener, TimeInterpolator timeInterpolator, long j) {
        ValueAnimator ofFloat = ValueAnimator.ofFloat(3.0f, 1.0f);
        ofFloat.setTarget(view);
        ofFloat.setInterpolator(timeInterpolator);
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: def.avl.2
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                view.setScaleX(Float.parseFloat(valueAnimator.getAnimatedValue().toString()));
                view.setScaleY(Float.parseFloat(valueAnimator.getAnimatedValue().toString()));
                view.requestLayout();
            }
        });
        if (animatorUpdateListener != null) {
            ofFloat.addUpdateListener(animatorUpdateListener);
        }
        ofFloat.addListener(animatorListener);
        ofFloat.setStartDelay(j);
        ofFloat.setDuration(i).start();
    }

    public static void a(final View view, int i, int i2, int i3, Animator.AnimatorListener animatorListener, ValueAnimator.AnimatorUpdateListener animatorUpdateListener, TimeInterpolator timeInterpolator, long j) {
        ValueAnimator ofFloat = ValueAnimator.ofFloat(i, i2);
        ofFloat.setTarget(view);
        if (timeInterpolator != null) {
            ofFloat.setInterpolator(timeInterpolator);
        }
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: def.avl.3
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                view.getLayoutParams().width = (int) Float.parseFloat(valueAnimator.getAnimatedValue().toString());
                view.requestLayout();
            }
        });
        if (animatorUpdateListener != null) {
            ofFloat.addUpdateListener(animatorUpdateListener);
        }
        if (animatorListener != null) {
            ofFloat.addListener(animatorListener);
        }
        ofFloat.setStartDelay(j);
        ofFloat.setDuration(i3).start();
    }

    public static void b(final View view, int i, int i2, int i3, Animator.AnimatorListener animatorListener, ValueAnimator.AnimatorUpdateListener animatorUpdateListener, TimeInterpolator timeInterpolator, long j) {
        ValueAnimator ofFloat = ValueAnimator.ofFloat(i, i2);
        ofFloat.setTarget(view);
        if (timeInterpolator != null) {
            ofFloat.setInterpolator(timeInterpolator);
        }
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: def.avl.4
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                view.getLayoutParams().height = (int) Float.parseFloat(valueAnimator.getAnimatedValue().toString());
                view.requestLayout();
            }
        });
        if (animatorUpdateListener != null) {
            ofFloat.addUpdateListener(animatorUpdateListener);
        }
        if (animatorListener != null) {
            ofFloat.addListener(animatorListener);
        }
        ofFloat.setStartDelay(j);
        ofFloat.setDuration(i3).start();
    }

    public static void c(final View view, int i, int i2, int i3, Animator.AnimatorListener animatorListener, ValueAnimator.AnimatorUpdateListener animatorUpdateListener, TimeInterpolator timeInterpolator, long j) {
        ValueAnimator ofFloat = ValueAnimator.ofFloat(i, i2);
        ofFloat.setTarget(view);
        if (timeInterpolator != null) {
            ofFloat.setInterpolator(timeInterpolator);
        }
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: def.avl.5
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                view.setX(Float.parseFloat(valueAnimator.getAnimatedValue().toString()));
                view.requestLayout();
            }
        });
        if (animatorUpdateListener != null) {
            ofFloat.addUpdateListener(animatorUpdateListener);
        }
        if (animatorListener != null) {
            ofFloat.addListener(animatorListener);
        }
        ofFloat.setStartDelay(j);
        ofFloat.setDuration(i3).start();
    }

    public static ValueAnimator a(final Handler handler, final View view, float f, int i, Animator.AnimatorListener animatorListener, ValueAnimator.AnimatorUpdateListener animatorUpdateListener, TimeInterpolator timeInterpolator, long j) {
        ValueAnimator ofFloat = ValueAnimator.ofFloat(f, 0.0f);
        ofFloat.setTarget(view);
        if (timeInterpolator != null) {
            ofFloat.setInterpolator(timeInterpolator);
        }
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: def.avl.6
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(final ValueAnimator valueAnimator) {
                handler.post(new Runnable() { // from class: def.avl.6.1
                    @Override // java.lang.Runnable
                    public void run() {
                        view.setAlpha(Float.parseFloat(valueAnimator.getAnimatedValue().toString()));
                        view.requestLayout();
                    }
                });
            }
        });
        if (animatorUpdateListener != null) {
            ofFloat.addUpdateListener(animatorUpdateListener);
        }
        if (animatorListener != null) {
            ofFloat.addListener(animatorListener);
        }
        ofFloat.setStartDelay(j);
        ofFloat.setDuration(i).start();
        return ofFloat;
    }

    public static ValueAnimator b(final Handler handler, final View view, float f, int i, Animator.AnimatorListener animatorListener, ValueAnimator.AnimatorUpdateListener animatorUpdateListener, TimeInterpolator timeInterpolator, long j) {
        ValueAnimator ofFloat = ValueAnimator.ofFloat(f, 1.0f);
        ofFloat.setTarget(view);
        if (timeInterpolator != null) {
            ofFloat.setInterpolator(timeInterpolator);
        }
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: def.avl.7
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(final ValueAnimator valueAnimator) {
                handler.post(new Runnable() { // from class: def.avl.7.1
                    @Override // java.lang.Runnable
                    public void run() {
                        view.setAlpha(Float.parseFloat(valueAnimator.getAnimatedValue().toString()));
                        view.requestLayout();
                    }
                });
            }
        });
        if (animatorUpdateListener != null) {
            ofFloat.addUpdateListener(animatorUpdateListener);
        }
        if (animatorListener != null) {
            ofFloat.addListener(animatorListener);
        }
        ofFloat.setStartDelay(j);
        ofFloat.setDuration(i).start();
        return ofFloat;
    }

    public static void a(View view, float f, float f2, Animation.AnimationListener animationListener) {
        AnimationSet animationSet = new AnimationSet(false);
        TranslateAnimation translateAnimation = new TranslateAnimation(0.0f, 0.0f, f, f2);
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        AlphaAnimation alphaAnimation2 = new AlphaAnimation(1.0f, 0.0f);
        translateAnimation.setDuration(FloatBallView.cfW);
        alphaAnimation.setDuration(500L);
        alphaAnimation2.setDuration(400L);
        alphaAnimation2.setStartOffset(1600L);
        animationSet.addAnimation(alphaAnimation);
        animationSet.addAnimation(translateAnimation);
        animationSet.addAnimation(alphaAnimation2);
        animationSet.setRepeatCount(1);
        animationSet.setFillAfter(false);
        if (animationListener != null) {
            animationSet.setAnimationListener(animationListener);
        }
        view.startAnimation(animationSet);
    }

    public static void a(View view, float f, float f2, float f3, float f4, long j, Animation.AnimationListener animationListener) {
        AnimationSet animationSet = new AnimationSet(false);
        TranslateAnimation translateAnimation = new TranslateAnimation(f, f2, f3, f4);
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        translateAnimation.setDuration(j);
        alphaAnimation.setDuration(j);
        animationSet.addAnimation(translateAnimation);
        animationSet.addAnimation(alphaAnimation);
        if (animationListener != null) {
            animationSet.setAnimationListener(animationListener);
        }
        view.startAnimation(animationSet);
    }

    public static void b(View view, float f, float f2, float f3, float f4, long j, Animation.AnimationListener animationListener) {
        AnimationSet animationSet = new AnimationSet(false);
        TranslateAnimation translateAnimation = new TranslateAnimation(f, f2, f3, f4);
        AlphaAnimation alphaAnimation = new AlphaAnimation(1.0f, 0.0f);
        translateAnimation.setDuration(j);
        alphaAnimation.setDuration(j);
        animationSet.addAnimation(translateAnimation);
        animationSet.addAnimation(alphaAnimation);
        if (animationListener != null) {
            animationSet.setAnimationListener(animationListener);
        }
        view.startAnimation(animationSet);
    }

    public static void a(View view, float f, float f2, long j, int i) {
        AnimationSet animationSet = new AnimationSet(false);
        ScaleAnimation scaleAnimation = new ScaleAnimation(f, f2, f, f2);
        RotateAnimation rotateAnimation = new RotateAnimation(0.0f, 360.0f, 1, 0.5f, 1, 0.5f);
        rotateAnimation.setRepeatCount(i);
        rotateAnimation.setDuration(j / i);
        scaleAnimation.setDuration(j);
        animationSet.addAnimation(scaleAnimation);
        animationSet.addAnimation(rotateAnimation);
        view.startAnimation(animationSet);
    }

    public static AnimatorSet a(View view, int i, Interpolator interpolator) {
        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(view, (Property<View, Float>) View.ROTATION, 0.0f, 360.0f);
        ObjectAnimator ofFloat2 = ObjectAnimator.ofFloat(view, (Property<View, Float>) View.SCALE_X, 0.1f, 1.0f);
        ObjectAnimator ofFloat3 = ObjectAnimator.ofFloat(view, (Property<View, Float>) View.SCALE_Y, 0.1f, 1.0f);
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.setDuration(i);
        if (interpolator != null) {
            animatorSet.setInterpolator(interpolator);
        }
        animatorSet.playTogether(ofFloat, ofFloat2, ofFloat3);
        animatorSet.setTarget(view);
        animatorSet.start();
        return animatorSet;
    }

    public static void a(View view, int i, int i2, int i3, Interpolator interpolator) {
        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(view, (Property<View, Float>) View.ROTATION, view.getRotation(), i);
        ofFloat.setDuration(i2);
        if (interpolator != null) {
            ofFloat.setInterpolator(interpolator);
        }
        ofFloat.setStartDelay(i3);
        ofFloat.start();
    }

    public static void a(View view, int i, int i2, int i3, int i4, Interpolator interpolator, Animator.AnimatorListener animatorListener) {
        view.setX(i);
        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(view, (Property<View, Float>) View.X, view.getX(), i2);
        ofFloat.setDuration(i3);
        ofFloat.setStartDelay(i4);
        if (interpolator != null) {
            ofFloat.setInterpolator(interpolator);
        }
        if (animatorListener != null) {
            ofFloat.addListener(animatorListener);
        }
        ofFloat.start();
    }
}
