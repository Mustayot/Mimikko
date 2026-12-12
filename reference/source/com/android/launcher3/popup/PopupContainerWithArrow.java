package com.android.launcher3.popup;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.CornerPathEffect;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.drawable.ShapeDrawable;
import android.os.Handler;
import android.os.Looper;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Property;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.LinearLayout;
import com.android.launcher3.AbstractFloatingView;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.Launcher;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.aa;
import com.android.launcher3.accessibility.LauncherAccessibilityDelegate;
import com.android.launcher3.accessibility.g;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.dragndrop.DragLayer;
import com.android.launcher3.dragndrop.b;
import com.android.launcher3.dragndrop.d;
import com.android.launcher3.graphics.TriangleShape;
import com.android.launcher3.l;
import com.android.launcher3.m;
import com.android.launcher3.notification.NotificationItemView;
import com.android.launcher3.notification.c;
import com.android.launcher3.popup.PopupPopulator;
import com.android.launcher3.shortcuts.DeepShortcutView;
import com.android.launcher3.shortcuts.ShortcutsItemView;
import com.android.launcher3.util.ac;
import com.android.launcher3.util.u;
import def.azl;
import def.gn;
import def.go;
import def.gq;
import def.gs;
import def.hl;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
public class PopupContainerWithArrow extends AbstractFloatingView implements b.a, l {
    public static final int ahv = 1;
    public static final int ahw = 2;

    @Nullable
    private LauncherAccessibilityDelegate An;
    private final Rect Ro;
    private final Rect Rp;
    protected BubbleTextView ahA;
    private PointF ahB;
    private boolean ahC;
    protected boolean ahD;
    private View ahE;
    protected Animator ahF;
    private boolean ahG;
    private AnimatorSet ahH;
    private boolean ahI;
    private final int ahx;
    public ShortcutsItemView ahy;
    private NotificationItemView ahz;
    private int mGravity;
    private final boolean mIsRtl;
    private final Rect mTempRect;
    protected final Launcher pD;

    @Retention(RetentionPolicy.SOURCE)
    public @interface a {
    }

    @Override // com.android.launcher3.AbstractFloatingView
    protected boolean J(int i) {
        return (i & 2) != 0;
    }

    @Override // com.android.launcher3.l
    public float getIntrinsicIconScaleFactor() {
        return 1.0f;
    }

    @Override // com.android.launcher3.AbstractFloatingView
    public int getLogContainerType() {
        return 9;
    }

    @Override // com.android.launcher3.l
    public boolean ip() {
        return true;
    }

    @Override // com.android.launcher3.l
    public boolean iq() {
        return false;
    }

    public PopupContainerWithArrow(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mTempRect = new Rect();
        this.ahB = new PointF();
        this.Ro = new Rect();
        this.Rp = new Rect();
        this.ahI = false;
        this.pD = Launcher.S(context);
        this.ahx = getResources().getDimensionPixelSize(ba.g.deep_shortcuts_start_drag_threshold);
        if (bf.Jv) {
            this.An = new g(this.pD);
        }
        this.mIsRtl = bf.b(getResources());
    }

