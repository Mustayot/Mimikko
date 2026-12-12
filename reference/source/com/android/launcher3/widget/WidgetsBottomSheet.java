package com.android.launcher3.widget;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Interpolator;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.android.launcher3.AbstractFloatingView;
import com.android.launcher3.Launcher;
import com.android.launcher3.aa;
import com.android.launcher3.ac;
import com.android.launcher3.ad;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.compat.p;
import com.android.launcher3.dragndrop.b;
import com.android.launcher3.graphics.GradientView;
import com.android.launcher3.m;
import com.android.launcher3.touch.SwipeDetector;
import com.android.launcher3.util.ae;
import com.android.launcher3.util.u;
import com.android.launcher3.w;
import def.gn;
import java.util.List;

/* loaded from: classes.dex */
public class WidgetsBottomSheet extends AbstractFloatingView implements View.OnClickListener, View.OnLongClickListener, b.a, SwipeDetector.b, ae, w {
    private Interpolator Pv;
    private SwipeDetector.c Pw;
    private SwipeDetector aga;
    private int apg;
    private int aph;
    private float api;
    private aa apj;
    private ObjectAnimator apk;
    private View apl;
    private Launcher pD;
    private Rect wg;

    @Override // com.android.launcher3.AbstractFloatingView
    protected boolean J(int i) {
        return (i & 4) != 0;
    }

    @Override // com.android.launcher3.touch.SwipeDetector.b
    public void aD(boolean z) {
    }

    @Override // com.android.launcher3.AbstractFloatingView
    public int getLogContainerType() {
        return 5;
    }

    @Override // com.android.launcher3.dragndrop.b.a
    public void hk() {
    }

    public WidgetsBottomSheet(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public WidgetsBottomSheet(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        setWillNotDraw(false);
        this.pD = Launcher.S(context);
        this.apk = ac.a(this, new PropertyValuesHolder[0]);
        this.Pv = p.oU();
        this.Pw = new SwipeDetector.c();
        this.wg = new Rect();
        this.aga = new SwipeDetector(context, this, SwipeDetector.ako);
        if (bf.Jv) {
            this.apl = (GradientView) this.pD.getLayoutInflater().inflate(ba.m.gradient_bg, (ViewGroup) this.pD.jq(), false);
        } else {
            this.apl = new View(context);
            this.apl.setBackgroundColor(-1728053248);
        }
    }

    @Override // android.widget.LinearLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        this.apg = 0;
        this.aph = getMeasuredHeight();
        this.api = this.aph - this.apg;
    }

    public void w(aa aaVar) {
        this.apj = aaVar;
        ((TextView) findViewById(ba.j.title)).setText(getContext().getString(ba.q.widgets_bottom_sheet_title, this.apj.title));
        gE();
        this.pD.jq().addView(this.apl);
        this.apl.setVisibility(0);
        this.pD.jq().addView(this);
        measure(0, 0);
        setTranslationY(this.aph);
        this.pa = false;
        aW(true);
    }

    @Override // com.android.launcher3.AbstractFloatingView
    protected void gE() {
        List<com.android.launcher3.model.p> a = this.pD.a(new u(this.apj.iQ().getPackageName(), this.apj.yl));
        ViewGroup viewGroup = (ViewGroup) findViewById(ba.j.widgets);
        ViewGroup viewGroup2 = (ViewGroup) viewGroup.findViewById(ba.j.widgets_cell_list);
        viewGroup2.removeAllViews();
        for (int i = 0; i < a.size(); i++) {
            WidgetCell f = f(viewGroup2);
            f.a(a.get(i), ad.T(this.pD).kz());
            f.pF();
            f.setVisibility(0);
            if (i < a.size() - 1) {
                e(viewGroup2);
            }
        }
        if (a.size() == 1) {
            ((LinearLayout.LayoutParams) viewGroup.getLayoutParams()).gravity = 1;
            return;
        }
        View inflate = LayoutInflater.from(getContext()).inflate(ba.m.widget_list_divider, viewGroup, false);
        inflate.getLayoutParams().width = bf.a(16.0f, getResources().getDisplayMetrics());
        viewGroup2.addView(inflate, 0);
    }

