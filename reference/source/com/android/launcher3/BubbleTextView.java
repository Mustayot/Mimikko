package com.android.launcher3;

import android.R;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.support.v4.graphics.ColorUtils;
import android.util.AttributeSet;
import android.util.Property;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewDebug;
import android.view.ViewParent;
import android.widget.TextView;
import com.android.launcher3.ba;
import com.android.launcher3.folder.FolderIcon;
import com.android.launcher3.graphics.DrawableFactory;
import com.android.launcher3.graphics.HolographicOutlineHelper;
import com.android.launcher3.graphics.IconPalette;
import com.android.launcher3.graphics.PreloadIconDrawable;
import com.android.launcher3.t;
import def.gs;
import def.gt;
import java.text.NumberFormat;

/* loaded from: classes.dex */
public class BubbleTextView extends TextView implements t.e {
    private static final int rr = 0;
    private static final int rs = 1;
    private static final int rt = 2;
    private Drawable mIcon;
    private final int mIconSize;

    @ViewDebug.ExportedProperty(category = "launcher")
    private int mTextColor;
    private final Launcher pD;
    private Bitmap rA;
    private final boolean rB;
    private final boolean rC;
    private boolean rD;
    private gs rE;
    private gt rF;
    private IconPalette rG;
    private float rH;
    private boolean rI;
    private Point rJ;
    private Rect rK;

    @ViewDebug.ExportedProperty(category = "launcher")
    private boolean rN;

    @ViewDebug.ExportedProperty(category = "launcher")
    private boolean rO;

    @ViewDebug.ExportedProperty(category = "launcher")
    private boolean rP;
    private t.d rQ;
    private final boolean rv;
    private final h rw;
    private final HolographicOutlineHelper rx;
    private final bd ry;
    private final float rz;
    private static final int[] ru = {R.attr.state_pressed};
    private static final Property<BubbleTextView, Float> rL = new Property<BubbleTextView, Float>(Float.TYPE, "badgeScale") { // from class: com.android.launcher3.BubbleTextView.1
        @Override // android.util.Property
        /* renamed from: c, reason: merged with bridge method [inline-methods] */
        public Float get(BubbleTextView bubbleTextView) {
            return Float.valueOf(bubbleTextView.rH);
        }

        @Override // android.util.Property
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void set(BubbleTextView bubbleTextView, Float f) {
            bubbleTextView.rH = f.floatValue();
            bubbleTextView.invalidate();
        }
    };
    public static final Property<BubbleTextView, Integer> rM = new Property<BubbleTextView, Integer>(Integer.class, "textAlpha") { // from class: com.android.launcher3.BubbleTextView.2
        @Override // android.util.Property
        /* renamed from: d, reason: merged with bridge method [inline-methods] */
        public Integer get(BubbleTextView bubbleTextView) {
            return Integer.valueOf(bubbleTextView.getTextAlpha());
        }

        @Override // android.util.Property
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void set(BubbleTextView bubbleTextView, Integer num) {
            bubbleTextView.setTextAlpha(num.intValue());
        }
    };

    public interface a {
        void setPressedIcon(BubbleTextView bubbleTextView, Bitmap bitmap);
    }

    public BubbleTextView(Context context) {
        this(context, null, 0);
    }

