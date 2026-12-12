package com.mimikko.mimikkoui.toolkit.widget;

import android.animation.ArgbEvaluator;
import android.animation.ValueAnimator;
import android.annotation.TargetApi;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.Build;
import android.support.annotation.ColorInt;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Checkable;
import def.bfp;

/* loaded from: classes2.dex */
public class SwitchButton extends View implements Checkable {
    private static final String TAG = "SwitchButton";
    private static final int cUU = 1711276032;
    private static final int cUV = 1711276032;
    private static final int crY = 300;
    private Paint RU;
    private RectF cCW;
    private ValueAnimator.AnimatorUpdateListener cIH;
    private float cIJ;
    private float cIK;
    private int cUW;
    private boolean cUX;
    private float cUY;
    private float cUZ;
    private float cVa;
    private float cVb;
    private float cVc;
    private float cVd;
    private int cVe;
    private int cVf;
    private Paint cVg;
    private float cVh;
    private float cVi;
    private int cVj;
    private int cVk;
    private b cVl;
    private b cVm;
    private boolean cVn;
    private boolean cVo;
    private boolean cVp;
    private long cVq;
    private a cVr;
    private final ArgbEvaluator mArgbEvaluator;
    private float mRadius;
    private int mShadowColor;
    private int mShadowRadius;
    private ValueAnimator yy;
    private static final int DEFAULT_WIDTH = bs(48.0f);
    private static final int DEFAULT_HEIGHT = bs(30.0f);

    public interface a {
        void onCheckedChanged(SwitchButton switchButton, boolean z);
    }

    @Override // android.view.View
    public final void setOnClickListener(View.OnClickListener onClickListener) {
    }

    @Override // android.view.View
    public final void setOnLongClickListener(View.OnLongClickListener onLongClickListener) {
    }