    public PopupContainerWithArrow(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public PopupContainerWithArrow(Context context) {
        this(context, null, 0);
    }

    @Override // android.view.View
    @Nullable
    public LauncherAccessibilityDelegate getAccessibilityDelegate() {
        return this.An;
    }

    public static PopupContainerWithArrow e(BubbleTextView bubbleTextView) {
        Launcher S = Launcher.S(bubbleTextView.getContext());
        if (h(S) != null) {
            bubbleTextView.clearFocus();
            return null;
        }
        aa aaVar = (aa) bubbleTextView.getTag();
        if (!com.android.launcher3.shortcuts.a.s(aaVar)) {
            return null;
        }
        com.android.launcher3.popup.a jf = S.jf();
        List<String> o = jf.o(aaVar);
        List<c> q = jf.q(aaVar);
        List<b> r = jf.r(aaVar);
        PopupContainerWithArrow popupContainerWithArrow = (PopupContainerWithArrow) S.getLayoutInflater().inflate(ba.m.popup_container, (ViewGroup) S.jq(), false);
        popupContainerWithArrow.setVisibility(4);
        S.jq().addView(popupContainerWithArrow);
        popupContainerWithArrow.a(bubbleTextView, o, q, r);
        return popupContainerWithArrow;
    }

    public void a(BubbleTextView bubbleTextView, List<String> list, List<c> list2, List<b> list3) {
        Resources resources = getResources();
        int dimensionPixelSize = resources.getDimensionPixelSize(ba.g.popup_arrow_width);
        int dimensionPixelSize2 = resources.getDimensionPixelSize(ba.g.popup_arrow_height);
        int dimensionPixelSize3 = resources.getDimensionPixelSize(ba.g.popup_arrow_vertical_offset);
        this.ahA = bubbleTextView;
        PopupPopulator.Item[] a2 = PopupPopulator.a(list, list2, list3);
        a(a2, list2.size());
        measure(0, 0);
        int i = dimensionPixelSize2 + dimensionPixelSize3;
        b(bubbleTextView, i);
        boolean z = this.ahD;
        if (z) {
            removeAllViews();
            this.ahz = null;
            this.ahy = null;
            a(PopupPopulator.a(a2), list2.size());
            measure(0, 0);
            b(bubbleTextView, i);
        }
        aa aaVar = (aa) bubbleTextView.getTag();
        List<DeepShortcutView> aM = this.ahy == null ? Collections.EMPTY_LIST : this.ahy.aM(z);
        List<View> aN = this.ahy == null ? Collections.EMPTY_LIST : this.ahy.aN(z);
        if (this.ahz != null) {
            si();
        }
        int size = aM.size() + aN.size();
        int size2 = list2.size();
        String valueOf = String.valueOf(!TextUtils.isEmpty(bubbleTextView.getContentDescription()) ? bubbleTextView.getContentDescription() : bubbleTextView.getText());
        if (size2 == 0) {
            setContentDescription(getContext().getString(ba.q.shortcuts_menu_description, Integer.valueOf(size), valueOf));
        } else {
            setContentDescription(getContext().getString(ba.q.shortcuts_menu_with_notifications_description, Integer.valueOf(size), Integer.valueOf(size2), valueOf));
        }
        this.ahE = d(resources.getDimensionPixelSize(sg() ? ba.g.popup_arrow_horizontal_offset_start : ba.g.popup_arrow_horizontal_offset_end), dimensionPixelSize3, dimensionPixelSize, dimensionPixelSize2);
        this.ahE.setPivotX(dimensionPixelSize / 2);
        this.ahE.setPivotY(this.ahD ? 0.0f : dimensionPixelSize2);
        measure(0, 0);
        animateOpen();
        this.pD.jC().a(this);
        this.ahA.Q(true);
        new Handler(LauncherModel.lf()).postAtFrontOfQueue(PopupPopulator.a(this.pD, aaVar, new Handler(Looper.getMainLooper()), this, list, aM, list2, this.ahz, list3, aN));
    }

    /* JADX WARN: Removed duplicated region for block: B:20:0x004c  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00ca  */
    /* JADX WARN: Removed duplicated region for block: B:54:0x0122  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x00b9  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void a(PopupPopulator.Item[] itemArr, int i) {
        boolean z;
        int i2;
        Resources resources = getResources();
        LayoutInflater layoutInflater = this.pD.getLayoutInflater();
        int length = itemArr.length;
        int i3 = 0;
        int i4 = 3;
        while (i3 < length) {
            PopupPopulator.Item item = itemArr[i3];
            PopupPopulator.Item item2 = i3 > 0 ? itemArr[i3 - 1] : null;
            PopupPopulator.Item item3 = i3 < length + (-1) ? itemArr[i3 + 1] : null;
            View inflate = layoutInflater.inflate(item.layoutId, (ViewGroup) this, false);
            boolean z2 = item2 != null && (item.isShortcut ^ item2.isShortcut);
            if (item3 != null) {
                if (item3.isShortcut ^ item.isShortcut) {
                    z = true;
                    if (item != PopupPopulator.Item.NOTIFICATION) {
                        this.ahz = (NotificationItemView) inflate;
                        boolean z3 = i > 1;
                        inflate.findViewById(ba.j.footer).getLayoutParams().height = resources.getDimensionPixelSize(z3 ? ba.g.notification_footer_height : ba.g.notification_empty_footer_height);
                        if (z3) {
                            this.ahz.findViewById(ba.j.divider).setVisibility(0);
                        }
                        if (z2) {
                            this.ahz.findViewById(ba.j.gutter_top).setVisibility(0);
                            i2 = 2;
                        } else {
                            i2 = 3;
                        }
                        if (z) {
                            i2 &= -3;
                            this.ahz.findViewById(ba.j.gutter_bottom).setVisibility(0);
                        }
                        this.ahz.setBackgroundWithCorners(ac.h(this.pD, ba.d.popupColorTertiary), i2);
                        if (this.An != null) {
                            this.ahz.getMainView().setAccessibilityDelegate(this.An);
                        }
                    } else if (item == PopupPopulator.Item.SHORTCUT && this.An != null) {
                        inflate.setAccessibilityDelegate(this.An);
                    }
                    if (!item.isShortcut) {
                        if (this.ahy == null) {
                            this.ahy = (ShortcutsItemView) layoutInflater.inflate(ba.m.shortcuts_item, (ViewGroup) this, false);
                            addView(this.ahy);
                            if (z2) {
                                i4 &= -2;
                            }
                        }
                        if (item != PopupPopulator.Item.SYSTEM_SHORTCUT_ICON && i > 0) {
                            int i5 = inflate.getLayoutParams().height;
                            inflate.getLayoutParams().height = resources.getDimensionPixelSize(ba.g.bg_popup_item_condensed_height);
                            if (inflate instanceof DeepShortcutView) {
                                float f = inflate.getLayoutParams().height / i5;
                                DeepShortcutView deepShortcutView = (DeepShortcutView) inflate;
                                deepShortcutView.getIconView().setScaleX(f);
                                deepShortcutView.getIconView().setScaleY(f);
                            }
                        }
                        this.ahy.a(inflate, item);
                        if (z) {
                            i4 &= -3;
                        }
                    } else {
                        addView(inflate);
                    }
                    i3++;
                }
            }
            z = false;
            if (item != PopupPopulator.Item.NOTIFICATION) {
            }
            if (!item.isShortcut) {
            }
            i3++;
        }
        this.ahy.setBackgroundWithCorners(ac.h(this.pD, ba.d.popupColorPrimary), i4);
        if (i > 0) {
            this.ahy.e(this.ahD, 2);
        }
    }

    protected PopupItemView bw(int i) {
        if (!this.ahD) {
            i++;
        }
        return (PopupItemView) getChildAt(i);
    }

    protected int getItemCount() {
        return getChildCount() - 1;
    }

    private void animateOpen() {
        setVisibility(0);
        this.pa = true;
        AnimatorSet kt = com.android.launcher3.ac.kt();
        long integer = getResources().getInteger(ba.k.config_popupOpenCloseDuration);
        AccelerateDecelerateInterpolator accelerateDecelerateInterpolator = new AccelerateDecelerateInterpolator();
        int i = 0;
        for (int i2 = 0; i2 < getItemCount(); i2++) {
            i += bw(i2).getMeasuredHeight();
        }
        Point bx = bx(i);
        int paddingTop = this.ahD ? getPaddingTop() : bx.y;
        float backgroundRadius = bw(0).getBackgroundRadius();
        this.Ro.set(bx.x, bx.y, bx.x, bx.y);
        this.Rp.set(0, paddingTop, getMeasuredWidth(), i + paddingTop);
        ValueAnimator b = bf.Jv ? new gq(backgroundRadius, backgroundRadius, this.Ro, this.Rp).b(this, false) : null;
        if (b != null) {
            b.setDuration(integer);
            b.setInterpolator(accelerateDecelerateInterpolator);
        }
        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(this, (Property<PopupContainerWithArrow, Float>) ALPHA, 0.0f, 1.0f);
        ofFloat.setDuration(integer);
        ofFloat.setInterpolator(accelerateDecelerateInterpolator);
        kt.play(ofFloat);
        this.ahE.setScaleX(0.0f);
        this.ahE.setScaleY(0.0f);
        ObjectAnimator duration = V(1.0f).setDuration(r3.getInteger(ba.k.config_popupArrowOpenDuration));
        kt.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.popup.PopupContainerWithArrow.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                PopupContainerWithArrow.this.ahF = null;
                bf.a(PopupContainerWithArrow.this, 32, PopupContainerWithArrow.this.getContext().getString(ba.q.action_deep_shortcut));
                azl.a(PopupContainerWithArrow.this, com.android.launcher3.popup.a.ahM);
            }
        });
        this.ahF = kt;
        if (b != null) {
            kt.playSequentially(b, duration);
        } else {
            kt.playSequentially(duration);
        }
        kt.start();
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        S(i, i3);
    }

    private void S(int i, int i2) {
        DragLayer jq = this.pD.jq();
        if (getTranslationX() + i < 0.0f || getTranslationX() + i2 > jq.getWidth()) {
            this.mGravity |= 1;
        }
        if (Gravity.isHorizontal(this.mGravity)) {
            setX((jq.getWidth() / 2) - (getMeasuredWidth() / 2));
        }
        if (Gravity.isVertical(this.mGravity)) {
            setY((jq.getHeight() / 2) - (getMeasuredHeight() / 2));
        }
    }

    private Point bx(int i) {
        int dimensionPixelSize = getResources().getDimensionPixelSize(this.ahC ^ this.mIsRtl ? ba.g.popup_arrow_horizontal_center_start : ba.g.popup_arrow_horizontal_center_end);
        if (!this.ahC) {
            dimensionPixelSize = getMeasuredWidth() - dimensionPixelSize;
        }
        int measuredHeight = ((getMeasuredHeight() - getPaddingTop()) - getPaddingBottom()) - i;
        int paddingTop = getPaddingTop();
        if (!this.ahD) {
            i = measuredHeight;
        }
        return new Point(dimensionPixelSize, paddingTop + i);
    }

    private void b(BubbleTextView bubbleTextView, int i) {
        int dimensionPixelSize;
        int height;
        int i2;
        int measuredWidth = getMeasuredWidth();
        int measuredHeight = getMeasuredHeight() + i;
        DragLayer jq = this.pD.jq();
        jq.a(bubbleTextView, this.mTempRect);
        Rect insets = jq.getInsets();
        int paddingLeft = this.mTempRect.left + bubbleTextView.getPaddingLeft();
        int paddingRight = (this.mTempRect.right - measuredWidth) - bubbleTextView.getPaddingRight();
        int i3 = (!((paddingLeft + measuredWidth) + insets.left < jq.getRight() - insets.right) || (this.mIsRtl && (paddingRight > jq.getLeft() + insets.left))) ? paddingRight : paddingLeft;
        this.ahC = i3 == paddingLeft;
        if (this.mIsRtl) {
            i3 -= jq.getWidth() - measuredWidth;
        }
        int width = (int) (((bubbleTextView.getWidth() - bubbleTextView.getTotalPaddingLeft()) - bubbleTextView.getTotalPaddingRight()) * bubbleTextView.getScaleX());
        Resources resources = getResources();
        if (sg()) {
            dimensionPixelSize = ((width / 2) - (resources.getDimensionPixelSize(ba.g.deep_shortcut_icon_size) / 2)) - resources.getDimensionPixelSize(ba.g.popup_padding_start);
        } else {
            dimensionPixelSize = ((width / 2) - (resources.getDimensionPixelSize(ba.g.deep_shortcut_drag_handle_size) / 2)) - resources.getDimensionPixelSize(ba.g.popup_padding_end);
        }
        if (!this.ahC) {
            dimensionPixelSize = -dimensionPixelSize;
        }
        int i4 = i3 + dimensionPixelSize;
        if (bubbleTextView.getIcon() != null) {
            height = bubbleTextView.getIcon().getBounds().height();
        } else {
            height = bubbleTextView.getHeight();
        }
        int paddingTop = (this.mTempRect.top + bubbleTextView.getPaddingTop()) - measuredHeight;
        this.ahD = paddingTop > jq.getTop() + insets.top;
        if (!this.ahD) {
            paddingTop = this.mTempRect.top + bubbleTextView.getPaddingTop() + height;
        }
        if (this.mIsRtl) {
            i2 = i4 + insets.right;
        } else {
            i2 = i4 - insets.left;
        }
        int i5 = paddingTop - insets.top;
        this.mGravity = 0;
        if (measuredHeight + i5 > jq.getBottom() - insets.bottom) {
            this.mGravity = 16;
            int i6 = (paddingLeft + width) - insets.left;
            int i7 = (paddingRight - width) - insets.left;
            if (!this.mIsRtl) {
                if (i6 + measuredWidth < jq.getRight()) {
                    this.ahC = true;
                    i2 = i6;
                } else {
                    this.ahC = false;
                    i2 = i7;
                }
            } else if (i7 > jq.getLeft()) {
                this.ahC = false;
                i2 = i7;
            } else {
                this.ahC = true;
                i2 = i6;
            }
            this.ahD = true;
        }
        if (i2 < 0) {
            this.ahI = true;
            i2 = (int) (((this.mTempRect.left + (bubbleTextView.getWidth() / 2)) - (measuredWidth / 2)) - getPaddingLeft());
        }
        setX(i2);
        setY(i5);
    }

    private boolean sg() {
        return (this.ahC && !this.mIsRtl) || (!this.ahC && this.mIsRtl);
    }

    private View d(int i, int i2, int i3, int i4) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(i3, i4);
        if (this.ahI) {
            layoutParams.gravity = 1;
            this.ahI = false;
        } else if (this.ahC) {
            layoutParams.leftMargin = i;
        } else {
            layoutParams.gravity = 5;
            layoutParams.rightMargin = i;
        }
        if (this.ahD) {
            layoutParams.topMargin = i2;
        } else {
            layoutParams.bottomMargin = i2;
        }
        View view = new View(getContext());
        if (Gravity.isVertical(this.mGravity)) {
            view.setVisibility(4);
        } else {
            ShapeDrawable shapeDrawable = new ShapeDrawable(TriangleShape.create(i3, i4, !this.ahD));
            Paint paint = shapeDrawable.getPaint();
            paint.setColor(ac.h(this.pD, ba.d.popupColorPrimary));
            paint.setPathEffect(new CornerPathEffect(getResources().getDimensionPixelSize(ba.g.popup_arrow_corner_radius)));
            view.setBackground(shapeDrawable);
            if (bf.Jv) {
                view.setElevation(getElevation());
            }
        }
        addView(view, this.ahD ? getChildCount() : 0, layoutParams);
        return view;
    }

    @Override // com.android.launcher3.AbstractFloatingView
    public View getExtendedTouchView() {
        return this.ahA;
    }

    public d.a sh() {
        return new d.a() { // from class: com.android.launcher3.popup.PopupContainerWithArrow.2
            @Override // com.android.launcher3.dragndrop.d.a
            public boolean d(double d) {
                return d > ((double) PopupContainerWithArrow.this.ahx);
            }

            @Override // com.android.launcher3.dragndrop.d.a
            public void i(m.a aVar) {
                if (PopupContainerWithArrow.this.ahD) {
                    PopupContainerWithArrow.this.ahA.setIconVisible(false);
                    PopupContainerWithArrow.this.ahA.setVisibility(0);
                } else {
                    PopupContainerWithArrow.this.ahA.setVisibility(4);
                }
            }

            @Override // com.android.launcher3.dragndrop.d.a
            public void a(m.a aVar, boolean z) {
                PopupContainerWithArrow.this.ahA.setIconVisible(true);
                if (z) {
                    PopupContainerWithArrow.this.ahA.setVisibility(4);
                    return;
                }
                PopupContainerWithArrow.this.pD.gV().R(PopupContainerWithArrow.this.ahA);
                if (PopupContainerWithArrow.this.ahD) {
                    return;
                }
                PopupContainerWithArrow.this.ahA.setVisibility(0);
                PopupContainerWithArrow.this.ahA.setTextVisibility(false);
            }
        };
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() != 0) {
            return Math.hypot((double) (this.ahB.x - motionEvent.getX()), (double) (this.ahB.y - motionEvent.getY())) > ((double) ViewConfiguration.get(getContext()).getScaledTouchSlop());
        }
        this.ahB.set(motionEvent.getX(), motionEvent.getY());
        return false;
    }

    public void d(Set<u> set) {
        if (set.contains(u.u((aa) this.ahA.getTag()))) {
            si();
        }
    }

    private void si() {
        gs p = this.pD.jf().p((aa) this.ahA.getTag());
        if (this.ahz == null || p == null) {
            return;
        }
        this.ahz.a(p.oH(), this.ahA.getBadgePalette());
    }

    public void f(Map<u, gs> map) {
        int i;
        if (this.ahz == null) {
            return;
        }
        gs gsVar = map.get(u.u((aa) this.ahA.getTag()));
        if (gsVar == null || gsVar.oG().size() == 0) {
            AnimatorSet kt = com.android.launcher3.ac.kt();
            if (this.ahy != null) {
                i = this.ahy.getHiddenShortcutsHeight();
                this.ahy.setBackgroundWithCorners(ac.h(this.pD, ba.d.popupColorPrimary), 3);
                kt.play(this.ahy.aO(this.ahD));
            } else {
                i = 0;
            }
            int integer = getResources().getInteger(ba.k.config_removeNotificationViewDuration);
            kt.play(i(this.ahz.getHeightMinusFooter(), i, integer));
            ObjectAnimator duration = ObjectAnimator.ofFloat(this.ahz, (Property<NotificationItemView, Float>) ALPHA, 0.0f).setDuration(integer);
            duration.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.popup.PopupContainerWithArrow.3
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    PopupContainerWithArrow.this.removeView(PopupContainerWithArrow.this.ahz);
                    PopupContainerWithArrow.this.ahz = null;
                    if (PopupContainerWithArrow.this.getItemCount() == 0) {
                        PopupContainerWithArrow.this.close(false);
                    }
                }
            });
            kt.play(duration);
            long integer2 = getResources().getInteger(ba.k.config_popupArrowOpenDuration);
            ObjectAnimator duration2 = V(0.0f).setDuration(integer2);
            duration2.setStartDelay(0L);
            ObjectAnimator duration3 = V(1.0f).setDuration(integer2);
            double d = integer;
            double d2 = integer2;
            Double.isNaN(d2);
            Double.isNaN(d);
            duration3.setStartDelay((long) (d - (d2 * 1.5d)));
            kt.playSequentially(duration2, duration3);
            kt.start();
            return;
        }
        this.ahz.o(c.q(gsVar.oG()));
    }

    @Override // com.android.launcher3.AbstractFloatingView
    protected void gE() {
        if (this.ahy != null) {
            this.ahy.f(this.ahA);
        }
    }

    private ObjectAnimator V(float f) {
        return com.android.launcher3.ac.a(this.ahE, new gn().P(f).oC());
    }

    public Animator T(int i, int i2) {
        return i(i, 0, i2);
    }

    public Animator i(int i, int i2, int i3) {
        if (this.ahH != null) {
            this.ahH.cancel();
        }
        final int i4 = this.ahD ? i - i2 : -i;
        this.ahH = com.android.launcher3.ac.kt();
        boolean z = i == this.ahz.getHeightMinusFooter();
        this.ahH.play(this.ahz.c(i, this.ahD && z));
        go goVar = new go(TRANSLATION_Y, Float.valueOf(0.0f));
        boolean z2 = false;
        for (int i5 = 0; i5 < getItemCount(); i5++) {
            PopupItemView bw = bw(i5);
            if (z2) {
                bw.setTranslationY(bw.getTranslationY() - i2);
            }
            if (bw != this.ahz || (this.ahD && !z)) {
                ObjectAnimator duration = ObjectAnimator.ofFloat(bw, (Property<PopupItemView, Float>) TRANSLATION_Y, bw.getTranslationY() + i4).setDuration(i3);
                duration.addListener(goVar);
                this.ahH.play(duration);
                if (bw == this.ahy) {
                    z2 = true;
                }
            }
        }
        if (this.ahD) {
            this.ahE.setTranslationY(this.ahE.getTranslationY() - i2);
        }
        this.ahH.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.popup.PopupContainerWithArrow.4
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (PopupContainerWithArrow.this.ahD) {
                    PopupContainerWithArrow.this.setTranslationY(PopupContainerWithArrow.this.getTranslationY() + i4);
                    PopupContainerWithArrow.this.ahE.setTranslationY(0.0f);
                }
                PopupContainerWithArrow.this.ahH = null;
            }
        });
        return this.ahH;
    }

    @Override // com.android.launcher3.l
    public void a(View view, m.a aVar, boolean z, boolean z2) {
        if (z2) {
            return;
        }
        aVar.wk.remove();
        this.pD.ac(true);
        this.pD.jw().hk();
    }

    @Override // com.android.launcher3.dragndrop.b.a
    public void a(m.a aVar, d dVar) {
        this.ahG = true;
        animateClose();
    }

    @Override // com.android.launcher3.dragndrop.b.a
    public void hk() {
        if (this.pa) {
            return;
        }
        if (this.ahF != null) {
            this.ahG = false;
        } else if (this.ahG) {
            sj();
        }
    }

    @Override // def.he.a
    public void a(View view, aa aaVar, hl.f fVar, hl.f fVar2) {
        fVar.ze = 5;
        fVar2.containerType = 9;
    }

    @Override // com.android.launcher3.AbstractFloatingView
    protected void M(boolean z) {
        if (z) {
            animateClose();
        } else {
            sj();
        }
    }

    protected void animateClose() {
        if (this.pa) {
            this.Rp.setEmpty();
            if (this.ahF != null) {
                if (bf.Jv) {
                    Outline outline = new Outline();
                    getOutlineProvider().getOutline(this, outline);
                    a(outline, this.Rp);
                }
                this.ahF.cancel();
            }
            this.pa = false;
            AnimatorSet kt = com.android.launcher3.ac.kt();
            long integer = getResources().getInteger(ba.k.config_popupOpenCloseDuration);
            AccelerateDecelerateInterpolator accelerateDecelerateInterpolator = new AccelerateDecelerateInterpolator();
            int i = 0;
            for (int i2 = 0; i2 < getItemCount(); i2++) {
                i += bw(i2).getMeasuredHeight();
            }
            Point bx = bx(i);
            int paddingTop = this.ahD ? getPaddingTop() : bx.y;
            float backgroundRadius = bw(0).getBackgroundRadius();
            this.Ro.set(bx.x, bx.y, bx.x, bx.y);
            if (this.Rp.isEmpty()) {
                this.Rp.set(0, paddingTop, getMeasuredWidth(), i + paddingTop);
            }
            ValueAnimator b = bf.Jv ? new gq(backgroundRadius, backgroundRadius, this.Ro, this.Rp).b(this, true) : null;
            if (b != null) {
                b.setDuration(integer);
                b.setInterpolator(accelerateDecelerateInterpolator);
                kt.play(b);
            }
            ObjectAnimator ofFloat = ObjectAnimator.ofFloat(this, (Property<PopupContainerWithArrow, Float>) ALPHA, 0.0f);
            ofFloat.setDuration(integer);
            ofFloat.setInterpolator(accelerateDecelerateInterpolator);
            kt.play(ofFloat);
            ObjectAnimator R = this.ahA.R(true);
            R.setDuration(integer);
            kt.play(R);
            kt.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.popup.PopupContainerWithArrow.5
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    PopupContainerWithArrow.this.ahF = null;
                    if (PopupContainerWithArrow.this.ahG) {
                        PopupContainerWithArrow.this.setVisibility(4);
                    } else {
                        PopupContainerWithArrow.this.sj();
                    }
                }
            });
            this.ahF = kt;
            kt.start();
            this.ahA.Q(false);
        }
    }

    protected void sj() {
        if (this.ahF != null) {
            this.ahF.cancel();
            this.ahF = null;
        }
        this.pa = false;
        this.ahG = false;
        this.ahA.setTextVisibility(this.ahA.he());
        this.ahA.Q(false);
        this.pD.jC().b(this);
        this.pD.jq().removeView(this);
    }

    public static PopupContainerWithArrow h(Launcher launcher) {
        return (PopupContainerWithArrow) a(launcher, 2);
    }

    public void a(Outline outline, Rect rect) {
        if (bf.Js) {
            outline.getRect(rect);
            return;
        }
        try {
            Object obj = outline.getClass().getField("mRect").get(outline);
            if (obj != null) {
                rect.set((Rect) obj);
            } else {
                rect.setEmpty();
            }
        } catch (IllegalAccessException | NoSuchFieldException unused) {
            rect.setEmpty();
        }
    }
}
