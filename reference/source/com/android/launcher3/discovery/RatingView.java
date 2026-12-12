package com.android.launcher3.discovery;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.drawable.ClipDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import com.android.launcher3.ba;

/* loaded from: classes.dex */
public class RatingView extends View {
    private static final float Ui = 0.9f;
    private static final int Uj = 10000;
    private static final int Uk = 5;
    private float TR;
    private final Drawable Ul;
    private final int Um;
    private final int Un;

    public RatingView(Context context) {
        this(context, null);
    }

    public RatingView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public RatingView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.Ul = getResources().getDrawable(ba.h.ic_star_rating, null);
        this.Um = 503316480;
        this.Un = -1979711488;
    }

    public void setRating(float f) {
        this.TR = Math.min(Math.max(f, 0.0f), 5.0f);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        a(canvas, 5.0f, this.Um);
        a(canvas, this.TR, this.Un);
    }

    private void a(Canvas canvas, float f, int i) {
        int i2 = getLayoutParams().width / 5;
        int i3 = (int) (i2 * Ui);
        int i4 = i2 - i3;
        int i5 = (int) f;
        float f2 = f - i5;
        for (int i6 = 0; i6 < i5; i6++) {
            int i7 = (i6 * i2) + i4;
            Drawable mutate = this.Ul.getConstantState().newDrawable().mutate();
            mutate.setTint(i);
            mutate.setBounds(i7, i4, i7 + i3, i4 + i3);
            mutate.draw(canvas);
        }
        if (f2 > 0.0f) {
            int i8 = (i5 * i2) + i4;
            ClipDrawable clipDrawable = new ClipDrawable(this.Ul, 3, 1);
            clipDrawable.setTint(i);
            clipDrawable.setLevel((int) (f2 * 10000.0f));
            clipDrawable.setBounds(i8, i4, i8 + i3, i3 + i4);
            clipDrawable.draw(canvas);
        }
    }
}
