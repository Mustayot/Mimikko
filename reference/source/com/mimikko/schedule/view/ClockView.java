package com.mimikko.schedule.view;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Xfermode;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.LinearInterpolator;
import com.mimikko.schedule.c;
import def.bgt;
import def.bja;
import java.util.Calendar;

/* loaded from: classes2.dex */
public class ClockView extends View {
    private static final int dei = 60000;
    private static final int dej = 360;
    private static final int dek = 60;
    private static final int del = 120;
    private static final int dem = 260;
    private static final int den = 6;
    private static final int deo = 3;
    private static final int dep = -1;
    private static final int deq = 2;
    private static final int der = 14;
    private static final int des = 1;
    private static final int det = -1;
    private static final int deu = 60;
    private static final String dev = "00:00";
    private static final int dew = -65536;
    private static final int dex = 6;
    private static final float[] dey = {1.0f, 1.1f, 1.21f, 1.32f, 1.452f, 1.551f, 1.6827f, 1.75f, 1.6827f, 1.551f, 1.452f, 1.32f, 1.21f, 1.1f, 1.0f};
    private static final float dez = 1.75f;
    private int deA;
    private int deB;
    private int deC;
    private int deD;
    private int deE;
    private int deF;
    private int deG;
    private int deH;
    private RectF deI;
    private Path deJ;
    private float deK;
    private int deL;
    private int deM;
    private int deN;
    private int deO;
    private int deP;
    private int deQ;
    private int deR;
    private int deS;
    private Rect deT;
    private String deU;
    private Xfermode deV;
    private ValueAnimator deW;
    private float deX;
    private float deY;
    private long deZ;
    private Calendar ed;
    private Paint mPaint;

    public ClockView(Context context) {
        this(context, null);
    }

