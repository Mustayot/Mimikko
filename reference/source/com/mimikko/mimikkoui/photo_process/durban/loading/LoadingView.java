package com.mimikko.mimikkoui.photo_process.durban.loading;

import android.content.Context;
import android.support.v7.widget.AppCompatImageView;
import android.util.AttributeSet;
import android.view.View;

/* loaded from: classes2.dex */
public class LoadingView extends AppCompatImageView {
    private c cIM;
    private b cIN;

    public LoadingView(Context context) {
        super(context);
    }

    public LoadingView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.cIN = new b(context);
        this.cIM = new c(this.cIN);
        setImageDrawable(this.cIM);
    }

    public void setCircleColors(int i, int i2, int i3) {
        this.cIN.setCircleColors(i, i2, i3);
    }

    @Override // android.widget.ImageView, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        adm();
    }

    @Override // android.widget.ImageView, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        arG();
    }

    @Override // android.view.View
    protected void onVisibilityChanged(View view, int i) {
        super.onVisibilityChanged(view, i);
        if (i == 0) {
            adm();
        } else {
            arG();
        }
    }

    private void adm() {
        if (this.cIM != null) {
            this.cIM.start();
        }
    }

    private void arG() {
        if (this.cIM != null) {
            this.cIM.stop();
        }
    }
}