    public SwitchButton(Context context) {
        super(context);
        this.cCW = new RectF();
        this.cVp = false;
        this.cVq = 0L;
        this.mArgbEvaluator = new ArgbEvaluator();
        this.cIH = new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.mimikkoui.toolkit.widget.SwitchButton.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                float f = SwitchButton.this.isChecked() ? SwitchButton.this.cVi : SwitchButton.this.cVh;
                float f2 = SwitchButton.this.isChecked() ? SwitchButton.this.cVh : SwitchButton.this.cVi;
                SwitchButton.this.cVl.cVt = f2 + ((f - f2) * floatValue);
                float f3 = (SwitchButton.this.cVl.cVt - SwitchButton.this.cVh) / (SwitchButton.this.cVi - SwitchButton.this.cVh);
                SwitchButton.this.cVl.radius = SwitchButton.this.mRadius * f3;
                SwitchButton.this.cVl.cVu = ((Integer) SwitchButton.this.mArgbEvaluator.evaluate(f3, Integer.valueOf(SwitchButton.this.cVe), Integer.valueOf(SwitchButton.this.cVf))).intValue();
                SwitchButton.this.cVl.cVv = ((Integer) SwitchButton.this.mArgbEvaluator.evaluate(f3, Integer.valueOf(SwitchButton.this.cVk), Integer.valueOf(SwitchButton.this.cVj))).intValue();
                SwitchButton.this.postInvalidate();
            }
        };
        init(context, null);
    }

    public SwitchButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.cCW = new RectF();
        this.cVp = false;
        this.cVq = 0L;
        this.mArgbEvaluator = new ArgbEvaluator();
        this.cIH = new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.mimikkoui.toolkit.widget.SwitchButton.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                float f = SwitchButton.this.isChecked() ? SwitchButton.this.cVi : SwitchButton.this.cVh;
                float f2 = SwitchButton.this.isChecked() ? SwitchButton.this.cVh : SwitchButton.this.cVi;
                SwitchButton.this.cVl.cVt = f2 + ((f - f2) * floatValue);
                float f3 = (SwitchButton.this.cVl.cVt - SwitchButton.this.cVh) / (SwitchButton.this.cVi - SwitchButton.this.cVh);
                SwitchButton.this.cVl.radius = SwitchButton.this.mRadius * f3;
                SwitchButton.this.cVl.cVu = ((Integer) SwitchButton.this.mArgbEvaluator.evaluate(f3, Integer.valueOf(SwitchButton.this.cVe), Integer.valueOf(SwitchButton.this.cVf))).intValue();
                SwitchButton.this.cVl.cVv = ((Integer) SwitchButton.this.mArgbEvaluator.evaluate(f3, Integer.valueOf(SwitchButton.this.cVk), Integer.valueOf(SwitchButton.this.cVj))).intValue();
                SwitchButton.this.postInvalidate();
            }
        };
        init(context, attributeSet);
    }

    public SwitchButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cCW = new RectF();
        this.cVp = false;
        this.cVq = 0L;
        this.mArgbEvaluator = new ArgbEvaluator();
        this.cIH = new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.mimikkoui.toolkit.widget.SwitchButton.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                float f = SwitchButton.this.isChecked() ? SwitchButton.this.cVi : SwitchButton.this.cVh;
                float f2 = SwitchButton.this.isChecked() ? SwitchButton.this.cVh : SwitchButton.this.cVi;
                SwitchButton.this.cVl.cVt = f2 + ((f - f2) * floatValue);
                float f3 = (SwitchButton.this.cVl.cVt - SwitchButton.this.cVh) / (SwitchButton.this.cVi - SwitchButton.this.cVh);
                SwitchButton.this.cVl.radius = SwitchButton.this.mRadius * f3;
                SwitchButton.this.cVl.cVu = ((Integer) SwitchButton.this.mArgbEvaluator.evaluate(f3, Integer.valueOf(SwitchButton.this.cVe), Integer.valueOf(SwitchButton.this.cVf))).intValue();
                SwitchButton.this.cVl.cVv = ((Integer) SwitchButton.this.mArgbEvaluator.evaluate(f3, Integer.valueOf(SwitchButton.this.cVk), Integer.valueOf(SwitchButton.this.cVj))).intValue();
                SwitchButton.this.postInvalidate();
            }
        };
        init(context, attributeSet);
    }

    @TargetApi(21)
    public SwitchButton(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        this.cCW = new RectF();
        this.cVp = false;
        this.cVq = 0L;
        this.mArgbEvaluator = new ArgbEvaluator();
        this.cIH = new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.mimikkoui.toolkit.widget.SwitchButton.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                float f = SwitchButton.this.isChecked() ? SwitchButton.this.cVi : SwitchButton.this.cVh;
                float f2 = SwitchButton.this.isChecked() ? SwitchButton.this.cVh : SwitchButton.this.cVi;
                SwitchButton.this.cVl.cVt = f2 + ((f - f2) * floatValue);
                float f3 = (SwitchButton.this.cVl.cVt - SwitchButton.this.cVh) / (SwitchButton.this.cVi - SwitchButton.this.cVh);
                SwitchButton.this.cVl.radius = SwitchButton.this.mRadius * f3;
                SwitchButton.this.cVl.cVu = ((Integer) SwitchButton.this.mArgbEvaluator.evaluate(f3, Integer.valueOf(SwitchButton.this.cVe), Integer.valueOf(SwitchButton.this.cVf))).intValue();
                SwitchButton.this.cVl.cVv = ((Integer) SwitchButton.this.mArgbEvaluator.evaluate(f3, Integer.valueOf(SwitchButton.this.cVk), Integer.valueOf(SwitchButton.this.cVj))).intValue();
                SwitchButton.this.postInvalidate();
            }
        };
        init(context, attributeSet);
    }

    @Override // android.view.View
    public final void setPadding(int i, int i2, int i3, int i4) {
        super.setPadding(0, 0, 0, 0);
    }

    private void init(Context context, AttributeSet attributeSet) {
        TypedArray obtainStyledAttributes = attributeSet != null ? context.obtainStyledAttributes(attributeSet, bfp.m.SwitchButton) : null;
        this.cUX = obtainStyledAttributes.getBoolean(bfp.m.SwitchButton_sb_shadow_effect, true);
        this.mShadowRadius = obtainStyledAttributes.getDimensionPixelOffset(bfp.m.SwitchButton_sb_shadow_radius, bs(2.5f));
        this.cUW = obtainStyledAttributes.getDimensionPixelOffset(bfp.m.SwitchButton_sb_shadow_offset, bs(1.5f));
        this.mShadowColor = obtainStyledAttributes.getColor(bfp.m.SwitchButton_sb_shadow_color, 0);
        this.cVf = obtainStyledAttributes.getColor(bfp.m.SwitchButton_sb_back_checked_color, getContext().getResources().getColor(bfp.e.switch_back_checked_color));
        this.cVe = obtainStyledAttributes.getColor(bfp.m.SwitchButton_sb_back_uncheck_color, getContext().getResources().getColor(bfp.e.switch_back_unchecked_color));
        this.cVj = obtainStyledAttributes.getColor(bfp.m.SwitchButton_sb_button_check_color, getContext().getResources().getColor(bfp.e.switch_button_checked_color));
        this.cVk = obtainStyledAttributes.getColor(bfp.m.SwitchButton_sb_button_uncheck_color, getContext().getResources().getColor(bfp.e.switch_button_unchecked_color));
        int i = obtainStyledAttributes.getInt(bfp.m.SwitchButton_sb_effect_duration, 300);
        this.cVn = obtainStyledAttributes.getBoolean(bfp.m.SwitchButton_sb_checked, false);
        this.cVo = obtainStyledAttributes.getBoolean(bfp.m.SwitchButton_sb_enable_Animate, true);
        if (obtainStyledAttributes != null) {
            obtainStyledAttributes.recycle();
        }
        this.RU = new Paint(1);
        this.cVg = new Paint(1);
        this.cVl = new b();
        this.cVm = new b();
        this.yy = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.yy.setDuration(i);
        this.yy.setRepeatCount(0);
        this.yy.addUpdateListener(this.cIH);
        setPadding(0, 0, 0, 0);
        setLayerType(1, null);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int mode = View.MeasureSpec.getMode(i);
        int mode2 = View.MeasureSpec.getMode(i2);
        if (mode == 0 || mode == Integer.MIN_VALUE) {
            i = View.MeasureSpec.makeMeasureSpec(DEFAULT_WIDTH, 1073741824);
        }
        if (mode2 == 0 || mode2 == Integer.MIN_VALUE) {
            i2 = View.MeasureSpec.makeMeasureSpec(DEFAULT_HEIGHT, 1073741824);
        }
        super.onMeasure(i, i2);
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        float f = this.mShadowRadius + this.cUW;
        float f2 = i2;
        float f3 = 2.0f * f;
        this.cIK = f2 - f3;
        float f4 = i;
        this.cIJ = f4 - f3;
        this.mRadius = this.cIK * 0.5f;
        this.cUY = f;
        this.cUZ = f;
        this.cVa = f4 - f;
        this.cVb = f2 - f;
        this.cVc = (this.cUY + this.cVa) * 0.5f;
        this.cVd = (this.cUZ + this.cVb) * 0.5f;
        this.cVh = this.cUY + this.mRadius;
        this.cVi = this.cVa - this.mRadius;
        this.cVp = true;
        setViewState(isChecked());
        postInvalidate();
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        long currentTimeMillis = System.currentTimeMillis();
        switch (motionEvent.getAction()) {
            case 0:
                this.cVq = currentTimeMillis;
                break;
            case 1:
                if (currentTimeMillis - this.cVq <= 300 && (isClickable() || isEnabled())) {
                    toggle();
                    return true;
                }
                break;
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (!isEnabled()) {
            this.cVm.radius = this.mRadius;
            this.cVm.cVt = this.cVl.cVt;
            this.cVm.cVv = this.cVk;
            this.cVm.cVu = this.cVe;
        }
        setAlpha(isEnabled() ? 1.0f : 0.6f);
        a(canvas, isEnabled() ? this.cVl : this.cVm);
    }

    private void a(Canvas canvas, b bVar) {
        this.RU.setStyle(Paint.Style.FILL);
        this.RU.setColor(bVar.cVu);
        a(canvas, this.cUY, this.cUZ, this.cVa, this.cVb, this.mRadius, this.RU);
        a(canvas, bVar.cVt, this.cVd, bVar.cVv);
    }

    @Override // android.widget.Checkable
    public final void setChecked(boolean z) {
        if (z == isChecked()) {
            postInvalidate();
        } else {
            toggle();
        }
    }

    @Override // android.widget.Checkable
    public final boolean isChecked() {
        return this.cVn;
    }

    @Override // android.widget.Checkable
    public final void toggle() {
        bH(this.cVo);
    }

    public void setChecked(boolean z, boolean z2) {
        if (z == isChecked()) {
            postInvalidate();
        } else {
            bH(z2);
        }
    }

    private void bH(boolean z) {
        if (!this.cVp) {
            this.cVn = !this.cVn;
            postInvalidate();
            auo();
        } else {
            if (!z) {
                this.cVn = !this.cVn;
                setViewState(isChecked());
                postInvalidate();
                auo();
                return;
            }
            if (this.yy.isRunning()) {
                this.yy.cancel();
            }
            this.cVn = !this.cVn;
            auo();
            this.yy.start();
        }
    }

    private void a(Canvas canvas, float f, float f2, float f3, float f4, float f5, Paint paint) {
        if (Build.VERSION.SDK_INT >= 21) {
            canvas.drawRoundRect(f, f2, f3, f4, f5, f5, paint);
        } else {
            this.cCW.set(f, f2, f3, f4);
            canvas.drawRoundRect(this.cCW, f5, f5, paint);
        }
    }

    private void a(Canvas canvas, float f, float f2, int i) {
        if (this.cUX) {
            this.cVg.setShadowLayer(this.mShadowRadius, 0.0f, this.cUW, i - 1711276032);
        } else {
            this.cVg.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
        }
        this.cVg.setColor(i);
        canvas.drawCircle(f, f2, this.mRadius - br(2.0f), this.cVg);
    }

    private void auo() {
        if (this.cVr != null) {
            this.cVr.onCheckedChanged(this, isChecked());
        }
    }

    private void setViewState(boolean z) {
        this.cVl.radius = this.mRadius;
        this.cVl.cVu = z ? this.cVf : this.cVe;
        this.cVl.cVv = z ? this.cVj : this.cVk;
        this.cVl.cVt = z ? this.cVi : this.cVh;
    }

    public void setShadowEffect(boolean z) {
        if (this.cUX == z) {
            return;
        }
        this.cUX = z;
        postInvalidate();
    }

    public void setEnableAnimate(boolean z) {
        this.cVo = z;
    }

    public void setOnCheckedChangeListener(a aVar) {
        this.cVr = aVar;
    }

    public void setSwitchButtonColor(@ColorInt int i, @ColorInt int i2) {
        this.cVj = i;
        this.cVk = i2;
        setViewState(isChecked());
        postInvalidate();
    }

    public void setSwitchBackgroundColor(@ColorInt int i, @ColorInt int i2) {
        this.cVf = i;
        this.cVe = i2;
        setViewState(isChecked());
        postInvalidate();
    }

    private static class b {
        float cVt;
        int cVu;
        int cVv;
        float radius;

        b() {
        }
    }

    private static float br(float f) {
        return TypedValue.applyDimension(1, f, Resources.getSystem().getDisplayMetrics());
    }

    private static int bs(float f) {
        return (int) br(f);
    }
}
