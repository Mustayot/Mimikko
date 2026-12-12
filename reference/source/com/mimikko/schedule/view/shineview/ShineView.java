package com.mimikko.schedule.view.shineview;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.View;
import android.view.ViewGroup;
import com.daasuu.ei.Ease;
import com.daasuu.ei.b;
import java.util.Random;

/* loaded from: classes2.dex */
public class ShineView extends View {
    private static final String TAG = "ShineView";
    private static int[] dfk = new int[10];
    private int dfA;
    private int dfB;
    private float dfC;
    private boolean dfD;
    private Paint dfE;
    private Paint dfF;
    private float dfG;
    private com.mimikko.schedule.view.shineview.a dfl;
    private ValueAnimator dfm;
    private int dfn;
    private int dfo;
    private float dfp;
    private float dfq;
    private long dfr;
    private long dfs;
    private float dft;
    private int dfu;
    private int dfv;
    private boolean dfw;
    private boolean dfx;
    private RectF dfy;
    private int dfz;
    private Paint paint;
    private Random random;
    private RectF rectF;
    private float value;

    public ShineView(Context context) {
        super(context);
        this.dfn = 10;
        this.dfu = dfk[0];
        this.dfv = dfk[1];
        this.dfw = false;
        this.dfx = false;
        this.rectF = new RectF();
        this.dfy = new RectF();
        this.random = new Random();
        this.dfC = 0.0f;
        this.dfD = false;
        this.dfG = 0.2f;
    }

