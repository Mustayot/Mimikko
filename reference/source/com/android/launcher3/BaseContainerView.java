package com.android.launcher3;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.FrameLayout;
import com.android.launcher3.allapps.AllAppsContainerView;
import com.android.launcher3.ba;
import com.android.launcher3.k;

/* loaded from: classes.dex */
public abstract class BaseContainerView extends FrameLayout implements k.a {
    protected static final Rect rl = new Rect();
    private View mContent;
    protected Drawable rm;
    private View rn;
    protected com.android.launcher3.util.af ro;
    private final PointF rp;

    public abstract View getTouchDelegateTargetView();

    public BaseContainerView(Context context) {
        this(context, null);
    }

    public BaseContainerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public BaseContainerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.rp = new PointF(-1.0f, -1.0f);
        a(context, attributeSet, i);
    }

    protected void a(Context context, AttributeSet attributeSet, int i) {
        if (this instanceof AllAppsContainerView) {
            this.rm = new ColorDrawable();
            return;
        }
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ba.s.BaseContainerView, i, 0);
        this.rm = obtainStyledAttributes.getDrawable(ba.s.BaseContainerView_revealBackground);
        obtainStyledAttributes.recycle();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        Launcher.S(getContext()).gT().a((k.a) this);
        View touchDelegateTargetView = getTouchDelegateTargetView();
        if (touchDelegateTargetView != null) {
            this.ro = new com.android.launcher3.util.af(touchDelegateTargetView);
            ((View) touchDelegateTargetView.getParent()).setTouchDelegate(this.ro);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        Launcher.S(getContext()).gT().b(this);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.mContent = findViewById(ba.j.main_content);
        this.rn = findViewById(ba.j.reveal_view);
        gZ();
    }

    @Override // com.android.launcher3.k.a
    public void gY() {
        gZ();
    }

    private void gZ() {
        int i;
        k gT = Launcher.S(getContext()).gT();
        int[] il = gT.il();
        int i2 = 0;
        int i3 = il[0];
        int i4 = il[1];
        if (gT.ih()) {
            i = 0;
        } else {
            i3 += gT.vo;
            i4 += gT.vo;
            i2 = gT.vo;
            i = i2;
        }
        a(i3, i2, i4, i);
    }

    protected void a(int i, int i2, int i3, int i4) {
        this.rn.setBackground(new InsetDrawable(this.rm, i, i2, i3, i4));
        this.mContent.setBackground(new InsetDrawable(this.rm, i, i2, i3, i4));
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        a(z, i, i2, i3, i4);
    }

    protected void a(boolean z, int i, int i2, int i3, int i4) {
        View touchDelegateTargetView = getTouchDelegateTargetView();
        if (touchDelegateTargetView != null) {
            getRevealView().getBackground().getPadding(rl);
            this.ro.setBounds(touchDelegateTargetView.getLeft() - rl.left, touchDelegateTargetView.getTop() - rl.top, touchDelegateTargetView.getRight() + rl.right, touchDelegateTargetView.getBottom() + rl.bottom);
        }
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return f(motionEvent);
    }

    @Override // android.view.View
    @SuppressLint({"ClickableViewAccessibility"})
    public boolean onTouchEvent(MotionEvent motionEvent) {
        return f(motionEvent);
    }

    public void setRevealDrawableColor(int i) {
        ((ColorDrawable) this.rm).setColor(i);
    }

    public final View getContentView() {
        return this.mContent;
    }

    public final View getRevealView() {
        return this.rn;
    }

    private boolean f(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action != 3) {
            switch (action) {
                case 0:
                    float left = getTouchDelegateTargetView().getLeft();
                    if (motionEvent.getX() >= left && motionEvent.getX() <= r0.getWidth() + left) {
                        return false;
                    }
                    this.rp.set((int) motionEvent.getX(), (int) motionEvent.getY());
                    return false;
                case 1:
                    if (this.rp.x > -1.0f) {
                        if (PointF.length(motionEvent.getX() - this.rp.x, motionEvent.getY() - this.rp.y) < ViewConfiguration.get(getContext()).getScaledTouchSlop()) {
                            Launcher.S(getContext()).ac(true);
                            return true;
                        }
                    }
                    break;
                default:
                    return false;
            }
        }
        this.rp.set(-1.0f, -1.0f);
        return false;
    }
}
