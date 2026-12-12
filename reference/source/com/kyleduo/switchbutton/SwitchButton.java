package com.kyleduo.switchbutton;

import android.R;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.support.v4.app.NotificationCompat;
import android.support.v4.content.ContextCompat;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.CompoundButton;
import com.kyleduo.switchbutton.c;

/* loaded from: classes.dex */
public class SwitchButton extends CompoundButton {
    public static final float bsW = 1.8f;
    public static final int bsX = 20;
    public static final int bsY = 2;
    public static final int bsZ = 250;
    public static final int bta = 3309506;
    private static int[] btb = {R.attr.state_checked, R.attr.state_enabled, R.attr.state_pressed};
    private static int[] btc = {-16842912, R.attr.state_enabled, R.attr.state_pressed};
    private long PO;
    private float WX;
    private int aoo;
    private boolean btA;
    private boolean btB;
    private boolean btC;
    private ObjectAnimator btD;
    private RectF btE;
    private float btF;
    private float btG;
    private int btH;
    private Paint btI;
    private float btJ;
    private float btK;
    private int btL;
    private int btM;
    private int btN;
    private boolean btO;
    private boolean btP;
    private boolean btQ;
    private CompoundButton.OnCheckedChangeListener btR;
    private Drawable btd;
    private ColorStateList bte;
    private ColorStateList btf;
    private float btg;
    private float bth;
    private RectF bti;
    private float btj;
    private boolean btk;
    private int btl;
    private int btm;
    private int btn;
    private int bto;
    private int btp;
    private int btq;
    private int btr;
    private int bts;
    private Drawable btt;
    private Drawable btu;
    private RectF btv;
    private RectF btw;
    private RectF btx;
    private RectF bty;
    private RectF btz;
    private Layout mOffLayout;
    private Layout mOnLayout;
    private Paint mPaint;
    private float mProgress;
    private CharSequence mTextOff;
    private CharSequence mTextOn;
    private TextPaint mTextPaint;
    private Drawable mThumbDrawable;
    private int mThumbWidth;
    private int mTouchSlop;

