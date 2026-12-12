package com.android.launcher3.pageindicators;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.Handler;
import android.os.Looper;
import android.util.AttributeSet;
import android.util.Property;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.ImageView;
import com.android.launcher3.Launcher;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.dynamicui.b;
import com.android.launcher3.dynamicui.d;

/* loaded from: classes.dex */
public class PageIndicatorLineCaret extends PageIndicator {
    private static final String TAG = "PageIndicatorLine";
    public static final int agZ = 178;
    public static final int aha = 165;
    private static final int ahb = 0;
    private static final int ahc = 1;
    private static final int ahd = 2;
    private ValueAnimator[] ahe;
    private final Handler ahf;
    private boolean ahg;
    private int ahh;
    private int ahi;
    private float ahj;
    private int ahk;
    private int ahl;
    private Paint ahm;
    private final int ahn;
    private ImageView aho;
    private Runnable ahs;
    private Launcher pD;
    private static final int[] agW = new int[2];
    private static final int agX = ViewConfiguration.getScrollBarFadeDuration();
    private static final int agY = ViewConfiguration.getScrollDefaultDelay();
    private static final Property<PageIndicatorLineCaret, Integer> ahp = new Property<PageIndicatorLineCaret, Integer>(Integer.class, "paint_alpha") { // from class: com.android.launcher3.pageindicators.PageIndicatorLineCaret.1
        @Override // android.util.Property
        /* renamed from: e, reason: merged with bridge method [inline-methods] */
        public Integer get(PageIndicatorLineCaret pageIndicatorLineCaret) {
            return Integer.valueOf(pageIndicatorLineCaret.ahm.getAlpha());
        }

        @Override // android.util.Property
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void set(PageIndicatorLineCaret pageIndicatorLineCaret, Integer num) {
            pageIndicatorLineCaret.ahm.setAlpha(num.intValue());
            pageIndicatorLineCaret.invalidate();
        }
    };
    private static final Property<PageIndicatorLineCaret, Float> ahq = new Property<PageIndicatorLineCaret, Float>(Float.class, "num_pages") { // from class: com.android.launcher3.pageindicators.PageIndicatorLineCaret.2
        @Override // android.util.Property
        /* renamed from: f, reason: merged with bridge method [inline-methods] */
        public Float get(PageIndicatorLineCaret pageIndicatorLineCaret) {
            return Float.valueOf(pageIndicatorLineCaret.ahj);
        }

        @Override // android.util.Property
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void set(PageIndicatorLineCaret pageIndicatorLineCaret, Float f) {
            pageIndicatorLineCaret.ahj = f.floatValue();
            pageIndicatorLineCaret.invalidate();
        }
    };
    private static final Property<PageIndicatorLineCaret, Integer> ahr = new Property<PageIndicatorLineCaret, Integer>(Integer.class, "total_scroll") { // from class: com.android.launcher3.pageindicators.PageIndicatorLineCaret.3
        @Override // android.util.Property
        /* renamed from: e, reason: merged with bridge method [inline-methods] */
        public Integer get(PageIndicatorLineCaret pageIndicatorLineCaret) {
            return Integer.valueOf(pageIndicatorLineCaret.ahl);
        }

        @Override // android.util.Property
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void set(PageIndicatorLineCaret pageIndicatorLineCaret, Integer num) {
            pageIndicatorLineCaret.ahl = num.intValue();
            pageIndicatorLineCaret.invalidate();
        }
    };

    @Override // com.android.launcher3.pageindicators.PageIndicator
    public void a(b bVar) {
    }

    @Override // com.android.launcher3.pageindicators.PageIndicator
    public void setActiveMarker(int i) {
    }

    public PageIndicatorLineCaret(Context context) {
        this(context, null);
    }

