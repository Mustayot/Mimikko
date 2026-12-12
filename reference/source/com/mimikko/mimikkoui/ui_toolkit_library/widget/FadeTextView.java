package com.mimikko.mimikkoui.ui_toolkit_library.widget;

import android.animation.ValueAnimator;
import android.content.Context;
import android.support.annotation.NonNull;
import android.support.v4.view.ViewCompat;
import android.support.v7.widget.AppCompatTextView;
import android.text.SpannableString;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.style.CharacterStyle;
import android.text.style.UpdateAppearance;
import android.util.AttributeSet;
import android.view.animation.LinearInterpolator;
import android.widget.TextView;
import def.bjj;

/* loaded from: classes2.dex */
public class FadeTextView extends AppCompatTextView {
    private static final String TAG = "FadeTextView";
    private static final int cYR = 100;
    private static final int cYS = 200;
    private static final float cYT = 2.0f;
    private boolean cYP;
    private SpannableString cYQ;
    private CharSequence mText;
    private ValueAnimator mValueAnimator;

    public FadeTextView(Context context) {
        super(context);
        this.mText = "";
        this.cYQ = new SpannableString("");
    }

    public FadeTextView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mText = "";
        this.cYQ = new SpannableString("");
    }

    public FadeTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mText = "";
        this.cYQ = new SpannableString("");
    }

    public void setForceToShow(boolean z) {
        this.cYP = z;
        invalidate();
    }

    @Override // android.support.v7.widget.AppCompatTextView, android.widget.TextView
    public CharSequence getText() {
        return this.mText;
    }

    @Override // android.widget.TextView
    public void setText(CharSequence charSequence, TextView.BufferType bufferType) {
        this.mText = charSequence;
        this.cYP = false;
        this.cYQ = t(charSequence);
        super.setText(this.cYQ, TextView.BufferType.SPANNABLE);
        avx();
    }

    @NonNull
    private SpannableString t(CharSequence charSequence) {
        if (TextUtils.isEmpty(charSequence)) {
            return new SpannableString("");
        }
        SpannableString spannableString = new SpannableString(charSequence);
        int i = 0;
        while (i < spannableString.length()) {
            int i2 = i + 1;
            bjj[] bjjVarArr = (bjj[]) spannableString.getSpans(i, i2, bjj.class);
            if (bjjVarArr != null && bjjVarArr.length > 0) {
                spannableString.removeSpan(bjjVarArr[0]);
                spannableString.setSpan(bjjVarArr[0], i, i2, 17);
            } else {
                spannableString.setSpan(new a(), i, i2, 17);
            }
            i = i2;
        }
        return spannableString;
    }

    private void avx() {
        if (this.mValueAnimator != null) {
            this.mValueAnimator.cancel();
        }
        final bjj[] bjjVarArr = (bjj[]) this.cYQ.getSpans(0, this.cYQ.length(), bjj.class);
        final int length = bjjVarArr.length;
        if (length == 0) {
            return;
        }
        this.mValueAnimator = new ValueAnimator();
        this.mValueAnimator.setInterpolator(new LinearInterpolator());
        this.mValueAnimator.setDuration((r2 * 100) + 200);
        this.mValueAnimator.setFloatValues(0.0f, (length - 1) + 2.0f);
        this.mValueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.widget.-$$Lambda$FadeTextView$ibGYB8Npuretj7P1PgGPii5Skag
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                FadeTextView.this.a(length, bjjVarArr, valueAnimator);
            }
        });
        this.mValueAnimator.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int i, bjj[] bjjVarArr, ValueAnimator valueAnimator) {
        float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        for (int i2 = 0; i2 < i; i2++) {
            bjjVarArr[i2].setAlpha(k(floatValue, i2));
        }
        invalidate();
    }

    private float k(float f, int i) {
        if (this.cYP) {
            return 1.0f;
        }
        return Math.max(Math.min((f - i) / 2.0f, 1.0f), 0.0f);
    }

    public boolean isAnimating() {
        return this.mValueAnimator != null && this.mValueAnimator.isRunning();
    }

    public static class a extends CharacterStyle implements UpdateAppearance, bjj {
        private float mAlpha = 0.0f;

        @Override // def.bjj
        public void setAlpha(float f) {
            this.mAlpha = Math.max(Math.min(f, 1.0f), 0.0f);
        }

        @Override // android.text.style.CharacterStyle
        public void updateDrawState(TextPaint textPaint) {
            textPaint.setColor((((int) (this.mAlpha * 255.0f)) << 24) | (textPaint.getColor() & ViewCompat.MEASURED_SIZE_MASK));
        }
    }
}
