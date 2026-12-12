package com.android.launcher3.views;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Region;
import android.support.v4.graphics.ColorUtils;
import android.util.AttributeSet;
import android.widget.TextView;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.ba;

/* loaded from: classes.dex */
public class DoubleShadowBubbleTextView extends BubbleTextView {
    private final ShadowInfo aoa;

    public DoubleShadowBubbleTextView(Context context) {
        this(context, null);
    }

    public DoubleShadowBubbleTextView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public DoubleShadowBubbleTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.aoa = new ShadowInfo(context, attributeSet, i);
        setShadowLayer(this.aoa.aob, 0.0f, 0.0f, this.aoa.ambientShadowColor);
    }

    @Override // com.android.launcher3.BubbleTextView, android.widget.TextView, android.view.View
    public void onDraw(Canvas canvas) {
        if (this.aoa.a(this)) {
            super.onDraw(canvas);
            return;
        }
        int alpha = Color.alpha(getCurrentTextColor());
        getPaint().setShadowLayer(this.aoa.aob, 0.0f, 0.0f, ColorUtils.setAlphaComponent(this.aoa.ambientShadowColor, alpha));
        d(canvas);
        canvas.save();
        canvas.clipRect(getScrollX(), getScrollY() + getExtendedPaddingTop(), getScrollX() + getWidth(), getScrollY() + getHeight(), Region.Op.INTERSECT);
        getPaint().setShadowLayer(this.aoa.aoc, 0.0f, this.aoa.aod, ColorUtils.setAlphaComponent(this.aoa.keyShadowColor, alpha));
        d(canvas);
        canvas.restore();
        e(canvas);
    }

    public static class ShadowInfo {
        public final int ambientShadowColor;
        public final float aob;
        public final float aoc;
        public final float aod;
        public final int keyShadowColor;

        public ShadowInfo(Context context, AttributeSet attributeSet, int i) {
            TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ba.s.ShadowInfo, i, 0);
            this.aob = obtainStyledAttributes.getDimension(ba.s.ShadowInfo_ambientShadowBlur, 0.0f);
            this.ambientShadowColor = obtainStyledAttributes.getColor(ba.s.ShadowInfo_ambientShadowColor, 0);
            this.aoc = obtainStyledAttributes.getDimension(ba.s.ShadowInfo_keyShadowBlur, 0.0f);
            this.aod = obtainStyledAttributes.getDimension(ba.s.ShadowInfo_keyShadowOffset, 0.0f);
            this.keyShadowColor = obtainStyledAttributes.getColor(ba.s.ShadowInfo_keyShadowColor, 0);
            obtainStyledAttributes.recycle();
        }

        public boolean a(TextView textView) {
            int alpha = Color.alpha(textView.getCurrentTextColor());
            int alpha2 = Color.alpha(this.keyShadowColor);
            int alpha3 = Color.alpha(this.ambientShadowColor);
            if (alpha == 0 || (alpha2 == 0 && alpha3 == 0)) {
                textView.getPaint().clearShadowLayer();
                return true;
            }
            if (alpha3 > 0) {
                textView.getPaint().setShadowLayer(this.aob, 0.0f, 0.0f, ColorUtils.setAlphaComponent(this.ambientShadowColor, alpha));
                return true;
            }
            if (alpha2 <= 0) {
                return false;
            }
            textView.getPaint().setShadowLayer(this.aoc, 0.0f, this.aod, ColorUtils.setAlphaComponent(this.keyShadowColor, alpha));
            return true;
        }
    }
}