    public PageIndicatorLineCaret(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public PageIndicatorLineCaret(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.ahe = new ValueAnimator[3];
        this.ahf = new Handler(Looper.getMainLooper());
        this.ahg = true;
        this.ahh = 0;
        this.ahs = new Runnable() { // from class: com.android.launcher3.pageindicators.PageIndicatorLineCaret.4
            @Override // java.lang.Runnable
            public void run() {
                PageIndicatorLineCaret.this.bt(0);
            }
        };
        Resources resources = context.getResources();
        this.ahm = new Paint();
        this.ahm.setAlpha(0);
        this.pD = Launcher.S(context);
        this.ahn = resources.getDimensionPixelSize(ba.g.dynamic_grid_page_indicator_line_height);
        setCaretDrawable(new a(context));
        boolean z = bf.Jv;
        int i2 = agZ;
        if (z) {
            boolean pQ = d.az(context).pQ();
            this.ahh = pQ ? aha : i2;
            this.ahm.setColor(pQ ? -16777216 : -1);
        } else {
            this.ahh = agZ;
            this.ahm.setColor(-1);
        }
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.aho = (ImageView) findViewById(ba.j.all_apps_handle);
        this.aho.setOnClickListener(this.pD);
        this.aho.setOnFocusChangeListener(this.pD.AF);
        this.pD.setAllAppsButton(this.aho);
    }

    @Override // android.view.View
    public void setAccessibilityDelegate(View.AccessibilityDelegate accessibilityDelegate) {
        this.aho.setAccessibilityDelegate(accessibilityDelegate);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.ahl == 0 || this.ahj == 0.0f) {
            return;
        }
        float b = bf.b(this.ahk / this.ahl, 0.0f, 1.0f);
        int width = (int) (canvas.getWidth() / this.ahj);
        canvas.drawRect((int) (b * (r1 - width)), canvas.getHeight() - this.ahn, width + r0, canvas.getHeight(), this.ahm);
    }

    @Override // android.view.View
    public void setContentDescription(CharSequence charSequence) {
        this.aho.setContentDescription(charSequence);
    }

    @Override // com.android.launcher3.pageindicators.PageIndicator
    public void setScroll(int i, int i2) {
        if (getAlpha() == 0.0f) {
            return;
        }
        bt(this.ahh);
        this.ahk = i;
        if (this.ahl == 0) {
            this.ahl = i2;
        } else if (this.ahl != i2) {
            bv(i2);
        } else {
            invalidate();
        }
        if (this.ahg) {
            sf();
        }
    }

    private void sf() {
        this.ahf.removeCallbacksAndMessages(null);
        this.ahf.postDelayed(this.ahs, agY);
    }

    @Override // com.android.launcher3.pageindicators.PageIndicator
    protected void sb() {
        if (Float.compare(this.agE, this.ahj) != 0) {
            bu(this.agE);
        }
    }

    @Override // com.android.launcher3.pageindicators.PageIndicator
    public void setShouldAutoHide(boolean z) {
        this.ahg = z;
        if (z && this.ahm.getAlpha() > 0) {
            sf();
        } else {
            if (z) {
                return;
            }
            this.ahf.removeCallbacksAndMessages(null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void bt(int i) {
        if (i == this.ahi) {
            return;
        }
        this.ahi = i;
        a(ObjectAnimator.ofInt(this, ahp, i), 0);
    }

    private void bu(int i) {
        a(ObjectAnimator.ofFloat(this, ahq, i), 1);
    }

    private void bv(int i) {
        a(ObjectAnimator.ofInt(this, ahr, i), 2);
    }

    private void a(ValueAnimator valueAnimator, final int i) {
        if (this.ahe[i] != null) {
            this.ahe[i].cancel();
        }
        this.ahe[i] = valueAnimator;
        this.ahe[i].addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.pageindicators.PageIndicatorLineCaret.5
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                PageIndicatorLineCaret.this.ahe[i] = null;
            }
        });
        this.ahe[i].setDuration(agX);
        this.ahe[i].start();
    }
}