    public BubbleTextView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public BubbleTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.rD = true;
        this.rJ = new Point();
        this.rK = new Rect();
        this.rP = false;
        this.pD = Launcher.S(context);
        k gT = this.pD.gT();
        this.rz = ViewConfiguration.get(getContext()).getScaledTouchSlop();
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ba.s.BubbleTextView, i, 0);
        this.rC = obtainStyledAttributes.getBoolean(ba.s.BubbleTextView_layoutHorizontal, false);
        this.rB = obtainStyledAttributes.getBoolean(ba.s.BubbleTextView_deferShadowGeneration, false);
        int integer = obtainStyledAttributes.getInteger(ba.s.BubbleTextView_iconDisplay, 0);
        int i2 = gT.vy;
        if (integer == 0) {
            setTextSize(0, gT.vz);
            setCompoundDrawablePadding(gT.vA);
        } else if (integer == 1) {
            setTextSize(0, gT.wd);
            setCompoundDrawablePadding(gT.wb);
            i2 = gT.wa;
        } else if (integer == 2) {
            setTextSize(0, gT.vM);
            setCompoundDrawablePadding(gT.vN);
            i2 = gT.vL;
        }
        this.rv = obtainStyledAttributes.getBoolean(ba.s.BubbleTextView_centerVertically, false);
        this.mIconSize = obtainStyledAttributes.getDimensionPixelSize(ba.s.BubbleTextView_iconSizeOverride, i2);
        obtainStyledAttributes.recycle();
        this.rw = new h(this);
        this.ry = new bd(new bc(this), this);
        this.rx = HolographicOutlineHelper.getInstance(getContext());
        setAccessibilityDelegate(this.pD.gU());
    }

    public void a(bb bbVar) {
        a(bbVar, false);
    }

    public void a(bb bbVar, boolean z) {
        a(bbVar.zi, bbVar);
        setTag(bbVar);
        if (z || bbVar.ms()) {
            S(z);
        }
        a((aa) bbVar, false);
    }

    public void b(e eVar) {
        a(eVar.zi, eVar);
        super.setTag(eVar);
        hf();
        if (eVar instanceof az) {
            N(((az) eVar).level);
        }
        a((aa) eVar, false);
    }

    public void a(com.android.launcher3.model.l lVar) {
        a(lVar.zi, lVar);
        super.setTag(lVar);
        hf();
    }

    private void a(Bitmap bitmap, aa aaVar) {
        n newIcon = DrawableFactory.get(getContext()).newIcon(bitmap, aaVar);
        newIcon.setIsDisabled(aaVar.gK());
        setIcon(newIcon);
        setText(aaVar.title);
        if (aaVar.xC != null) {
            setContentDescription(aaVar.gK() ? getContext().getString(ba.q.disabled_app_label, aaVar.xC) : aaVar.xC);
        }
    }

    public void setLongPressTimeout(int i) {
        this.rw.setLongPressTimeout(i);
    }

    @Override // android.view.View
    public void setTag(Object obj) {
        if (obj != null) {
            LauncherModel.e((aa) obj);
        }
        super.setTag(obj);
    }

    @Override // android.view.View
    public void refreshDrawableState() {
        if (this.rO) {
            return;
        }
        super.refreshDrawableState();
    }

    @Override // android.widget.TextView, android.view.View
    protected int[] onCreateDrawableState(int i) {
        int[] onCreateDrawableState = super.onCreateDrawableState(i + 1);
        if (this.rN) {
            mergeDrawableStates(onCreateDrawableState, ru);
        }
        return onCreateDrawableState;
    }

    public Drawable getIcon() {
        return this.mIcon;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x005c, code lost:
    
        return r0;
     */
    @Override // android.widget.TextView, android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        boolean onTouchEvent = super.onTouchEvent(motionEvent);
        if (this.ry.l(motionEvent)) {
            this.rw.cancelLongPress();
            onTouchEvent = true;
        }
        switch (motionEvent.getAction()) {
            case 0:
                if (!this.rB && this.rA == null) {
                    this.rA = this.rx.createMediumDropShadow(this);
                }
                if (!this.ry.mv()) {
                    this.rw.hO();
                    break;
                }
                break;
            case 1:
            case 3:
                if (!isPressed()) {
                    this.rA = null;
                }
                this.rw.cancelLongPress();
                break;
            case 2:
                if (!bf.pointInView(this, motionEvent.getX(), motionEvent.getY(), this.rz)) {
                    this.rw.cancelLongPress();
                    break;
                }
                break;
        }
    }

    public void setStayPressed(boolean z) {
        this.rN = z;
        if (!z) {
            HolographicOutlineHelper.getInstance(getContext()).recycleShadowBitmap(this.rA);
            this.rA = null;
        } else if (this.rA == null) {
            this.rA = this.rx.createMediumDropShadow(this);
        }
        ViewParent parent = getParent();
        if (parent != null && (parent.getParent() instanceof a)) {
            ((a) parent.getParent()).setPressedIcon(this, this.rA);
        }
        refreshDrawableState();
    }

    void hc() {
        setPressed(false);
        setStayPressed(false);
    }

    @Override // android.widget.TextView, android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (!super.onKeyDown(i, keyEvent)) {
            return false;
        }
        if (this.rA != null) {
            return true;
        }
        this.rA = this.rx.createMediumDropShadow(this);
        return true;
    }

    @Override // android.widget.TextView, android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        this.rO = true;
        boolean onKeyUp = super.onKeyUp(i, keyEvent);
        this.rA = null;
        this.rO = false;
        refreshDrawableState();
        return onKeyUp;
    }

    protected void d(Canvas canvas) {
        super.onDraw(canvas);
    }

    @Override // android.widget.TextView, android.view.View
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        e(canvas);
    }

    protected void e(Canvas canvas) {
        if (this.rI) {
            return;
        }
        if (hd() || this.rH > 0.0f) {
            b(this.rK);
            this.rJ.set((getWidth() - this.mIconSize) / 2, getPaddingTop());
            canvas.translate(getScrollX(), getScrollY());
            this.rF.a(canvas, this.rG, this.rE, this.rK, this.rH, this.rJ);
            canvas.translate(-r0, -r1);
        }
    }

    public void Q(boolean z) {
        if (this.rI == z) {
            return;
        }
        this.rI = z;
        if (z) {
            invalidate();
        } else if (hd()) {
            ObjectAnimator.ofFloat(this, rL, 0.0f, 1.0f).start();
        }
    }

    private boolean hd() {
        return this.rE != null;
    }

    public void b(Rect rect) {
        int paddingTop = getPaddingTop();
        int width = (getWidth() - this.mIconSize) / 2;
        rect.set(width, paddingTop, this.mIconSize + width, this.mIconSize + paddingTop);
    }

    @Override // android.widget.TextView, android.view.View
    protected void onMeasure(int i, int i2) {
        if (this.rv) {
            Paint.FontMetrics fontMetrics = getPaint().getFontMetrics();
            setPadding(getPaddingLeft(), (View.MeasureSpec.getSize(i2) - ((this.mIconSize + getCompoundDrawablePadding()) + ((int) Math.ceil(fontMetrics.bottom - fontMetrics.top)))) / 2, getPaddingRight(), getPaddingBottom());
        }
        super.onMeasure(i, i2);
    }

    @Override // android.widget.TextView
    public void setTextColor(int i) {
        this.mTextColor = i;
        super.setTextColor(i);
    }

    @Override // android.widget.TextView
    public void setTextColor(ColorStateList colorStateList) {
        this.mTextColor = colorStateList.getDefaultColor();
        super.setTextColor(colorStateList);
    }

    public boolean he() {
        Object tag = getParent() instanceof FolderIcon ? ((View) getParent()).getTag() : getTag();
        aa aaVar = tag instanceof aa ? (aa) tag : null;
        return aaVar == null || aaVar.tH != -101;
    }

    public void setTextVisibility(boolean z) {
        if (z) {
            super.setTextColor(this.mTextColor);
        } else {
            setTextAlpha(0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setTextAlpha(int i) {
        super.setTextColor(ColorUtils.setAlphaComponent(this.mTextColor, i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getTextAlpha() {
        return Color.alpha(getCurrentTextColor());
    }

    public ObjectAnimator R(boolean z) {
        return ObjectAnimator.ofInt(this, rM, (he() && z) ? Color.alpha(this.mTextColor) : 0);
    }

    @Override // android.widget.TextView, android.view.View
    public void cancelLongPress() {
        super.cancelLongPress();
        this.rw.cancelLongPress();
    }

    public void S(boolean z) {
        int i;
        if (getTag() instanceof bb) {
            bb bbVar = (bb) getTag();
            if (bbVar.ms()) {
                i = bbVar.av(4) ? bbVar.mt() : 0;
            } else {
                i = 100;
            }
            PreloadIconDrawable N = N(i);
            if (N == null || !z) {
                return;
            }
            N.maybePerformFinishedAnimation();
        }
    }

    public PreloadIconDrawable N(int i) {
        String string;
        if (!(getTag() instanceof ab)) {
            return null;
        }
        ab abVar = (ab) getTag();
        if (i > 0) {
            Context context = getContext();
            int i2 = ba.q.app_downloading_title;
            NumberFormat percentInstance = NumberFormat.getPercentInstance();
            double d = i;
            Double.isNaN(d);
            string = context.getString(i2, abVar.title, percentInstance.format(d * 0.01d));
        } else {
            string = getContext().getString(ba.q.app_waiting_download_title, abVar.title);
        }
        setContentDescription(string);
        if (this.mIcon == null) {
            return null;
        }
        if (this.mIcon instanceof PreloadIconDrawable) {
            PreloadIconDrawable preloadIconDrawable = (PreloadIconDrawable) this.mIcon;
            preloadIconDrawable.setLevel(i);
            return preloadIconDrawable;
        }
        PreloadIconDrawable newPendingIcon = DrawableFactory.get(getContext()).newPendingIcon(abVar.zi, getContext());
        newPendingIcon.setLevel(i);
        setIcon(newPendingIcon);
        return newPendingIcon;
    }

    public void a(aa aaVar, boolean z) {
        if (this.mIcon instanceof n) {
            boolean z2 = this.rE != null;
            this.rE = this.pD.jf().p(aaVar);
            boolean z3 = this.rE != null;
            float f = z3 ? 1.0f : 0.0f;
            this.rF = this.pD.gT().rF;
            if (z2 || z3) {
                this.rG = IconPalette.getBadgePalette(getResources());
                if (this.rG == null) {
                    this.rG = ((n) this.mIcon).getIconPalette();
                }
                if (z && (z3 ^ z2) && isShown()) {
                    ObjectAnimator.ofFloat(this, rL, f).start();
                } else {
                    this.rH = f;
                    invalidate();
                }
            }
        }
    }

    public IconPalette getBadgePalette() {
        return this.rG;
    }

    private void setIcon(Drawable drawable) {
        this.mIcon = drawable;
        this.mIcon.setBounds(0, 0, this.mIconSize, this.mIconSize);
        if (this.rD) {
            b(this.mIcon);
        }
    }

    public void setIconVisible(boolean z) {
        this.rD = z;
        this.rP = true;
        Drawable drawable = this.mIcon;
        if (!z) {
            drawable = new ColorDrawable(0);
            drawable.setBounds(0, 0, this.mIconSize, this.mIconSize);
        }
        b(drawable);
        this.rP = false;
    }

    protected void b(Drawable drawable) {
        if (this.rC) {
            setCompoundDrawablesRelative(drawable, null, null, null);
        } else {
            setCompoundDrawables(null, drawable, null, null);
        }
    }

    @Override // android.view.View
    public void requestLayout() {
        if (this.rP) {
            return;
        }
        super.requestLayout();
    }

    @Override // com.android.launcher3.t.e
    public void a(ab abVar) {
        View x;
        if (getTag() == abVar) {
            this.rQ = null;
            this.rP = true;
            abVar.zi.prepareToDraw();
            if (abVar instanceof e) {
                b((e) abVar);
            } else if (abVar instanceof bb) {
                a((bb) abVar);
                if (new com.android.launcher3.folder.c(this.pD.gT().uT).bi(abVar.zh) && abVar.tH >= 0 && (x = this.pD.jt().x(abVar.tH)) != null) {
                    x.invalidate();
                }
            } else if (abVar instanceof com.android.launcher3.model.l) {
                a((com.android.launcher3.model.l) abVar);
            }
            this.rP = false;
        }
    }

    public void hf() {
        if (this.rQ != null) {
            this.rQ.cancel();
            this.rQ = null;
        }
        if (getTag() instanceof ab) {
            ab abVar = (ab) getTag();
            if (abVar.zj) {
                this.rQ = ad.T(getContext()).kw().a(this, abVar);
            }
        }
    }

    public void hg() {
        post(new Runnable() { // from class: com.android.launcher3.-$$Lambda$BubbleTextView$arss02oq1PjuL-PIHaw2-inZmpQ
            @Override // java.lang.Runnable
            public final void run() {
                BubbleTextView.this.hh();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void hh() {
        if (getTag() instanceof bb) {
            bb bbVar = (bb) getTag();
            a(bbVar.zi, bbVar);
        }
    }

    public int getIconSize() {
        return this.mIconSize;
    }
}