    public SwitchButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.btC = false;
        this.btO = false;
        this.btP = false;
        this.btQ = false;
        init(attributeSet);
    }

    public SwitchButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.btC = false;
        this.btO = false;
        this.btP = false;
        this.btQ = false;
        init(attributeSet);
    }

    public SwitchButton(Context context) {
        super(context);
        this.btC = false;
        this.btO = false;
        this.btP = false;
        this.btQ = false;
        init(null);
    }

    private void init(AttributeSet attributeSet) {
        String str;
        String str2;
        int i;
        int i2;
        int i3;
        int i4;
        float f;
        float f2;
        Drawable drawable;
        ColorStateList colorStateList;
        Drawable drawable2;
        ColorStateList colorStateList2;
        float f3;
        float f4;
        float f5;
        float f6;
        float f7;
        float f8;
        float f9;
        int i5;
        boolean z;
        float f10;
        float f11;
        TypedArray obtainStyledAttributes;
        ColorStateList colorStateList3;
        boolean z2;
        this.mTouchSlop = ViewConfiguration.get(getContext()).getScaledTouchSlop();
        this.btH = ViewConfiguration.getPressedStateDuration() + ViewConfiguration.getTapTimeout();
        this.mPaint = new Paint(1);
        this.btI = new Paint(1);
        this.btI.setStyle(Paint.Style.STROKE);
        this.btI.setStrokeWidth(getResources().getDisplayMetrics().density);
        this.mTextPaint = getPaint();
        this.btv = new RectF();
        this.btw = new RectF();
        this.btx = new RectF();
        this.bti = new RectF();
        this.bty = new RectF();
        this.btz = new RectF();
        this.btD = ObjectAnimator.ofFloat(this, NotificationCompat.CATEGORY_PROGRESS, 0.0f, 0.0f).setDuration(250L);
        this.btD.setInterpolator(new AccelerateDecelerateInterpolator());
        this.btE = new RectF();
        float f12 = getResources().getDisplayMetrics().density * 2.0f;
        TypedArray obtainStyledAttributes2 = attributeSet == null ? null : getContext().obtainStyledAttributes(attributeSet, c.l.SwitchButton);
        if (obtainStyledAttributes2 != null) {
            drawable2 = obtainStyledAttributes2.getDrawable(c.l.SwitchButton_kswThumbDrawable);
            colorStateList2 = obtainStyledAttributes2.getColorStateList(c.l.SwitchButton_kswThumbColor);
            float dimension = obtainStyledAttributes2.getDimension(c.l.SwitchButton_kswThumbMargin, f12);
            float dimension2 = obtainStyledAttributes2.getDimension(c.l.SwitchButton_kswThumbMarginLeft, dimension);
            f4 = obtainStyledAttributes2.getDimension(c.l.SwitchButton_kswThumbMarginRight, dimension);
            float dimension3 = obtainStyledAttributes2.getDimension(c.l.SwitchButton_kswThumbMarginTop, dimension);
            float dimension4 = obtainStyledAttributes2.getDimension(c.l.SwitchButton_kswThumbMarginBottom, dimension);
            float dimension5 = obtainStyledAttributes2.getDimension(c.l.SwitchButton_kswThumbWidth, 0.0f);
            f2 = obtainStyledAttributes2.getDimension(c.l.SwitchButton_kswThumbHeight, 0.0f);
            float dimension6 = obtainStyledAttributes2.getDimension(c.l.SwitchButton_kswThumbRadius, -1.0f);
            float dimension7 = obtainStyledAttributes2.getDimension(c.l.SwitchButton_kswBackRadius, -1.0f);
            Drawable drawable3 = obtainStyledAttributes2.getDrawable(c.l.SwitchButton_kswBackDrawable);
            colorStateList = obtainStyledAttributes2.getColorStateList(c.l.SwitchButton_kswBackColor);
            float f13 = obtainStyledAttributes2.getFloat(c.l.SwitchButton_kswThumbRangeRatio, 1.8f);
            int integer = obtainStyledAttributes2.getInteger(c.l.SwitchButton_kswAnimationDuration, 250);
            boolean z3 = obtainStyledAttributes2.getBoolean(c.l.SwitchButton_kswFadeBack, true);
            int color = obtainStyledAttributes2.getColor(c.l.SwitchButton_kswTintColor, 0);
            String string = obtainStyledAttributes2.getString(c.l.SwitchButton_kswTextOn);
            String string2 = obtainStyledAttributes2.getString(c.l.SwitchButton_kswTextOff);
            int dimensionPixelSize = obtainStyledAttributes2.getDimensionPixelSize(c.l.SwitchButton_kswTextThumbInset, 0);
            int dimensionPixelSize2 = obtainStyledAttributes2.getDimensionPixelSize(c.l.SwitchButton_kswTextExtra, 0);
            int dimensionPixelSize3 = obtainStyledAttributes2.getDimensionPixelSize(c.l.SwitchButton_kswTextAdjust, 0);
            obtainStyledAttributes2.recycle();
            i3 = dimensionPixelSize3;
            f6 = dimension3;
            f9 = dimension7;
            f8 = dimension6;
            f7 = f13;
            f5 = dimension2;
            f3 = dimension4;
            drawable = drawable3;
            i5 = integer;
            z = z3;
            i4 = color;
            str2 = string2;
            str = string;
            i2 = dimensionPixelSize2;
            f = dimension5;
            i = dimensionPixelSize;
        } else {
            str = null;
            str2 = null;
            i = 0;
            i2 = 0;
            i3 = 0;
            i4 = 0;
            f = 0.0f;
            f2 = 0.0f;
            drawable = null;
            colorStateList = null;
            drawable2 = null;
            colorStateList2 = null;
            f3 = 0.0f;
            f4 = 0.0f;
            f5 = 0.0f;
            f6 = 0.0f;
            f7 = 1.8f;
            f8 = -1.0f;
            f9 = -1.0f;
            i5 = 250;
            z = true;
        }
        if (attributeSet == null) {
            f10 = f3;
            f11 = f4;
            obtainStyledAttributes = null;
        } else {
            f10 = f3;
            f11 = f4;
            obtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, new int[]{R.attr.focusable, R.attr.clickable});
        }
        if (obtainStyledAttributes != null) {
            colorStateList3 = colorStateList;
            boolean z4 = obtainStyledAttributes.getBoolean(0, true);
            boolean z5 = obtainStyledAttributes.getBoolean(1, z4);
            setFocusable(z4);
            setClickable(z5);
            obtainStyledAttributes.recycle();
        } else {
            colorStateList3 = colorStateList;
            setFocusable(true);
            setClickable(true);
        }
        this.mTextOn = str;
        this.mTextOff = str2;
        this.btL = i;
        this.btM = i2;
        this.btN = i3;
        this.mThumbDrawable = drawable2;
        this.btf = colorStateList2;
        this.btA = this.mThumbDrawable != null;
        this.btl = i4;
        if (this.btl == 0) {
            TypedValue typedValue = new TypedValue();
            z2 = true;
            if (getContext().getTheme().resolveAttribute(c.b.colorAccent, typedValue, true)) {
                this.btl = typedValue.data;
            } else {
                this.btl = bta;
            }
        } else {
            z2 = true;
        }
        if (!this.btA && this.btf == null) {
            this.btf = b.hz(this.btl);
            this.bto = this.btf.getDefaultColor();
        }
        this.mThumbWidth = v(f);
        this.aoo = v(f2);
        this.btd = drawable;
        this.bte = colorStateList3;
        if (this.btd == null) {
            z2 = false;
        }
        this.btB = z2;
        if (!this.btB && this.bte == null) {
            this.bte = b.hA(this.btl);
            this.btp = this.bte.getDefaultColor();
            this.btq = this.bte.getColorForState(btb, this.btp);
        }
        this.bti.set(f5, f6, f11, f10);
        if (this.bti.width() >= 0.0f) {
            f7 = Math.max(f7, 1.0f);
        }
        this.btj = f7;
        this.btg = f8;
        this.bth = f9;
        this.PO = i5;
        this.btk = z;
        this.btD.setDuration(this.PO);
        if (isChecked()) {
            setProgress(1.0f);
        }
    }

    private Layout makeLayout(CharSequence charSequence) {
        return new StaticLayout(charSequence, this.mTextPaint, (int) Math.ceil(Layout.getDesiredWidth(charSequence, this.mTextPaint)), Layout.Alignment.ALIGN_CENTER, 1.0f, 0.0f, false);
    }

    @Override // android.widget.TextView, android.view.View
    protected void onMeasure(int i, int i2) {
        if (this.mOnLayout == null && !TextUtils.isEmpty(this.mTextOn)) {
            this.mOnLayout = makeLayout(this.mTextOn);
        }
        if (this.mOffLayout == null && !TextUtils.isEmpty(this.mTextOff)) {
            this.mOffLayout = makeLayout(this.mTextOff);
        }
        float width = this.mOnLayout != null ? this.mOnLayout.getWidth() : 0.0f;
        float width2 = this.mOffLayout != null ? this.mOffLayout.getWidth() : 0.0f;
        if (width != 0.0f || width2 != 0.0f) {
            this.btJ = Math.max(width, width2);
        } else {
            this.btJ = 0.0f;
        }
        float height = this.mOnLayout != null ? this.mOnLayout.getHeight() : 0.0f;
        float height2 = this.mOffLayout != null ? this.mOffLayout.getHeight() : 0.0f;
        if (height != 0.0f || height2 != 0.0f) {
            this.btK = Math.max(height, height2);
        } else {
            this.btK = 0.0f;
        }
        setMeasuredDimension(measureWidth(i), measureHeight(i2));
    }

    private int measureWidth(int i) {
        int size = View.MeasureSpec.getSize(i);
        int mode = View.MeasureSpec.getMode(i);
        if (this.mThumbWidth == 0 && this.btA) {
            this.mThumbWidth = this.mThumbDrawable.getIntrinsicWidth();
        }
        int v = v(this.btJ);
        if (this.btj == 0.0f) {
            this.btj = 1.8f;
        }
        if (mode == 1073741824) {
            int paddingLeft = (size - getPaddingLeft()) - getPaddingRight();
            if (this.mThumbWidth != 0) {
                int v2 = v(this.mThumbWidth * this.btj);
                int v3 = (this.btM + v) - ((v2 - this.mThumbWidth) + v(Math.max(this.bti.left, this.bti.right)));
                float f = v2;
                this.btm = v(this.bti.left + f + this.bti.right + Math.max(v3, 0));
                if (this.btm < 0) {
                    this.mThumbWidth = 0;
                }
                if (f + Math.max(this.bti.left, 0.0f) + Math.max(this.bti.right, 0.0f) + Math.max(v3, 0) > paddingLeft) {
                    this.mThumbWidth = 0;
                }
            }
            if (this.mThumbWidth != 0) {
                return size;
            }
            int v4 = v((((size - getPaddingLeft()) - getPaddingRight()) - Math.max(this.bti.left, 0.0f)) - Math.max(this.bti.right, 0.0f));
            if (v4 < 0) {
                this.mThumbWidth = 0;
                this.btm = 0;
                return size;
            }
            float f2 = v4;
            this.mThumbWidth = v(f2 / this.btj);
            this.btm = v(f2 + this.bti.left + this.bti.right);
            if (this.btm < 0) {
                this.mThumbWidth = 0;
                this.btm = 0;
                return size;
            }
            int v5 = (v + this.btM) - ((v4 - this.mThumbWidth) + v(Math.max(this.bti.left, this.bti.right)));
            if (v5 > 0) {
                this.mThumbWidth -= v5;
            }
            if (this.mThumbWidth >= 0) {
                return size;
            }
            this.mThumbWidth = 0;
            this.btm = 0;
            return size;
        }
        if (this.mThumbWidth == 0) {
            this.mThumbWidth = v(getResources().getDisplayMetrics().density * 20.0f);
        }
        if (this.btj == 0.0f) {
            this.btj = 1.8f;
        }
        int v6 = v(this.mThumbWidth * this.btj);
        int v7 = v((v + this.btM) - (((v6 - this.mThumbWidth) + Math.max(this.bti.left, this.bti.right)) + this.btL));
        float f3 = v6;
        this.btm = v(this.bti.left + f3 + this.bti.right + Math.max(0, v7));
        if (this.btm < 0) {
            this.mThumbWidth = 0;
            this.btm = 0;
            return size;
        }
        int v8 = v(f3 + Math.max(0.0f, this.bti.left) + Math.max(0.0f, this.bti.right) + Math.max(0, v7));
        return Math.max(v8, getPaddingLeft() + v8 + getPaddingRight());
    }

    private int measureHeight(int i) {
        int size = View.MeasureSpec.getSize(i);
        int mode = View.MeasureSpec.getMode(i);
        if (this.aoo == 0 && this.btA) {
            this.aoo = this.mThumbDrawable.getIntrinsicHeight();
        }
        if (mode == 1073741824) {
            if (this.aoo != 0) {
                this.btn = v(this.aoo + this.bti.top + this.bti.bottom);
                this.btn = v(Math.max(this.btn, this.btK));
                if ((((this.btn + getPaddingTop()) + getPaddingBottom()) - Math.min(0.0f, this.bti.top)) - Math.min(0.0f, this.bti.bottom) > size) {
                    this.aoo = 0;
                }
            }
            if (this.aoo == 0) {
                this.btn = v(((size - getPaddingTop()) - getPaddingBottom()) + Math.min(0.0f, this.bti.top) + Math.min(0.0f, this.bti.bottom));
                if (this.btn < 0) {
                    this.btn = 0;
                    this.aoo = 0;
                    return size;
                }
                this.aoo = v((this.btn - this.bti.top) - this.bti.bottom);
            }
            if (this.aoo >= 0) {
                return size;
            }
            this.btn = 0;
            this.aoo = 0;
            return size;
        }
        if (this.aoo == 0) {
            this.aoo = v(getResources().getDisplayMetrics().density * 20.0f);
        }
        this.btn = v(this.aoo + this.bti.top + this.bti.bottom);
        if (this.btn < 0) {
            this.btn = 0;
            this.aoo = 0;
            return size;
        }
        int v = v(this.btK - this.btn);
        if (v > 0) {
            this.btn += v;
            this.aoo += v;
        }
        int max = Math.max(this.aoo, this.btn);
        return Math.max(Math.max(max, getPaddingTop() + max + getPaddingBottom()), getSuggestedMinimumHeight());
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        if (i == i3 && i2 == i4) {
            return;
        }
        setup();
    }

    private int v(double d) {
        return (int) Math.ceil(d);
    }

    private void setup() {
        float paddingTop;
        float paddingLeft;
        if (this.mThumbWidth == 0 || this.aoo == 0 || this.btm == 0 || this.btn == 0) {
            return;
        }
        if (this.btg == -1.0f) {
            this.btg = Math.min(this.mThumbWidth, this.aoo) / 2;
        }
        if (this.bth == -1.0f) {
            this.bth = Math.min(this.btm, this.btn) / 2;
        }
        int measuredWidth = (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight();
        int measuredHeight = (getMeasuredHeight() - getPaddingTop()) - getPaddingBottom();
        int v = v((this.btm - Math.min(0.0f, this.bti.left)) - Math.min(0.0f, this.bti.right));
        if (measuredHeight <= v((this.btn - Math.min(0.0f, this.bti.top)) - Math.min(0.0f, this.bti.bottom))) {
            paddingTop = getPaddingTop() + Math.max(0.0f, this.bti.top);
        } else {
            paddingTop = (((measuredHeight - r3) + 1) / 2) + getPaddingTop() + Math.max(0.0f, this.bti.top);
        }
        if (measuredWidth <= this.btm) {
            paddingLeft = getPaddingLeft() + Math.max(0.0f, this.bti.left);
        } else {
            paddingLeft = (((measuredWidth - v) + 1) / 2) + getPaddingLeft() + Math.max(0.0f, this.bti.left);
        }
        this.btv.set(paddingLeft, paddingTop, this.mThumbWidth + paddingLeft, this.aoo + paddingTop);
        float f = this.btv.left - this.bti.left;
        this.btw.set(f, this.btv.top - this.bti.top, this.btm + f, (this.btv.top - this.bti.top) + this.btn);
        this.btx.set(this.btv.left, 0.0f, (this.btw.right - this.bti.right) - this.btv.width(), 0.0f);
        this.bth = Math.min(Math.min(this.btw.width(), this.btw.height()) / 2.0f, this.bth);
        if (this.btd != null) {
            this.btd.setBounds((int) this.btw.left, (int) this.btw.top, v(this.btw.right), v(this.btw.bottom));
        }
        if (this.mOnLayout != null) {
            float width = (this.btw.left + (((((this.btw.width() + this.btL) - this.mThumbWidth) - this.bti.right) - this.mOnLayout.getWidth()) / 2.0f)) - this.btN;
            float height = this.btw.top + ((this.btw.height() - this.mOnLayout.getHeight()) / 2.0f);
            this.bty.set(width, height, this.mOnLayout.getWidth() + width, this.mOnLayout.getHeight() + height);
        }
        if (this.mOffLayout != null) {
            float width2 = ((this.btw.right - (((((this.btw.width() + this.btL) - this.mThumbWidth) - this.bti.left) - this.mOffLayout.getWidth()) / 2.0f)) - this.mOffLayout.getWidth()) + this.btN;
            float height2 = this.btw.top + ((this.btw.height() - this.mOffLayout.getHeight()) / 2.0f);
            this.btz.set(width2, height2, this.mOffLayout.getWidth() + width2, this.mOffLayout.getHeight() + height2);
        }
        this.btP = true;
    }

    /* JADX WARN: Removed duplicated region for block: B:38:0x0138  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x013b  */
    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected void onDraw(Canvas canvas) {
        float f;
        float f2;
        float progress;
        super.onDraw(canvas);
        if (!this.btP) {
            setup();
        }
        if (this.btP) {
            if (this.btB) {
                if (this.btk && this.btt != null && this.btu != null) {
                    Drawable drawable = isChecked() ? this.btt : this.btu;
                    Drawable drawable2 = isChecked() ? this.btu : this.btt;
                    int progress2 = (int) (getProgress() * 255.0f);
                    drawable.setAlpha(progress2);
                    drawable.draw(canvas);
                    drawable2.setAlpha(255 - progress2);
                    drawable2.draw(canvas);
                } else {
                    this.btd.setAlpha(255);
                    this.btd.draw(canvas);
                }
            } else if (this.btk) {
                int i = isChecked() ? this.btp : this.btq;
                int i2 = isChecked() ? this.btq : this.btp;
                int progress3 = (int) (getProgress() * 255.0f);
                this.mPaint.setARGB((Color.alpha(i) * progress3) / 255, Color.red(i), Color.green(i), Color.blue(i));
                canvas.drawRoundRect(this.btw, this.bth, this.bth, this.mPaint);
                this.mPaint.setARGB((Color.alpha(i2) * (255 - progress3)) / 255, Color.red(i2), Color.green(i2), Color.blue(i2));
                canvas.drawRoundRect(this.btw, this.bth, this.bth, this.mPaint);
                this.mPaint.setAlpha(255);
            } else {
                this.mPaint.setColor(this.btp);
                canvas.drawRoundRect(this.btw, this.bth, this.bth, this.mPaint);
            }
            Layout layout = ((double) getProgress()) > 0.5d ? this.mOnLayout : this.mOffLayout;
            RectF rectF = ((double) getProgress()) > 0.5d ? this.bty : this.btz;
            if (layout != null && rectF != null) {
                if (getProgress() >= 0.75d) {
                    f2 = getProgress() * 4.0f;
                    progress = 3.0f;
                } else if (getProgress() < 0.25d) {
                    f2 = 1.0f;
                    progress = getProgress() * 4.0f;
                } else {
                    f = 0.0f;
                    int i3 = (int) (255.0f * f);
                    int i4 = ((double) getProgress()) <= 0.5d ? this.btr : this.bts;
                    layout.getPaint().setARGB((Color.alpha(i4) * i3) / 255, Color.red(i4), Color.green(i4), Color.blue(i4));
                    canvas.save();
                    canvas.translate(rectF.left, rectF.top);
                    layout.draw(canvas);
                    canvas.restore();
                }
                f = f2 - progress;
                int i32 = (int) (255.0f * f);
                if (((double) getProgress()) <= 0.5d) {
                }
                layout.getPaint().setARGB((Color.alpha(i4) * i32) / 255, Color.red(i4), Color.green(i4), Color.blue(i4));
                canvas.save();
                canvas.translate(rectF.left, rectF.top);
                layout.draw(canvas);
                canvas.restore();
            }
            this.btE.set(this.btv);
            this.btE.offset(this.mProgress * this.btx.width(), 0.0f);
            if (this.btA) {
                this.mThumbDrawable.setBounds((int) this.btE.left, (int) this.btE.top, v(this.btE.right), v(this.btE.bottom));
                this.mThumbDrawable.draw(canvas);
            } else {
                this.mPaint.setColor(this.bto);
                canvas.drawRoundRect(this.btE, this.btg, this.btg, this.mPaint);
            }
            if (this.btC) {
                this.btI.setColor(Color.parseColor("#AA0000"));
                canvas.drawRect(this.btw, this.btI);
                this.btI.setColor(Color.parseColor("#0000FF"));
                canvas.drawRect(this.btE, this.btI);
                this.btI.setColor(Color.parseColor("#000000"));
                canvas.drawLine(this.btx.left, this.btv.top, this.btx.right, this.btv.top, this.btI);
                this.btI.setColor(Color.parseColor("#00CC00"));
                canvas.drawRect(((double) getProgress()) > 0.5d ? this.bty : this.btz, this.btI);
            }
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    protected void drawableStateChanged() {
        super.drawableStateChanged();
        if (!this.btA && this.btf != null) {
            this.bto = this.btf.getColorForState(getDrawableState(), this.bto);
        } else {
            setDrawableState(this.mThumbDrawable);
        }
        int[] iArr = isChecked() ? btc : btb;
        ColorStateList textColors = getTextColors();
        if (textColors != null) {
            int defaultColor = textColors.getDefaultColor();
            this.btr = textColors.getColorForState(btb, defaultColor);
            this.bts = textColors.getColorForState(btc, defaultColor);
        }
        if (!this.btB && this.bte != null) {
            this.btp = this.bte.getColorForState(getDrawableState(), this.btp);
            this.btq = this.bte.getColorForState(iArr, this.btp);
            return;
        }
        if ((this.btd instanceof StateListDrawable) && this.btk) {
            this.btd.setState(iArr);
            this.btu = this.btd.getCurrent().mutate();
        } else {
            this.btu = null;
        }
        setDrawableState(this.btd);
        if (this.btd != null) {
            this.btt = this.btd.getCurrent().mutate();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // android.widget.TextView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!isEnabled() || !isClickable() || !isFocusable() || !this.btP) {
            return false;
        }
        int action = motionEvent.getAction();
        float x = motionEvent.getX() - this.btF;
        float y = motionEvent.getY() - this.btG;
        switch (action) {
            case 0:
                this.btF = motionEvent.getX();
                this.btG = motionEvent.getY();
                this.WX = this.btF;
                setPressed(true);
                return true;
            case 1:
            case 3:
                this.btQ = false;
                setPressed(false);
                float eventTime = motionEvent.getEventTime() - motionEvent.getDownTime();
                if (Math.abs(x) < this.mTouchSlop && Math.abs(y) < this.mTouchSlop && eventTime < this.btH) {
                    performClick();
                } else {
                    boolean statusBasedOnPos = getStatusBasedOnPos();
                    if (statusBasedOnPos != isChecked()) {
                        playSoundEffect(0);
                        setChecked(statusBasedOnPos);
                    } else {
                        cf(statusBasedOnPos);
                    }
                }
                return true;
            case 2:
                float x2 = motionEvent.getX();
                setProgress(getProgress() + ((x2 - this.WX) / this.btx.width()));
                if (!this.btQ && (Math.abs(x) > this.mTouchSlop / 2 || Math.abs(y) > this.mTouchSlop / 2)) {
                    if (y == 0.0f || Math.abs(x) > Math.abs(y)) {
                        Rm();
                    } else if (Math.abs(y) > Math.abs(x)) {
                        return false;
                    }
                }
                this.WX = x2;
                return true;
            default:
                return true;
        }
    }

    private boolean getStatusBasedOnPos() {
        return getProgress() > 0.5f;
    }

    private float getProgress() {
        return this.mProgress;
    }

    private void setProgress(float f) {
        if (f > 1.0f) {
            f = 1.0f;
        } else if (f < 0.0f) {
            f = 0.0f;
        }
        this.mProgress = f;
        invalidate();
    }

    @Override // android.widget.CompoundButton, android.view.View
    public boolean performClick() {
        return super.performClick();
    }

    protected void cf(boolean z) {
        if (this.btD == null) {
            return;
        }
        if (this.btD.isRunning()) {
            this.btD.cancel();
        }
        this.btD.setDuration(this.PO);
        if (z) {
            this.btD.setFloatValues(this.mProgress, 1.0f);
        } else {
            this.btD.setFloatValues(this.mProgress, 0.0f);
        }
        this.btD.start();
    }

    private void Rm() {
        ViewParent parent = getParent();
        if (parent != null) {
            parent.requestDisallowInterceptTouchEvent(true);
        }
        this.btQ = true;
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public void setChecked(boolean z) {
        if (isChecked() != z) {
            cf(z);
        }
        if (this.btO) {
            setCheckedImmediatelyNoEvent(z);
        } else {
            super.setChecked(z);
        }
    }

    public void setCheckedNoEvent(boolean z) {
        if (this.btR == null) {
            setChecked(z);
            return;
        }
        super.setOnCheckedChangeListener(null);
        setChecked(z);
        super.setOnCheckedChangeListener(this.btR);
    }

    public void setCheckedImmediatelyNoEvent(boolean z) {
        if (this.btR == null) {
            setCheckedImmediately(z);
            return;
        }
        super.setOnCheckedChangeListener(null);
        setCheckedImmediately(z);
        super.setOnCheckedChangeListener(this.btR);
    }

    public void Rn() {
        if (this.btR == null) {
            toggle();
            return;
        }
        super.setOnCheckedChangeListener(null);
        toggle();
        super.setOnCheckedChangeListener(this.btR);
    }

    public void Ro() {
        if (this.btR == null) {
            Rp();
            return;
        }
        super.setOnCheckedChangeListener(null);
        Rp();
        super.setOnCheckedChangeListener(this.btR);
    }

    @Override // android.widget.CompoundButton
    public void setOnCheckedChangeListener(CompoundButton.OnCheckedChangeListener onCheckedChangeListener) {
        super.setOnCheckedChangeListener(onCheckedChangeListener);
        this.btR = onCheckedChangeListener;
    }

    public void setCheckedImmediately(boolean z) {
        super.setChecked(z);
        if (this.btD != null && this.btD.isRunning()) {
            this.btD.cancel();
        }
        setProgress(z ? 1.0f : 0.0f);
        invalidate();
    }

    public void Rp() {
        setCheckedImmediately(!isChecked());
    }

    private void setDrawableState(Drawable drawable) {
        if (drawable != null) {
            drawable.setState(getDrawableState());
            invalidate();
        }
    }

    public boolean Rq() {
        return this.btC;
    }

    public void setDrawDebugRect(boolean z) {
        this.btC = z;
        invalidate();
    }

    public long getAnimationDuration() {
        return this.PO;
    }

    public void setAnimationDuration(long j) {
        this.PO = j;
    }

    public Drawable getThumbDrawable() {
        return this.mThumbDrawable;
    }

    public void setThumbDrawable(Drawable drawable) {
        this.mThumbDrawable = drawable;
        this.btA = this.mThumbDrawable != null;
        refreshDrawableState();
        this.btP = false;
        requestLayout();
        invalidate();
    }

    public void setThumbDrawableRes(int i) {
        setThumbDrawable(ContextCompat.getDrawable(getContext(), i));
    }

    public Drawable getBackDrawable() {
        return this.btd;
    }

    public void setBackDrawable(Drawable drawable) {
        this.btd = drawable;
        this.btB = this.btd != null;
        refreshDrawableState();
        this.btP = false;
        requestLayout();
        invalidate();
    }

    public void setBackDrawableRes(int i) {
        setBackDrawable(ContextCompat.getDrawable(getContext(), i));
    }

    public ColorStateList getBackColor() {
        return this.bte;
    }

    public void setBackColor(ColorStateList colorStateList) {
        this.bte = colorStateList;
        if (this.bte != null) {
            setBackDrawable(null);
        }
        invalidate();
    }

    public void setBackColorRes(int i) {
        setBackColor(ContextCompat.getColorStateList(getContext(), i));
    }

    public ColorStateList getThumbColor() {
        return this.btf;
    }

    public void setThumbColor(ColorStateList colorStateList) {
        this.btf = colorStateList;
        if (this.btf != null) {
            setThumbDrawable(null);
        }
        invalidate();
    }

    public void setThumbColorRes(int i) {
        setThumbColor(ContextCompat.getColorStateList(getContext(), i));
    }

    public float getThumbRangeRatio() {
        return this.btj;
    }

    public void setThumbRangeRatio(float f) {
        this.btj = f;
        this.btP = false;
        requestLayout();
    }

    public RectF getThumbMargin() {
        return this.bti;
    }

    public void setThumbMargin(RectF rectF) {
        if (rectF == null) {
            setThumbMargin(0.0f, 0.0f, 0.0f, 0.0f);
        } else {
            setThumbMargin(rectF.left, rectF.top, rectF.right, rectF.bottom);
        }
    }

    public void setThumbMargin(float f, float f2, float f3, float f4) {
        this.bti.set(f, f2, f3, f4);
        this.btP = false;
        requestLayout();
    }

    public void setThumbSize(int i, int i2) {
        this.mThumbWidth = i;
        this.aoo = i2;
        this.btP = false;
        requestLayout();
    }

    public float getThumbWidth() {
        return this.mThumbWidth;
    }

    public float getThumbHeight() {
        return this.aoo;
    }

    public float getThumbRadius() {
        return this.btg;
    }

    public void setThumbRadius(float f) {
        this.btg = f;
        if (this.btA) {
            return;
        }
        invalidate();
    }

    public PointF getBackSizeF() {
        return new PointF(this.btw.width(), this.btw.height());
    }

    public float getBackRadius() {
        return this.bth;
    }

    public void setBackRadius(float f) {
        this.bth = f;
        if (this.btB) {
            return;
        }
        invalidate();
    }

    public boolean Rr() {
        return this.btk;
    }

    public void setFadeBack(boolean z) {
        this.btk = z;
    }

    public int getTintColor() {
        return this.btl;
    }

    public void setTintColor(int i) {
        this.btl = i;
        this.btf = b.hz(this.btl);
        this.bte = b.hA(this.btl);
        this.btB = false;
        this.btA = false;
        refreshDrawableState();
        invalidate();
    }

    public void setText(CharSequence charSequence, CharSequence charSequence2) {
        this.mTextOn = charSequence;
        this.mTextOff = charSequence2;
        this.mOnLayout = null;
        this.mOffLayout = null;
        this.btP = false;
        requestLayout();
        invalidate();
    }

    public CharSequence getTextOn() {
        return this.mTextOn;
    }

    public CharSequence getTextOff() {
        return this.mTextOff;
    }

    public void setTextThumbInset(int i) {
        this.btL = i;
        this.btP = false;
        requestLayout();
        invalidate();
    }

    public void setTextExtra(int i) {
        this.btM = i;
        this.btP = false;
        requestLayout();
        invalidate();
    }

    public void setTextAdjust(int i) {
        this.btN = i;
        this.btP = false;
        requestLayout();
        invalidate();
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public Parcelable onSaveInstanceState() {
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        savedState.btS = this.mTextOn;
        savedState.btT = this.mTextOff;
        return savedState;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        SavedState savedState = (SavedState) parcelable;
        setText(savedState.btS, savedState.btT);
        this.btO = true;
        super.onRestoreInstanceState(savedState.getSuperState());
        this.btO = false;
    }

    static class SavedState extends View.BaseSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new Parcelable.Creator<SavedState>() { // from class: com.kyleduo.switchbutton.SwitchButton.SavedState.1
            @Override // android.os.Parcelable.Creator
            /* renamed from: o, reason: merged with bridge method [inline-methods] */
            public SavedState createFromParcel(Parcel parcel) {
                return new SavedState(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* renamed from: hB, reason: merged with bridge method [inline-methods] */
            public SavedState[] newArray(int i) {
                return new SavedState[i];
            }
        };
        CharSequence btS;
        CharSequence btT;

        SavedState(Parcelable parcelable) {
            super(parcelable);
        }

        private SavedState(Parcel parcel) {
            super(parcel);
            this.btS = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
            this.btT = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
        }

        @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            TextUtils.writeToParcel(this.btS, parcel, i);
            TextUtils.writeToParcel(this.btT, parcel, i);
        }
    }
}