    private void e(ViewGroup viewGroup) {
        LayoutInflater.from(getContext()).inflate(ba.m.widget_list_divider, viewGroup, true);
    }

    private WidgetCell f(ViewGroup viewGroup) {
        WidgetCell widgetCell = (WidgetCell) LayoutInflater.from(getContext()).inflate(ba.m.widget_cell, viewGroup, false);
        widgetCell.setOnClickListener(this);
        widgetCell.setOnLongClickListener(this);
        widgetCell.setAnimatePreview(false);
        viewGroup.addView(widgetCell);
        return widgetCell;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.pD.js().tB();
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        this.pD.jC().a(this);
        return this.pD.js().U(view);
    }

    private void aW(boolean z) {
        if (this.pa || this.apk.isRunning()) {
            return;
        }
        this.pa = true;
        this.pD.gX().X(2, com.android.launcher3.util.ac.i(this.pD, ba.d.isMainColorDark) ? 2 : 1);
        if (z) {
            this.apk.setValues(new gn().M(this.apg).oC());
            this.apk.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.widget.WidgetsBottomSheet.1
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    WidgetsBottomSheet.this.aga.sA();
                }
            });
            this.apk.setInterpolator(this.Pv);
            this.apk.start();
            return;
        }
        setTranslationY(this.apg);
    }

    @Override // com.android.launcher3.AbstractFloatingView
    protected void M(boolean z) {
        if (!this.pa || this.apk.isRunning()) {
            return;
        }
        if (z) {
            this.apk.setValues(new gn().M(this.aph).oC());
            this.apk.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.widget.WidgetsBottomSheet.2
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    WidgetsBottomSheet.this.aga.sA();
                    WidgetsBottomSheet.this.tA();
                }
            });
            this.apk.setInterpolator(this.aga.sx() ? this.Pv : this.Pw);
            this.apk.start();
            return;
        }
        setTranslationY(this.aph);
        tA();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void tA() {
        this.pa = false;
        this.pD.jq().removeView(this.apl);
        this.pD.jq().removeView(this);
        this.pD.gX().X(2, 0);
    }

    public static WidgetsBottomSheet k(Launcher launcher) {
        return (WidgetsBottomSheet) a(launcher, 4);
    }

    @Override // com.android.launcher3.w
    public void setInsets(Rect rect) {
        int i = rect.left - this.wg.left;
        int i2 = rect.right - this.wg.right;
        int i3 = rect.bottom - this.wg.bottom;
        this.wg.set(rect);
        setPadding(getPaddingLeft() + i, getPaddingTop(), getPaddingRight() + i2, getPaddingBottom() + i3);
    }

    @Override // com.android.launcher3.touch.SwipeDetector.b
    public boolean j(float f, float f2) {
        setTranslationY(bf.b(f, this.apg, this.aph));
        return true;
    }

    @Override // android.view.View
    public void setTranslationY(float f) {
        super.setTranslationY(f);
        if (this.apl == null) {
            return;
        }
        float f2 = (this.aph - f) / this.api;
        boolean z = f2 <= 0.0f;
        if (this.apl instanceof GradientView) {
            ((GradientView) this.apl).setProgress(f2, z);
        }
    }

    @Override // com.android.launcher3.touch.SwipeDetector.b
    public void b(float f, boolean z) {
        if ((z && f > 0.0f) || getTranslationY() > this.api / 2.0f) {
            this.Pw.Y(f);
            this.apk.setDuration(SwipeDetector.p(f, (this.aph - getTranslationY()) / this.api));
            close(true);
        } else {
            this.pa = false;
            this.apk.setDuration(SwipeDetector.p(f, (getTranslationY() - this.apg) / this.api));
            aW(true);
        }
    }

    @Override // com.android.launcher3.util.ae
    public boolean d(MotionEvent motionEvent) {
        return this.aga.onTouchEvent(motionEvent);
    }

    @Override // com.android.launcher3.util.ae
    public boolean e(MotionEvent motionEvent) {
        this.aga.d(this.aga.sx() ? 2 : 0, false);
        this.aga.onTouchEvent(motionEvent);
        return this.aga.sw();
    }

    @Override // com.android.launcher3.dragndrop.b.a
    public void a(m.a aVar, com.android.launcher3.dragndrop.d dVar) {
        close(true);
    }
}
