package com.dd.processbutton.iml;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.support.v4.view.ViewCompat;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;
import com.dd.processbutton.ProcessButton;
import com.dd.processbutton.b;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;

/* loaded from: classes.dex */
public class ActionProcessButton extends ProcessButton {
    private a aRo;
    private Mode aRp;
    private int aRq;
    private int aRr;
    private int mColor1;
    private int mColor2;

    public enum Mode {
        PROGRESS,
        ENDLESS
    }

    public ActionProcessButton(Context context) {
        super(context);
        init(context);
    }

    public ActionProcessButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init(context);
    }

    public ActionProcessButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init(context);
    }

    private void init(Context context) {
        Resources resources = context.getResources();
        this.aRp = Mode.ENDLESS;
        this.mColor1 = resources.getColor(b.C0024b.holo_blue_bright);
        this.mColor2 = resources.getColor(b.C0024b.holo_green_light);
        this.aRq = resources.getColor(b.C0024b.holo_orange_light);
        this.aRr = resources.getColor(b.C0024b.holo_red_light);
    }

    public void setMode(Mode mode) {
        this.aRp = mode;
    }

    public void setColorScheme(int i, int i2, int i3, int i4) {
        this.mColor1 = i;
        this.mColor2 = i2;
        this.aRq = i3;
        this.aRr = i4;
    }

    @Override // com.dd.processbutton.ProcessButton
    public void l(Canvas canvas) {
        if (getBackground() != getNormalDrawable()) {
            setBackgroundDrawable(getNormalDrawable());
        }
        switch (this.aRp) {
            case ENDLESS:
                n(canvas);
                break;
            case PROGRESS:
                m(canvas);
                break;
        }
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        if (this.aRo != null) {
            GG();
        }
    }

    private void m(Canvas canvas) {
        double measuredHeight = getMeasuredHeight();
        double measuredHeight2 = getMeasuredHeight();
        Double.isNaN(measuredHeight2);
        Double.isNaN(measuredHeight);
        getProgressDrawable().setBounds(0, (int) (measuredHeight - (measuredHeight2 * 0.05d)), (int) (getMeasuredWidth() * (getProgress() / getMaxProgress())), getMeasuredHeight());
        getProgressDrawable().draw(canvas);
    }

    private void n(Canvas canvas) {
        if (this.aRo == null) {
            this.aRo = new a(this);
            GG();
            this.aRo.setColorScheme(this.mColor1, this.mColor2, this.aRq, this.aRr);
            this.aRo.start();
        }
        if (getProgress() > 0) {
            this.aRo.draw(canvas);
        }
    }

    private void GG() {
        double dimension = getDimension(b.c.layer_padding);
        double measuredHeight = getMeasuredHeight();
        Double.isNaN(measuredHeight);
        Double.isNaN(dimension);
        this.aRo.setBounds(0, (int) (measuredHeight - dimension), getMeasuredWidth(), getMeasuredHeight());
    }

    public static class a {
        private static final Interpolator aRA = new AccelerateDecelerateInterpolator();
        private static final int aRu = -1291845632;
        private static final int aRv = Integer.MIN_VALUE;
        private static final int aRw = 1291845632;
        private static final int aRx = 436207616;
        private static final int aRy = 2000;
        private static final int aRz = 1000;
        private float aRC;
        private long aRD;
        private View aRE;
        private boolean mRunning;
        private long mStartTime;
        private final Paint mPaint = new Paint();
        private final RectF aRB = new RectF();
        private Rect mBounds = new Rect();
        private int mColor1 = aRu;
        private int mColor2 = Integer.MIN_VALUE;
        private int aRq = aRw;
        private int aRr = aRx;

        public a(View view) {
            this.aRE = view;
        }

        void setColorScheme(int i, int i2, int i3, int i4) {
            this.mColor1 = i;
            this.mColor2 = i2;
            this.aRq = i3;
            this.aRr = i4;
        }

        void start() {
            if (this.mRunning) {
                return;
            }
            this.aRC = 0.0f;
            this.mStartTime = AnimationUtils.currentAnimationTimeMillis();
            this.mRunning = true;
            this.aRE.postInvalidate();
        }

        void draw(Canvas canvas) {
            float f;
            int width = this.mBounds.width();
            int height = this.mBounds.height();
            int i = width / 2;
            int i2 = height / 2;
            int save = canvas.save();
            canvas.clipRect(this.mBounds);
            if (this.mRunning || this.aRD > 0) {
                long currentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis();
                long j = (currentAnimationTimeMillis - this.mStartTime) % FloatBallView.cfW;
                long j2 = (currentAnimationTimeMillis - this.mStartTime) / FloatBallView.cfW;
                float f2 = j / 20.0f;
                boolean z = false;
                if (this.mRunning) {
                    f = f2;
                } else {
                    f = f2;
                    if (currentAnimationTimeMillis - this.aRD >= 1000) {
                        this.aRD = 0L;
                        return;
                    }
                    float f3 = (((currentAnimationTimeMillis - this.aRD) % 1000) / 10.0f) / 100.0f;
                    float f4 = i;
                    float interpolation = aRA.getInterpolation(f3) * f4;
                    this.aRB.set(f4 - interpolation, 0.0f, f4 + interpolation, height);
                    canvas.saveLayerAlpha(this.aRB, 0, 0);
                    z = true;
                }
                if (j2 == 0) {
                    canvas.drawColor(this.mColor1);
                } else if (f >= 0.0f && f < 25.0f) {
                    canvas.drawColor(this.aRr);
                } else if (f >= 25.0f && f < 50.0f) {
                    canvas.drawColor(this.mColor1);
                } else if (f >= 50.0f && f < 75.0f) {
                    canvas.drawColor(this.mColor2);
                } else {
                    canvas.drawColor(this.aRq);
                }
                if (f >= 0.0f && f <= 25.0f) {
                    a(canvas, i, i2, this.mColor1, ((f + 25.0f) * 2.0f) / 100.0f);
                }
                if (f >= 0.0f && f <= 50.0f) {
                    a(canvas, i, i2, this.mColor2, (f * 2.0f) / 100.0f);
                }
                if (f >= 25.0f && f <= 75.0f) {
                    a(canvas, i, i2, this.aRq, ((f - 25.0f) * 2.0f) / 100.0f);
                }
                if (f >= 50.0f && f <= 100.0f) {
                    a(canvas, i, i2, this.aRr, ((f - 50.0f) * 2.0f) / 100.0f);
                }
                if (f >= 75.0f && f <= 100.0f) {
                    a(canvas, i, i2, this.mColor1, ((f - 75.0f) * 2.0f) / 100.0f);
                }
                if (this.aRC > 0.0f && z) {
                    canvas.restoreToCount(save);
                    int save2 = canvas.save();
                    canvas.clipRect(this.mBounds);
                    b(canvas, i, i2);
                    save = save2;
                }
                ViewCompat.postInvalidateOnAnimation(this.aRE);
            } else if (this.aRC > 0.0f && this.aRC <= 1.0d) {
                b(canvas, i, i2);
            }
            canvas.restoreToCount(save);
        }

        private void b(Canvas canvas, int i, int i2) {
            this.mPaint.setColor(this.mColor1);
            float f = i;
            canvas.drawCircle(f, i2, this.aRC * f, this.mPaint);
        }

        private void a(Canvas canvas, float f, float f2, int i, float f3) {
            this.mPaint.setColor(i);
            canvas.save();
            canvas.translate(f, f2);
            float interpolation = aRA.getInterpolation(f3);
            canvas.scale(interpolation, interpolation);
            canvas.drawCircle(0.0f, 0.0f, f, this.mPaint);
            canvas.restore();
        }

        void setBounds(int i, int i2, int i3, int i4) {
            this.mBounds.left = i;
            this.mBounds.top = i2;
            this.mBounds.right = i3;
            this.mBounds.bottom = i4;
        }
    }
}