    public ClockView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ClockView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, c.o.ClockView);
        this.deR = obtainStyledAttributes.getDimensionPixelSize(c.o.ClockView_timeTextSize, bgt.dip2px(getContext(), 60.0f));
        this.deS = obtainStyledAttributes.getColor(c.o.ClockView_timeTextSize, -1);
        this.deL = obtainStyledAttributes.getDimensionPixelSize(c.o.ClockView_pointRadius, bgt.dip2px(getContext(), 6.0f));
        this.deM = obtainStyledAttributes.getColor(c.o.ClockView_pointColor, bja.auY().getSkinThemeColor());
        this.deA = obtainStyledAttributes.getDimensionPixelSize(c.o.ClockView_timeScaleWidth, bgt.dip2px(getContext(), 2.0f));
        this.deB = obtainStyledAttributes.getDimensionPixelSize(c.o.ClockView_timeScaleHeight, bgt.dip2px(getContext(), 14.0f));
        this.deC = (int) (this.deB * 1.75f);
        this.deD = obtainStyledAttributes.getDimensionPixelSize(c.o.ClockView_timeScaleColor, bgt.dip2px(getContext(), -1.0f));
        obtainStyledAttributes.recycle();
        init();
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        float f = i > i2 ? i2 : i;
        this.deI.set(0.0f, 0.0f, f, f);
        this.deI.offset((i - r5) / 2, (i2 - r5) / 2);
        this.deF = (int) this.deI.centerX();
        this.deG = (int) this.deI.centerY();
        this.deP = (this.deF - this.deT.left) - (this.deT.width() / 2);
        this.deQ = (this.deG - this.deT.top) - (this.deT.height() / 2);
        this.deN = this.deF;
        this.deO = (int) (this.deI.top + this.deE + this.deC + (this.deL * 2));
        this.deH = (int) ((this.deI.width() / 2.0f) - this.deC);
        axl();
        this.deK = ((dey.length + 1) / 2.0f) * 3.0f;
    }

    private void axl() {
        Point point = new Point(this.deF, (this.deG - this.deH) - this.deB);
        this.deJ.moveTo(point.x, point.y);
        int length = dey.length;
        int i = 0;
        while (i < length) {
            float f = dey[i];
            i++;
            a(point, f, (float) Math.toRadians(i * 3));
            this.deJ.lineTo(point.x, point.y);
        }
        int i2 = this.deC - this.deB;
        RectF rectF = new RectF(this.deI);
        float f2 = i2;
        rectF.inset(f2, f2);
        this.deJ.arcTo(rectF, (length * 3) - 90, (120 - length) * 3);
    }

    private void a(Point point, float f, float f2) {
        float f3 = this.deH + this.deB;
        float f4 = this.deH + (this.deB * f);
        int i = this.deF;
        double d = f4;
        double d2 = f2;
        double sin = Math.sin(d2);
        Double.isNaN(d);
        int i2 = (this.deG - this.deH) - this.deB;
        double d3 = -f4;
        double cos = Math.cos(d2);
        Double.isNaN(d3);
        double d4 = d3 * cos;
        double d5 = f3;
        Double.isNaN(d5);
        point.set(i + ((int) (d * sin)), i2 + ((int) (d4 + d5)));
    }

    private void init() {
        this.deI = new RectF();
        this.deT = new Rect();
        this.mPaint = new Paint();
        this.mPaint.setAntiAlias(true);
        this.mPaint.setTextSize(this.deR);
        this.mPaint.getTextBounds(dev, 0, dev.length(), this.deT);
        this.mPaint.setStrokeWidth(this.deA);
        this.mPaint.setStrokeCap(Paint.Cap.ROUND);
        this.deV = new PorterDuffXfermode(PorterDuff.Mode.DST_OUT);
        this.deE = bgt.dip2px(getContext(), 1.0f);
        this.deJ = new Path();
        this.ed = Calendar.getInstance();
        this.deU = String.format("%02d:%02d", Integer.valueOf(this.ed.get(11)), Integer.valueOf(this.ed.get(12)));
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int mode = View.MeasureSpec.getMode(i);
        int mode2 = View.MeasureSpec.getMode(i2);
        if (mode != 1073741824) {
            i = View.MeasureSpec.makeMeasureSpec(bgt.dip2px(getContext(), 260.0f), 1073741824);
        }
        if (mode2 != 1073741824) {
            i2 = View.MeasureSpec.makeMeasureSpec(bgt.dip2px(getContext(), 260.0f), 1073741824);
        }
        setMeasuredDimension(i, i2);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int saveLayer = canvas.saveLayer(this.deI, this.mPaint, 31);
        this.mPaint.setColor(this.deD);
        float f = this.deE + this.deI.top;
        float f2 = this.deC + f;
        for (int i = 0; i < 120; i++) {
            canvas.drawLine(this.deF, f, this.deF, f2, this.mPaint);
            canvas.rotate(3.0f, this.deF, this.deG);
        }
        this.mPaint.setXfermode(this.deV);
        canvas.rotate(this.deX - this.deK, this.deF, this.deG);
        int saveLayer2 = canvas.saveLayer(this.deI, this.mPaint, 31);
        this.mPaint.setXfermode(null);
        canvas.drawOval(this.deI, this.mPaint);
        this.mPaint.setXfermode(this.deV);
        canvas.drawPath(this.deJ, this.mPaint);
        canvas.restoreToCount(saveLayer2);
        this.mPaint.setXfermode(null);
        this.mPaint.setColor(this.deM);
        canvas.rotate(this.deK, this.deF, this.deG);
        canvas.drawCircle(this.deN, this.deO, this.deL, this.mPaint);
        canvas.restoreToCount(saveLayer);
        s(canvas);
    }

    private void s(Canvas canvas) {
        long currentTimeMillis = System.currentTimeMillis();
        if (currentTimeMillis - this.deZ >= 60000) {
            this.deZ = currentTimeMillis;
            this.ed.setTimeInMillis(currentTimeMillis);
            this.deU = String.format("%02d:%02d", Integer.valueOf(this.ed.get(11)), Integer.valueOf(this.ed.get(12)));
        }
        this.mPaint.setColor(this.deS);
        canvas.drawText(this.deU, this.deP, this.deQ, this.mPaint);
    }

    public void axm() {
        bh();
        this.deW = ValueAnimator.ofFloat(0.0f, 360.0f);
        this.deW.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.schedule.view.-$$Lambda$ClockView$CD503KPIsAqCgQbiuIJIIawFXtU
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                ClockView.this.b(valueAnimator);
            }
        });
        this.deW.setDuration(60000L);
        this.deW.setInterpolator(new LinearInterpolator());
        this.deW.setRepeatCount(-1);
        this.deW.addListener(new AnimatorListenerAdapter() { // from class: com.mimikko.schedule.view.ClockView.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                super.onAnimationStart(animator);
                long currentTimeMillis = System.currentTimeMillis();
                Calendar calendar = Calendar.getInstance();
                calendar.setTimeInMillis(currentTimeMillis);
                calendar.set(13, 0);
                calendar.set(14, 0);
                ClockView.this.ed.setTimeInMillis(calendar.getTimeInMillis());
                ClockView.this.deU = String.format("%02d:%02d", Integer.valueOf(ClockView.this.ed.get(11)), Integer.valueOf(ClockView.this.ed.get(12)));
                ClockView.this.deY = (ClockView.this.ed.get(13) + (ClockView.this.ed.get(14) / 60000.0f)) * 6.0f;
                ClockView.this.deZ = (currentTimeMillis - (ClockView.this.ed.get(13) * ClockView.dei)) - ClockView.this.ed.get(14);
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                super.onAnimationRepeat(animator);
                Calendar calendar = Calendar.getInstance();
                calendar.setTimeInMillis(System.currentTimeMillis());
                calendar.set(13, 0);
                calendar.set(14, 0);
                ClockView.this.ed.setTimeInMillis(calendar.getTimeInMillis());
                ClockView.this.deU = String.format("%02d:%02d", Integer.valueOf(ClockView.this.ed.get(11)), Integer.valueOf(ClockView.this.ed.get(12)));
            }
        });
        this.deW.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(ValueAnimator valueAnimator) {
        this.deX = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        this.deX += this.deY;
        invalidate();
    }

    public void bh() {
        if (this.deW != null) {
            this.deW.removeAllUpdateListeners();
            this.deW.removeAllListeners();
            this.deW.cancel();
            this.deW = null;
        }
    }
}
