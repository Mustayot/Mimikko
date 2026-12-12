package com.android.launcher3.dragndrop;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.android.launcher3.AbstractFloatingView;
import com.android.launcher3.AppWidgetResizeFrame;
import com.android.launcher3.CellLayout;
import com.android.launcher3.DropTargetBar;
import com.android.launcher3.ExtendedEditText;
import com.android.launcher3.InsettableFrameLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.LauncherAppWidgetHostView;
import com.android.launcher3.ShortcutAndWidgetContainer;
import com.android.launcher3.ay;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.folder.Folder;
import com.android.launcher3.folder.FolderIcon;
import com.android.launcher3.util.ae;
import com.android.launcher3.widget.WidgetsBottomSheet;
import def.ha;
import def.hd;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class DragLayer extends InsettableFrameLayout {
    public static final int Vc = 0;
    public static final int Vd = 2;
    private com.android.launcher3.allapps.d Ac;
    private final int[] Ve;
    private AppWidgetResizeFrame Vf;
    private ValueAnimator Vg;
    private final TimeInterpolator Vh;
    DragView Vi;
    int Vj;
    private boolean Vk;
    private final Rect Vl;
    private final Rect Vm;
    private a Vn;
    private int Vo;
    private int Vp;
    private final Rect Vq;
    private final ha Vr;
    private ay Vs;
    private com.mimikko.mimikkoui.launcher3.customization.gesture.core.a Vt;
    private ae Vu;
    View mAnchorView;
    private final boolean mIsRtl;
    private Launcher pD;
    private float sz;
    b zS;

    public interface a {
        void kG();
    }

    @Override // android.view.View
    public boolean onHoverEvent(MotionEvent motionEvent) {
        return false;
    }

    public DragLayer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.Ve = new int[2];
        this.Vg = null;
        this.Vh = new DecelerateInterpolator(1.5f);
        this.Vi = null;
        this.Vj = 0;
        this.mAnchorView = null;
        this.Vk = false;
        this.Vl = new Rect();
        this.Vm = new Rect();
        this.Vp = -1;
        this.sz = 0.0f;
        this.Vq = new Rect();
        this.Vs = null;
        setMotionEventSplittingEnabled(false);
        setChildrenDrawingOrderEnabled(true);
        this.mIsRtl = bf.b(getResources());
        this.Vr = new ha(this);
    }

    public void setup(Launcher launcher, b bVar, com.android.launcher3.allapps.d dVar) {
        this.pD = launcher;
        this.zS = bVar;
        this.Ac = dVar;
        onAccessibilityStateChanged(((AccessibilityManager) this.pD.getSystemService("accessibility")).isEnabled());
    }

    public ha getFocusIndicatorHelper() {
        return this.Vr;
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        return this.zS.dispatchKeyEvent(keyEvent) || super.dispatchKeyEvent(keyEvent);
    }

    public void onAccessibilityStateChanged(boolean z) {
        if (bf.Jv) {
            this.Vs = z ? null : new ay(this.pD);
        } else {
            this.Vs = null;
        }
    }

    public boolean p(MotionEvent motionEvent) {
        return a(this.pD.jt().getPageIndicator(), motionEvent);
    }

    public boolean q(MotionEvent motionEvent) {
        return a(this.pD.ju(), motionEvent);
    }

    private boolean a(Folder folder, MotionEvent motionEvent) {
        return a((View) folder, motionEvent);
    }

    private boolean r(MotionEvent motionEvent) {
        return a(this.pD.jw(), motionEvent);
    }

    public boolean a(View view, MotionEvent motionEvent) {
        a(view, this.Vl);
        return this.Vl.contains((int) motionEvent.getX(), (int) motionEvent.getY());
    }

    private boolean a(MotionEvent motionEvent, boolean z) {
        AbstractFloatingView b = AbstractFloatingView.b(this.pD);
        if (b != null && z) {
            ExtendedEditText activeTextView = b.getActiveTextView();
            if (activeTextView != null) {
                if (!a(activeTextView, motionEvent)) {
                    activeTextView.iu();
                    return true;
                }
            } else if (!a(b, motionEvent)) {
                if (nK()) {
                    if (!r(motionEvent)) {
                        return true;
                    }
                } else {
                    this.pD.gV().c(hd.bp(b.getLogContainerType()));
                    b.close(true);
                    View extendedTouchView = b.getExtendedTouchView();
                    return extendedTouchView == null || !a(extendedTouchView, motionEvent);
                }
            }
        }
        return false;
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action == 0) {
            if (a(motionEvent, true)) {
                return true;
            }
        } else if (action == 1 || action == 3) {
            if (this.Vn != null) {
                this.Vn.kG();
            }
            this.Vn = null;
        }
        this.Vu = null;
        if (this.Vf != null && this.Vf.e(motionEvent)) {
            this.Vu = this.Vf;
            return true;
        }
        pu();
        if (this.zS.e(motionEvent)) {
            this.Vu = this.zS;
            return true;
        }
        if (this.Vt != null && this.Vt.e(motionEvent)) {
            this.Vu = this.Vt;
            return true;
        }
        WidgetsBottomSheet k = WidgetsBottomSheet.k(this.pD);
        if (k == null || !k.e(motionEvent)) {
            return false;
        }
        this.Vu = k;
        return true;
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptHoverEvent(MotionEvent motionEvent) {
        Folder g;
        if (this.pD != null && this.pD.jt() != null && (g = Folder.g(this.pD)) != null && ((AccessibilityManager) getContext().getSystemService("accessibility")).isTouchExplorationEnabled()) {
            int action = motionEvent.getAction();
            if (action == 7) {
                boolean z = a(g, motionEvent) || (nK() && r(motionEvent));
                if (!z && !this.Vk) {
                    aH(g.pX());
                    this.Vk = true;
                    return true;
                }
                if (!z) {
                    return true;
                }
                this.Vk = false;
            } else if (action == 9) {
                if (!(a(g, motionEvent) || (nK() && r(motionEvent)))) {
                    aH(g.pX());
                    this.Vk = true;
                    return true;
                }
                this.Vk = false;
            }
        }
        return false;
    }

    private void aH(boolean z) {
        bf.a(this, 8, getContext().getString(z ? ba.q.folder_tap_to_rename : ba.q.folder_tap_to_close));
    }

    private boolean nK() {
        if (!bf.Jv || this.pD.gU() == null) {
            return false;
        }
        return this.pD.gU().nK();
    }

    @Override // android.view.ViewGroup
    public boolean onRequestSendAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
        AbstractFloatingView b = AbstractFloatingView.b(this.pD);
        if (b == null) {
            return super.onRequestSendAccessibilityEvent(view, accessibilityEvent);
        }
        if (view == b) {
            return super.onRequestSendAccessibilityEvent(view, accessibilityEvent);
        }
        if (nK() && (view instanceof DropTargetBar)) {
            return super.onRequestSendAccessibilityEvent(view, accessibilityEvent);
        }
        return false;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void addChildrenForAccessibility(ArrayList<View> arrayList) {
        AbstractFloatingView b = AbstractFloatingView.b(this.pD);
        if (b != null) {
            arrayList.add(b);
            if (nK()) {
                arrayList.add(this.pD.jw());
                return;
            }
            return;
        }
        super.addChildrenForAccessibility(arrayList);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action == 0) {
            if (a(motionEvent, false)) {
                return true;
            }
        } else if (action == 1 || action == 3) {
            if (this.Vn != null) {
                this.Vn.kG();
            }
            this.Vn = null;
        }
        if (this.Vu != null) {
            return this.Vu.d(motionEvent);
        }
        return false;
    }

    public float a(View view, Rect rect) {
        this.Ve[0] = 0;
        this.Ve[1] = 0;
        float b = b(view, this.Ve);
        rect.set(this.Ve[0], this.Ve[1], (int) (this.Ve[0] + (view.getMeasuredWidth() * b)), (int) (this.Ve[1] + (view.getMeasuredHeight() * b)));
        return b;
    }

    public float a(View view, int[] iArr) {
        iArr[0] = 0;
        iArr[1] = 0;
        return b(view, iArr);
    }

    public float b(View view, int[] iArr) {
        return a(view, iArr, false);
    }

    public float a(View view, int[] iArr, boolean z) {
        return bf.a(view, this, iArr, z);
    }

    public void c(View view, int[] iArr) {
        bf.a(view, this, iArr);
    }

    public void b(View view, Rect rect) {
        int[] iArr = new int[2];
        getLocationInWindow(iArr);
        int i = iArr[0];
        int i2 = iArr[1];
        view.getLocationInWindow(iArr);
        int i3 = iArr[0] - i;
        int i4 = iArr[1] - i2;
        rect.set(i3, i4, view.getMeasuredWidth() + i3, view.getMeasuredHeight() + i4);
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchUnhandledMove(View view, int i) {
        return (AbstractFloatingView.b(this.pD) != null) || this.zS.dispatchUnhandledMove(view, i);
    }

    @Override // com.android.launcher3.InsettableFrameLayout, com.android.launcher3.w
    public void setInsets(Rect rect) {
        super.setInsets(rect);
    }

    @Override // com.android.launcher3.InsettableFrameLayout, android.widget.FrameLayout, android.view.ViewGroup
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new LayoutParams(getContext(), attributeSet);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.launcher3.InsettableFrameLayout
    /* renamed from: pt, reason: merged with bridge method [inline-methods] */
    public LayoutParams generateDefaultLayoutParams() {
        return new LayoutParams(-2, -2);
    }

    @Override // com.android.launcher3.InsettableFrameLayout, android.widget.FrameLayout, android.view.ViewGroup
    protected boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof LayoutParams;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.launcher3.InsettableFrameLayout, android.widget.FrameLayout, android.view.ViewGroup
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new LayoutParams(layoutParams);
    }

    public void setQuickMenuTransitionController(com.mimikko.mimikkoui.launcher3.customization.gesture.core.a aVar) {
        this.Vt = aVar;
    }

    public static class LayoutParams extends InsettableFrameLayout.LayoutParams {
        public boolean VK;
        public int x;
        public int y;

        public LayoutParams(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            this.VK = false;
        }

        public LayoutParams(int i, int i2) {
            super(i, i2);
            this.VK = false;
        }

        public LayoutParams(ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.VK = false;
        }

        public void setWidth(int i) {
            this.width = i;
        }

        public int getWidth() {
            return this.width;
        }

        public void setHeight(int i) {
            this.height = i;
        }

        public int getHeight() {
            return this.height;
        }

        public void setX(int i) {
            this.x = i;
        }

        public int getX() {
            return this.x;
        }

        public void setY(int i) {
            this.y = i;
        }

        public int getY() {
            return this.y;
        }
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        int childCount = getChildCount();
        for (int i5 = 0; i5 < childCount; i5++) {
            View childAt = getChildAt(i5);
            FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) childAt.getLayoutParams();
            if (layoutParams instanceof LayoutParams) {
                LayoutParams layoutParams2 = (LayoutParams) layoutParams;
                if (layoutParams2.VK) {
                    childAt.layout(layoutParams2.x, layoutParams2.y, layoutParams2.x + layoutParams2.width, layoutParams2.y + layoutParams2.height);
                }
            }
        }
    }

    public void pu() {
        if (this.Vf != null) {
            removeView(this.Vf);
            this.Vf = null;
        }
    }

    public void a(LauncherAppWidgetHostView launcherAppWidgetHostView, CellLayout cellLayout) {
        pu();
        this.Vf = (AppWidgetResizeFrame) LayoutInflater.from(this.pD).inflate(ba.m.app_widget_resize_frame, (ViewGroup) this, false);
        this.Vf.setupForWidget(launcherAppWidgetHostView, cellLayout, this);
        ((LayoutParams) this.Vf.getLayoutParams()).VK = true;
        addView(this.Vf);
        this.Vf.P(false);
    }

    public void a(DragView dragView, int[] iArr, float f, float f2, float f3, int i, Runnable runnable, int i2) {
        Rect rect = new Rect();
        b(dragView, rect);
        a(dragView, rect.left, rect.top, iArr[0], iArr[1], f, 1.0f, 1.0f, f2, f3, runnable, i, i2, (View) null);
    }

    public void a(DragView dragView, View view, Runnable runnable, View view2) {
        a(dragView, view, -1, runnable, view2);
    }

    public void a(DragView dragView, final View view, int i, final Runnable runnable, View view2) {
        int round;
        int round2;
        float f;
        int i2;
        ShortcutAndWidgetContainer shortcutAndWidgetContainer = (ShortcutAndWidgetContainer) view.getParent();
        CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) view.getLayoutParams();
        shortcutAndWidgetContainer.A(view);
        Rect rect = new Rect();
        b(dragView, rect);
        float scaleX = view.getScaleX();
        float f2 = 1.0f - scaleX;
        int[] iArr = {layoutParams.x + ((int) ((view.getMeasuredWidth() * f2) / 2.0f)), layoutParams.y + ((int) ((view.getMeasuredHeight() * f2) / 2.0f))};
        float b = b((View) view.getParent(), iArr) * scaleX;
        int i3 = iArr[0];
        int i4 = iArr[1];
        if (view instanceof TextView) {
            float intrinsicIconScaleFactor = b / dragView.getIntrinsicIconScaleFactor();
            round = (int) ((i4 + Math.round(((TextView) view).getPaddingTop() * intrinsicIconScaleFactor)) - ((dragView.getMeasuredHeight() * (1.0f - intrinsicIconScaleFactor)) / 2.0f));
            if (dragView.getDragVisualizeOffset() != null) {
                round -= Math.round(dragView.getDragVisualizeOffset().y * intrinsicIconScaleFactor);
            }
            i2 = i3 - ((dragView.getMeasuredWidth() - Math.round(b * view.getMeasuredWidth())) / 2);
            f = intrinsicIconScaleFactor;
        } else {
            if (view instanceof FolderIcon) {
                round = (int) (((int) ((i4 + Math.round((view.getPaddingTop() - dragView.getDragRegionTop()) * b)) - ((dragView.getBlurSizeOutline() * b) / 2.0f))) - (((1.0f - b) * dragView.getMeasuredHeight()) / 2.0f));
                round2 = i3 - ((dragView.getMeasuredWidth() - Math.round(view.getMeasuredWidth() * b)) / 2);
            } else {
                round = i4 - (Math.round((dragView.getHeight() - view.getMeasuredHeight()) * b) / 2);
                round2 = i3 - (Math.round((dragView.getMeasuredWidth() - view.getMeasuredWidth()) * b) / 2);
            }
            f = b;
            i2 = round2;
        }
        int i5 = rect.left;
        int i6 = rect.top;
        view.setVisibility(4);
        a(dragView, i5, i6, i2, round, 1.0f, 1.0f, 1.0f, f, f, new Runnable() { // from class: com.android.launcher3.dragndrop.DragLayer.1
            @Override // java.lang.Runnable
            public void run() {
                view.setVisibility(0);
                if (runnable != null) {
                    runnable.run();
                }
            }
        }, 0, i, view2);
    }

    public void a(DragView dragView, int i, int i2, int i3, int i4, float f, float f2, float f3, float f4, float f5, Runnable runnable, int i5, int i6, View view) {
        a(dragView, new Rect(i, i2, dragView.getMeasuredWidth() + i, dragView.getMeasuredHeight() + i2), new Rect(i3, i4, dragView.getMeasuredWidth() + i3, dragView.getMeasuredHeight() + i4), f, f2, f3, f4, f5, i6, (Interpolator) null, (Interpolator) null, runnable, i5, view);
    }

    public void a(final DragView dragView, final Rect rect, final Rect rect2, final float f, final float f2, final float f3, final float f4, final float f5, int i, final Interpolator interpolator, final Interpolator interpolator2, Runnable runnable, int i2, View view) {
        int i3;
        float hypot = (float) Math.hypot(rect2.left - rect.left, rect2.top - rect.top);
        Resources resources = getResources();
        float integer = resources.getInteger(ba.k.config_dropAnimMaxDist);
        if (i < 0) {
            int integer2 = resources.getInteger(ba.k.config_dropAnimMaxDuration);
            if (hypot < integer) {
                integer2 = (int) (integer2 * this.Vh.getInterpolation(hypot / integer));
            }
            i3 = Math.max(integer2, resources.getInteger(ba.k.config_dropAnimMinDuration));
        } else {
            i3 = i;
        }
        TimeInterpolator timeInterpolator = (interpolator2 == null || interpolator == null) ? this.Vh : null;
        final float alpha = dragView.getAlpha();
        final float scaleX = dragView.getScaleX();
        a(dragView, new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.launcher3.dragndrop.DragLayer.2
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                int measuredWidth = dragView.getMeasuredWidth();
                int measuredHeight = dragView.getMeasuredHeight();
                float interpolation = interpolator2 == null ? floatValue : interpolator2.getInterpolation(floatValue);
                float interpolation2 = interpolator == null ? floatValue : interpolator.getInterpolation(floatValue);
                float f6 = f2 * scaleX;
                float f7 = f3 * scaleX;
                float f8 = 1.0f - floatValue;
                float f9 = (f4 * floatValue) + (f6 * f8);
                float f10 = (f5 * floatValue) + (f8 * f7);
                float f11 = (f * interpolation) + (alpha * (1.0f - interpolation));
                float f12 = rect.left + (((f6 - 1.0f) * measuredWidth) / 2.0f);
                int round = (int) (rect.top + (((f7 - 1.0f) * measuredHeight) / 2.0f) + Math.round((rect2.top - r4) * interpolation2));
                int round2 = (((int) (f12 + Math.round((rect2.left - f12) * interpolation2))) - DragLayer.this.Vi.getScrollX()) + (DragLayer.this.mAnchorView == null ? 0 : (int) (DragLayer.this.mAnchorView.getScaleX() * (DragLayer.this.Vj - DragLayer.this.mAnchorView.getScrollX())));
                int scrollY = round - DragLayer.this.Vi.getScrollY();
                DragLayer.this.Vi.setTranslationX(round2);
                DragLayer.this.Vi.setTranslationY(scrollY);
                DragLayer.this.Vi.setScaleX(f9);
                DragLayer.this.Vi.setScaleY(f10);
                DragLayer.this.Vi.setAlpha(f11);
            }
        }, i3, timeInterpolator, runnable, i2, view);
    }

    public void a(DragView dragView, ValueAnimator.AnimatorUpdateListener animatorUpdateListener, int i, TimeInterpolator timeInterpolator, final Runnable runnable, final int i2, View view) {
        if (this.Vg != null) {
            this.Vg.cancel();
        }
        this.Vi = dragView;
        this.Vi.bh();
        this.Vi.requestLayout();
        if (view != null) {
            this.Vj = view.getScrollX();
        }
        this.mAnchorView = view;
        this.Vg = new ValueAnimator();
        this.Vg.setInterpolator(timeInterpolator);
        this.Vg.setDuration(i);
        this.Vg.setFloatValues(0.0f, 1.0f);
        this.Vg.addUpdateListener(animatorUpdateListener);
        this.Vg.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.dragndrop.DragLayer.3
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (runnable != null) {
                    runnable.run();
                }
                if (i2 != 0) {
                    return;
                }
                DragLayer.this.pv();
            }
        });
        this.Vg.start();
    }

    public void pv() {
        if (this.Vg != null) {
            this.Vg.cancel();
        }
        if (this.Vi != null) {
            this.zS.a(this.Vi);
        }
        this.Vi = null;
        invalidate();
    }

    public View getAnimatedView() {
        return this.Vi;
    }

    @Override // com.android.launcher3.InsettableFrameLayout, android.view.ViewGroup.OnHierarchyChangeListener
    public void onChildViewAdded(View view, View view2) {
        super.onChildViewAdded(view, view2);
        pw();
    }

    @Override // com.android.launcher3.InsettableFrameLayout, android.view.ViewGroup.OnHierarchyChangeListener
    public void onChildViewRemoved(View view, View view2) {
        pw();
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void bringChildToFront(View view) {
        super.bringChildToFront(view);
        pw();
    }

    private void pw() {
        this.Vo = -1;
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            if (getChildAt(i) instanceof DragView) {
                this.Vo = i;
            }
        }
        this.Vp = childCount;
    }

    @Override // android.view.ViewGroup
    protected int getChildDrawingOrder(int i, int i2) {
        if (this.Vp != i) {
            pw();
        }
        if (this.Vo == -1) {
            return i2;
        }
        if (i2 == i - 1) {
            return this.Vo;
        }
        return i2 < this.Vo ? i2 : i2 + 1;
    }

    public void px() {
        if (this.sz > 0.0f) {
            invalidate();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        if (this.sz > 0.0f) {
            this.pD.jt().nf();
        }
        this.Vr.draw(canvas);
        super.dispatchDraw(canvas);
    }

    public void setBackgroundAlpha(float f) {
        if (f != this.sz) {
            this.sz = f;
            invalidate();
        }
    }

    public float getBackgroundAlpha() {
        return this.sz;
    }

    @Override // android.view.ViewGroup
    protected boolean onRequestFocusInDescendants(int i, Rect rect) {
        AbstractFloatingView b = AbstractFloatingView.b(this.pD);
        if (b != null) {
            return b.requestFocus(i, rect);
        }
        return super.onRequestFocusInDescendants(i, rect);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void addFocusables(ArrayList<View> arrayList, int i, int i2) {
        AbstractFloatingView b = AbstractFloatingView.b(this.pD);
        if (b != null) {
            b.addFocusables(arrayList, i);
        } else {
            super.addFocusables(arrayList, i, i2);
        }
    }

    public void setTouchCompleteListener(a aVar) {
        this.Vn = aVar;
    }
}
