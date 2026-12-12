package com.mimikko.mimikkoui.toolkit.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.support.annotation.ColorInt;
import android.support.annotation.Nullable;
import android.support.v4.graphics.drawable.DrawableCompat;
import android.support.v4.view.ViewCompat;
import android.support.v7.content.res.AppCompatResources;
import android.support.v7.widget.AppCompatTextView;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.ViewTreeObserver;
import android.widget.TextView;
import def.bfp;

/* loaded from: classes2.dex */
public class VectorCompatTextView extends AppCompatTextView {
    private static final String TAG = "VectorCompatTextView";
    private ColorStateList cVA;
    private boolean cVB;
    private boolean cVC;
    private boolean cVD;
    private boolean cVE;
    private int cVF;
    private int cVG;
    private boolean cVH;
    private boolean cVz;

    public VectorCompatTextView(Context context) {
        this(context, null);
    }

    public VectorCompatTextView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public VectorCompatTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        d(context, attributeSet);
    }

    private void d(Context context, AttributeSet attributeSet) {
        Drawable drawable;
        Drawable drawable2;
        Drawable drawable3;
        Drawable drawable4;
        Drawable drawable5;
        if (attributeSet != null) {
            TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, bfp.m.VectorCompatTextView);
            Drawable drawable6 = null;
            if (Build.VERSION.SDK_INT >= 21) {
                Drawable drawable7 = obtainStyledAttributes.getDrawable(bfp.m.VectorCompatTextView_drawableLeftCompat);
                Drawable drawable8 = obtainStyledAttributes.getDrawable(bfp.m.VectorCompatTextView_drawableTopCompat);
                Drawable drawable9 = obtainStyledAttributes.getDrawable(bfp.m.VectorCompatTextView_drawableRightCompat);
                drawable4 = obtainStyledAttributes.getDrawable(bfp.m.VectorCompatTextView_drawableBottomCompat);
                drawable5 = obtainStyledAttributes.getDrawable(bfp.m.VectorCompatTextView_drawableStartCompat);
                drawable6 = obtainStyledAttributes.getDrawable(bfp.m.VectorCompatTextView_drawableEndCompat);
                drawable2 = drawable8;
                drawable3 = drawable9;
                drawable = drawable7;
            } else {
                int resourceId = obtainStyledAttributes.getResourceId(bfp.m.VectorCompatTextView_drawableLeftCompat, -1);
                int resourceId2 = obtainStyledAttributes.getResourceId(bfp.m.VectorCompatTextView_drawableTopCompat, -1);
                int resourceId3 = obtainStyledAttributes.getResourceId(bfp.m.VectorCompatTextView_drawableRightCompat, -1);
                int resourceId4 = obtainStyledAttributes.getResourceId(bfp.m.VectorCompatTextView_drawableBottomCompat, -1);
                int resourceId5 = obtainStyledAttributes.getResourceId(bfp.m.VectorCompatTextView_drawableStartCompat, -1);
                int resourceId6 = obtainStyledAttributes.getResourceId(bfp.m.VectorCompatTextView_drawableEndCompat, -1);
                drawable = resourceId != -1 ? AppCompatResources.getDrawable(context, resourceId) : null;
                drawable2 = resourceId2 != -1 ? AppCompatResources.getDrawable(context, resourceId2) : null;
                drawable3 = resourceId3 != -1 ? AppCompatResources.getDrawable(context, resourceId3) : null;
                drawable4 = resourceId4 != -1 ? AppCompatResources.getDrawable(context, resourceId4) : null;
                drawable5 = resourceId5 != -1 ? AppCompatResources.getDrawable(context, resourceId5) : null;
                if (resourceId6 != -1) {
                    drawable6 = AppCompatResources.getDrawable(context, resourceId6);
                }
            }
            boolean z = ViewCompat.getLayoutDirection(this) == 1;
            if (drawable5 != null) {
                if (z) {
                    drawable3 = drawable5;
                } else {
                    drawable = drawable5;
                }
            }
            if (drawable6 != null) {
                if (z) {
                    drawable = drawable6;
                } else {
                    drawable3 = drawable6;
                }
            }
            this.cVz = obtainStyledAttributes.getBoolean(bfp.m.VectorCompatTextView_tintDrawableInTextColor, false);
            this.cVA = obtainStyledAttributes.getColorStateList(bfp.m.VectorCompatTextView_drawableCompatTint);
            this.cVB = obtainStyledAttributes.getBoolean(bfp.m.VectorCompatTextView_drawableAdjustTextWidth, false);
            this.cVC = obtainStyledAttributes.getBoolean(bfp.m.VectorCompatTextView_drawableAdjustTextHeight, false);
            this.cVD = obtainStyledAttributes.getBoolean(bfp.m.VectorCompatTextView_drawableAdjustViewWidth, false);
            this.cVE = obtainStyledAttributes.getBoolean(bfp.m.VectorCompatTextView_drawableAdjustViewHeight, false);
            this.cVF = obtainStyledAttributes.getDimensionPixelSize(bfp.m.VectorCompatTextView_drawableWidth, 0);
            this.cVG = obtainStyledAttributes.getDimensionPixelSize(bfp.m.VectorCompatTextView_drawableHeight, 0);
            this.cVH = obtainStyledAttributes.getBoolean(bfp.m.VectorCompatTextView_textIsMarquee, false);
            obtainStyledAttributes.recycle();
            if (this.cVF < 0) {
                this.cVF = 0;
            }
            if (this.cVG < 0) {
                this.cVG = 0;
            }
            if (this.cVB) {
                this.cVD = false;
            }
            if (this.cVC) {
                this.cVE = false;
            }
            a(drawable, drawable2, drawable3, drawable4);
            if (this.cVH) {
                setEllipsize(TextUtils.TruncateAt.MARQUEE);
                setSingleLine(true);
            }
        }
    }

    private void a(final Drawable... drawableArr) {
        for (Drawable drawable : drawableArr) {
            G(drawable);
        }
        if (!this.cVB && !this.cVC && !this.cVD && !this.cVE && this.cVF == 0 && this.cVG == 0) {
            super.setCompoundDrawablesWithIntrinsicBounds(drawableArr[0], drawableArr[1], drawableArr[2], drawableArr[3]);
            return;
        }
        if (this.cVB || this.cVC || this.cVD || this.cVE) {
            if (((this.cVB || this.cVD) && !(drawableArr[0] == null && drawableArr[2] == null)) || ((this.cVC || this.cVE) && !(drawableArr[1] == null && drawableArr[3] == null))) {
                if (this.cVF > 0 || this.cVG > 0) {
                    b(drawableArr[0], drawableArr[1], drawableArr[2], drawableArr[3]);
                    return;
                } else {
                    setCompoundDrawablesWithIntrinsicBounds(drawableArr[0], drawableArr[1], drawableArr[2], drawableArr[3]);
                    return;
                }
            }
            getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.mimikko.mimikkoui.toolkit.widget.VectorCompatTextView.1
                @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
                public void onGlobalLayout() {
                    if (Build.VERSION.SDK_INT < 16) {
                        VectorCompatTextView.this.getViewTreeObserver().removeGlobalOnLayoutListener(this);
                    } else {
                        VectorCompatTextView.this.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                    }
                    VectorCompatTextView.this.a(drawableArr[0], drawableArr[1], drawableArr[2], drawableArr[3]);
                }
            });
            return;
        }
        if (this.cVF > 0 || this.cVG > 0) {
            b(drawableArr[0], drawableArr[1], drawableArr[2], drawableArr[3]);
        }
    }

    private void G(Drawable drawable) {
        if (drawable != null) {
            if (Build.VERSION.SDK_INT < 21) {
                drawable = DrawableCompat.wrap(drawable).mutate();
            }
            if (this.cVz) {
                DrawableCompat.setTint(drawable, getCurrentTextColor());
            } else if (this.cVA != null) {
                DrawableCompat.setTintList(drawable, this.cVA);
            }
        }
    }

    private void b(Drawable... drawableArr) {
        for (Drawable drawable : drawableArr) {
            if (drawable != null) {
                if (this.cVF > 0 && this.cVG > 0) {
                    drawable.setBounds(0, 0, this.cVF, this.cVG);
                } else if (this.cVF > 0) {
                    drawable.setBounds(0, 0, this.cVF, (this.cVF * drawable.getIntrinsicHeight()) / drawable.getIntrinsicWidth());
                } else {
                    drawable.setBounds(0, 0, (this.cVG * drawable.getIntrinsicWidth()) / drawable.getIntrinsicHeight(), this.cVG);
                }
            }
        }
        super.setCompoundDrawables(drawableArr[0], drawableArr[1], drawableArr[2], drawableArr[3]);
    }

    @Override // android.widget.TextView
    public void setText(CharSequence charSequence, TextView.BufferType bufferType) {
        super.setText(charSequence, bufferType);
        if (this.cVB || this.cVC) {
            Drawable[] compoundDrawables = getCompoundDrawables();
            if (compoundDrawables[0] == null && compoundDrawables[1] == null && compoundDrawables[2] == null && compoundDrawables[3] == null) {
                return;
            }
            a(compoundDrawables[0], compoundDrawables[1], compoundDrawables[2], compoundDrawables[3]);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        int measuredWidth;
        int measuredHeight;
        if (this.cVB) {
            Paint paint = new Paint();
            paint.setTextSize(getTextSize());
            CharSequence text = getText();
            Rect rect = new Rect();
            paint.getTextBounds(text.toString(), 0, text.length(), rect);
            measuredWidth = rect.width();
        } else {
            measuredWidth = this.cVD ? getMeasuredWidth() : 0;
        }
        if (this.cVC) {
            Paint paint2 = new Paint();
            paint2.setTextSize(getTextSize());
            CharSequence text2 = getText();
            Rect rect2 = new Rect();
            paint2.getTextBounds(text2.toString(), 0, text2.length(), rect2);
            measuredHeight = rect2.height();
        } else {
            measuredHeight = this.cVE ? getMeasuredHeight() : 0;
        }
        int i = this.cVG;
        int i2 = this.cVF;
        if (drawable2 != null) {
            if (i == 0) {
                i = (drawable2.getIntrinsicHeight() * measuredWidth) / drawable2.getIntrinsicWidth();
            }
            drawable2.setBounds(0, 0, measuredWidth, i);
        }
        if (drawable4 != null) {
            if (i == 0) {
                i = (drawable4.getIntrinsicHeight() * measuredWidth) / drawable4.getIntrinsicWidth();
            }
            drawable4.setBounds(0, 0, measuredWidth, i);
        }
        if (drawable != null) {
            if (i2 == 0) {
                i2 = (drawable.getIntrinsicWidth() * measuredHeight) / drawable.getIntrinsicHeight();
            }
            drawable.setBounds(0, 0, i2, measuredHeight);
        }
        if (drawable3 != null) {
            if (i2 == 0) {
                i2 = (drawable3.getIntrinsicWidth() * measuredHeight) / drawable3.getIntrinsicHeight();
            }
            drawable3.setBounds(0, 0, i2, measuredHeight);
        }
        super.setCompoundDrawables(drawable, drawable2, drawable3, drawable4);
    }

    @Override // android.widget.TextView
    public void setTextColor(@ColorInt int i) {
        super.setTextColor(i);
        auq();
    }

    private void auq() {
        Drawable[] compoundDrawables = getCompoundDrawables();
        for (Drawable drawable : compoundDrawables) {
            G(drawable);
        }
        super.setCompoundDrawables(compoundDrawables[0], compoundDrawables[1], compoundDrawables[2], compoundDrawables[3]);
    }

    public boolean aur() {
        return this.cVz;
    }

    public void setTintDrawableInTextColor(boolean z) {
        if (this.cVz == z) {
            return;
        }
        this.cVz = z;
        auq();
    }

    public ColorStateList getDrawableCompatTint() {
        return this.cVA;
    }

    public void setDrawableTint(@ColorInt int i) {
        if (this.cVA == ColorStateList.valueOf(i)) {
            return;
        }
        this.cVA = ColorStateList.valueOf(i);
        auq();
    }

    public void setDrawableTint(@Nullable ColorStateList colorStateList) {
        if (this.cVA == colorStateList) {
            return;
        }
        this.cVA = colorStateList;
        auq();
    }

    @Override // android.support.v7.widget.AppCompatTextView, android.widget.TextView, android.view.View
    protected void drawableStateChanged() {
        super.drawableStateChanged();
        if (this.cVz) {
            Drawable[] compoundDrawables = getCompoundDrawables();
            int length = compoundDrawables.length;
            boolean z = false;
            int i = 0;
            while (true) {
                if (i >= length) {
                    break;
                }
                if (compoundDrawables[i] != null) {
                    z = true;
                    break;
                }
                i++;
            }
            if (z) {
                auq();
            }
        }
    }

    @Override // android.view.View
    public boolean isFocused() {
        if (this.cVH) {
            return true;
        }
        return super.isFocused();
    }

    @Override // android.widget.TextView
    public void setCompoundDrawables(@Nullable Drawable drawable, @Nullable Drawable drawable2, @Nullable Drawable drawable3, @Nullable Drawable drawable4) {
        super.setCompoundDrawables(drawable, drawable2, drawable3, drawable4);
        auq();
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesRelative(@Nullable Drawable drawable, @Nullable Drawable drawable2, @Nullable Drawable drawable3, @Nullable Drawable drawable4) {
        super.setCompoundDrawablesRelative(drawable, drawable2, drawable3, drawable4);
        auq();
    }
}
