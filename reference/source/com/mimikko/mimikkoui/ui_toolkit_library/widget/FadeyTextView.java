package com.mimikko.mimikkoui.ui_toolkit_library.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.support.v4.view.ViewCompat;
import android.support.v7.widget.AppCompatTextView;
import android.text.SpannableString;
import android.text.TextPaint;
import android.text.style.CharacterStyle;
import android.text.style.ImageSpan;
import android.text.style.UpdateAppearance;
import android.util.AttributeSet;
import android.view.animation.AnimationUtils;
import android.widget.TextView;

/* loaded from: classes2.dex */
public class FadeyTextView extends AppCompatTextView {
    private boolean cYP;
    private long cYU;
    private long cYV;
    private SpannableString cYW;
    private float cYX;
    private int cYY;
    private int cYZ;
    private boolean mAnimating;
    private CharSequence mText;

    public FadeyTextView(Context context) {
        super(context);
        this.cYU = 0L;
        this.cYV = 100L;
        this.mAnimating = false;
        this.cYW = new SpannableString("");
        this.mText = "";
        this.cYX = 0.2f;
        this.cYY = 40;
        this.cYZ = this.cYY * 5;
    }

    public FadeyTextView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.cYU = 0L;
        this.cYV = 100L;
        this.mAnimating = false;
        this.cYW = new SpannableString("");
        this.mText = "";
        this.cYX = 0.2f;
        this.cYY = 40;
        this.cYZ = this.cYY * 5;
    }

    public FadeyTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cYU = 0L;
        this.cYV = 100L;
        this.mAnimating = false;
        this.cYW = new SpannableString("");
        this.mText = "";
        this.cYX = 0.2f;
        this.cYY = 40;
        this.cYZ = this.cYY * 5;
    }

    public void setDurationPerLetter(long j) {
        this.cYV = j;
    }

    public void setForceToShow(boolean z) {
        this.cYP = z;
        invalidate();
    }

    public boolean isAnimating() {
        return this.mAnimating;
    }

    @Override // android.support.v7.widget.AppCompatTextView, android.widget.TextView
    public CharSequence getText() {
        return this.mText;
    }

    @Override // android.widget.TextView
    public void setText(CharSequence charSequence, TextView.BufferType bufferType) {
        this.mText = charSequence;
        int i = 0;
        this.cYP = false;
        this.cYW = new SpannableString(charSequence);
        for (a aVar : (a[]) this.cYW.getSpans(0, this.cYW.length(), a.class)) {
            this.cYW.removeSpan(aVar);
        }
        int length = this.cYW.length();
        while (i < length) {
            int i2 = i + 1;
            this.cYW.setSpan(new a(), i, i2, 17);
            i = i2;
        }
        super.setText(this.cYW, TextView.BufferType.SPANNABLE);
        this.mAnimating = true;
        this.cYU = AnimationUtils.currentAnimationTimeMillis();
        ViewCompat.postInvalidateOnAnimation(this);
    }

    @Override // android.widget.TextView, android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.mAnimating) {
            long currentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis() - this.cYU;
            a[] aVarArr = (a[]) this.cYW.getSpans(0, this.cYW.length(), a.class);
            ImageSpan[] imageSpanArr = (ImageSpan[]) this.cYW.getSpans(this.cYW.length() - 1, this.cYW.length(), ImageSpan.class);
            boolean z = imageSpanArr.length == 0;
            int length = z ? aVarArr.length : 1 + aVarArr.length;
            int i = 0;
            float f = 0.0f;
            while (true) {
                if (i >= length) {
                    break;
                }
                float l = l(currentAnimationTimeMillis, i);
                if (!z && i == length - 1) {
                    imageSpanArr[0].getDrawable().setAlpha((int) (l * 255.0f));
                    break;
                } else {
                    aVarArr[i].setAlpha(l);
                    i++;
                    f = l;
                }
            }
            if (currentAnimationTimeMillis < this.cYZ * length && f != 1.0f) {
                ViewCompat.postInvalidateOnAnimation(this);
            } else {
                this.mAnimating = false;
                postInvalidate();
            }
        }
        super.onDraw(canvas);
    }

    private float l(long j, int i) {
        if (this.cYP) {
            return 1.0f;
        }
        return Math.max(Math.min((Math.max(Math.min(j - (i * this.cYV), this.cYZ), 0L) / this.cYY) * this.cYX, 1.0f), 0.0f);
    }

    private class a extends CharacterStyle implements UpdateAppearance {
        private float mAlpha;

        private a() {
            this.mAlpha = 0.0f;
        }

        public void setAlpha(float f) {
            this.mAlpha = Math.max(Math.min(f, 1.0f), 0.0f);
        }

        @Override // android.text.style.CharacterStyle
        public void updateDrawState(TextPaint textPaint) {
            textPaint.setColor((((int) (this.mAlpha * 255.0f)) << 24) | (textPaint.getColor() & ViewCompat.MEASURED_SIZE_MASK));
        }
    }
}
