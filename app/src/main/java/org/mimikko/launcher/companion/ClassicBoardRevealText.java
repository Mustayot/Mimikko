package org.mimikko.launcher.companion;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.SpannableString;
import android.text.TextPaint;
import android.text.style.CharacterStyle;
import android.text.style.ImageSpan;
import android.text.style.UpdateAppearance;
import android.util.AttributeSet;
import android.view.animation.LinearInterpolator;
import android.widget.TextView;

/** Original character-by-character Board fade: 100 ms steps, 200 ms per glyph. */
public final class ClassicBoardRevealText extends TextView {
    private ValueAnimator fade;

    public ClassicBoardRevealText(Context context, AttributeSet attrs) {
        super(context, attrs);
    }

    void show(CharSequence value, Drawable icon) {
        retireFade();
        final int textLength = value.length();
        final int length = textLength + (icon == null ? 0 : 1);
        if (length == 0) {
            setText("");
            return;
        }
        SpannableString text = new SpannableString(icon == null ? value : value + "\ufffc");
        final Glyph[] glyphs = new Glyph[textLength];
        for (int i = 0; i < textLength; i++) {
            glyphs[i] = new Glyph();
            text.setSpan(glyphs[i], i, i + 1, 17);
        }
        if (icon != null) {
            final int size = Math.round(getTextSize());
            icon.setBounds(0, 0, size, size);
            icon.setAlpha(0);
            text.setSpan(new ImageSpan(icon, ImageSpan.ALIGN_BOTTOM), length - 1, length, 33);
        }
        setText(text, BufferType.SPANNABLE);
        ValueAnimator next = ValueAnimator.ofFloat(0f, length + 1f);
        next.setDuration(length * 100L + 200L);
        next.setInterpolator(new LinearInterpolator());
        next.addUpdateListener(animation -> {
            if (fade != animation) return;
            float index = (Float) animation.getAnimatedValue();
            for (int i = 0; i < textLength; i++) glyphs[i].alpha = alpha(index, i);
            if (icon != null) icon.setAlpha(alpha(index, length - 1));
            invalidate();
        });
        fade = next;
        next.start();
    }

    private void retireFade() {
        ValueAnimator retired = fade;
        // Revoke ownership first; a previously queued update must not touch a new line.
        fade = null;
        if (retired != null) {
            retired.removeAllUpdateListeners();
            retired.removeAllListeners();
            retired.cancel();
        }
    }

    private static int alpha(float index, int glyph) {
        return (int) (Math.max(0f, Math.min(1f, (index - glyph) / 2f)) * 255f);
    }

    private static final class Glyph extends CharacterStyle implements UpdateAppearance {
        int alpha;
        @Override public void updateDrawState(TextPaint paint) {
            paint.setColor((paint.getColor() & 0x00ffffff) | alpha << 24);
        }
    }

    @Override protected void onDetachedFromWindow() {
        retireFade();
        setText("");
        super.onDetachedFromWindow();
    }
}