    public ShineView(Context context, a aVar) {
        super(context);
        this.dfn = 10;
        this.dfu = dfk[0];
        this.dfv = dfk[1];
        this.dfw = false;
        this.dfx = false;
        this.rectF = new RectF();
        this.dfy = new RectF();
        this.random = new Random();
        this.dfC = 0.0f;
        this.dfD = false;
        this.dfG = 0.2f;
        a(aVar);
        this.dfl = new com.mimikko.schedule.view.shineview.a(this.dfr, this.dft, this.dfs / 2);
        ValueAnimator.setFrameDelay(25L);
        this.paint = new Paint(1);
        this.paint.setColor(this.dfv);
        this.paint.setStrokeWidth(20.0f);
        this.paint.setStyle(Paint.Style.STROKE);
        this.paint.setStrokeCap(Paint.Cap.ROUND);
        this.dfE = new Paint(1);
        this.dfE.setColor(this.dfv);
        this.dfE.setStyle(Paint.Style.STROKE);
        this.dfE.setStrokeWidth(20.0f);
        this.dfE.setStrokeCap(Paint.Cap.ROUND);
        this.dfF = new Paint(1);
        this.dfF.setColor(this.dfu);
        this.dfF.setStrokeWidth(10.0f);
        this.dfF.setStyle(Paint.Style.STROKE);
        this.dfF.setStrokeCap(Paint.Cap.ROUND);
        this.dfm = ValueAnimator.ofFloat(0.0f, 1.0f);
        ValueAnimator.setFrameDelay(25L);
        this.dfm.setDuration(this.dfs);
        this.dfm.setInterpolator(new b(Ease.QUART_OUT));
        this.dfm.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.schedule.view.shineview.-$$Lambda$ShineView$jEJ-EB1iz2ifcx2ugn7AF0rcCCs
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                ShineView.this.c(valueAnimator);
            }
        });
        this.dfm.addListener(new Animator.AnimatorListener() { // from class: com.mimikko.schedule.view.shineview.ShineView.1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                ShineView.this.dfC = 0.0f;
                ShineView.this.invalidate();
            }
        });
        this.dfl.addListener(new Animator.AnimatorListener() { // from class: com.mimikko.schedule.view.shineview.ShineView.2
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (ShineView.this.getParent() != null) {
                    ((ViewGroup) ShineView.this.getParent()).removeView(ShineView.this);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(ValueAnimator valueAnimator) {
        this.dfC = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        invalidate();
    }

    public void a(final int i, final int i2, final float f) {
        this.dfl.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.schedule.view.shineview.-$$Lambda$ShineView$U-oAO-8NVv-qaehNRyPiP_rvRFs
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                ShineView.this.a(f, i, i2, valueAnimator);
            }
        });
        this.dfl.a(this, i, i2);
        this.dfm.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(float f, int i, int i2, ValueAnimator valueAnimator) {
        this.value = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        this.paint.setStrokeWidth((this.dft - this.value) * f);
        this.dfF.setStrokeWidth((f / 3.0f) * 2.0f * (this.dft - this.value));
        float f2 = i;
        float f3 = i2;
        this.rectF.set(f2 - (this.value * f), f3 - (this.value * f), (this.value * f) + f2, (this.value * f) + f3);
        this.dfy.set(f2 - ((this.dfG + f) * this.value), f3 - ((this.dfG + f) * this.value), f2 + ((this.dfG + f) * this.value), f3 + ((f + this.dfG) * this.value));
        invalidate();
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        for (int i = 0; i < this.dfo; i++) {
            if (this.dfw) {
                this.paint.setColor(dfk[Math.abs((this.dfn / 2) - i) >= this.dfn ? this.dfn - 1 : Math.abs((this.dfn / 2) - i)]);
            }
            canvas.drawArc(this.rectF, ((360.0f / this.dfo) * i) + 1.0f + ((this.value - 1.0f) * this.dfq), 0.1f, false, a(this.paint));
        }
        for (int i2 = 0; i2 < this.dfo; i2++) {
            if (this.dfw) {
                this.paint.setColor(dfk[Math.abs((this.dfn / 2) - i2) >= this.dfn ? this.dfn - 1 : Math.abs((this.dfn / 2) - i2)]);
            }
            canvas.drawArc(this.dfy, ((((360.0f / this.dfo) * i2) + 1.0f) - this.dfp) + ((this.value - 1.0f) * this.dfq), 0.1f, false, a(this.dfF));
        }
        if (this.dfC != 0.0f) {
            this.dfE.setStrokeWidth((this.dfB / 2) * (0.5f - Math.abs(this.dfC - 0.5f)));
        } else {
            this.dfE.setStrokeWidth(0.0f);
        }
        canvas.drawCircle(this.dfz, this.dfA, this.dfB * this.dfC, this.dfE);
        if (this.dfl == null || this.dfD) {
            return;
        }
        this.dfD = true;
        a(this.dfz, this.dfA, this.dfB);
    }

    private Paint a(Paint paint) {
        if (this.dfx) {
            paint.setColor(dfk[this.random.nextInt(this.dfn - 1)]);
        }
        return paint;
    }

    private void a(a aVar) {
        this.dfo = aVar.dfo;
        this.dfq = aVar.dfI;
        this.dfp = aVar.dfJ;
        this.dfx = aVar.dfx;
        this.dfw = aVar.dfw;
        this.dft = aVar.dft;
        this.dfr = aVar.dfr;
        this.dfs = aVar.dfs;
        this.dfu = aVar.dfu;
        this.dfv = aVar.dfv;
        this.dfB = aVar.dfB;
        this.dfz = aVar.dfz;
        this.dfA = aVar.dfA;
        if (this.dfu == 0) {
            this.dfu = dfk[6];
        }
    }

    public static class a {
        public boolean dfw = false;
        public long dfr = com.mimikko.mimikkoui.servant_board_feature.widgets.b.cLm;
        public int dfv = -1;
        public long dfs = 300;
        public boolean dfx = false;
        public int dfo = 7;
        public float dfI = 20.0f;
        public float dft = 1.5f;
        public float dfJ = 20.0f;
        public int dfu = -1;
        public int dfB = 0;
        public int dfz = 0;
        public int dfA = 0;

        public a() {
            ShineView.dfk[0] = Color.parseColor("#FFFF99");
            ShineView.dfk[1] = Color.parseColor("#FFCCCC");
            ShineView.dfk[2] = Color.parseColor("#996699");
            ShineView.dfk[3] = Color.parseColor("#FF6666");
            ShineView.dfk[4] = Color.parseColor("#FFFF66");
            ShineView.dfk[5] = Color.parseColor("#F44336");
            ShineView.dfk[6] = Color.parseColor("#666666");
            ShineView.dfk[7] = Color.parseColor("#CCCC00");
            ShineView.dfk[8] = Color.parseColor("#666666");
            ShineView.dfk[9] = Color.parseColor("#999933");
        }
    }
}
