package com.yanzhenjie.loading;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.ImageView;

/* loaded from: classes2.dex */
public class LoadingView extends ImageView {
    private d dBZ;
    private c dCa;

    public LoadingView(Context context) {
        super(context);
    }

    public LoadingView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.dCa = new c(context);
        this.dBZ = new d(this.dCa);
        setImageDrawable(this.dBZ);
    }

    public void setCircleColors(int i, int i2, int i3) {
        this.dCa.setCircleColors(i, i2, i3);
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
        if (this.dBZ != null) {
            this.dBZ.start();
        }
    }

    private void arG() {
        if (this.dBZ != null) {
            this.dBZ.stop();
        }
    }
}
