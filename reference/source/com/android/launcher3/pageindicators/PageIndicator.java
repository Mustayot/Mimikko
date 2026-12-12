package com.android.launcher3.pageindicators;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.widget.FrameLayout;
import com.android.launcher3.dynamicui.b;

/* loaded from: classes.dex */
public abstract class PageIndicator extends FrameLayout {
    private a NT;
    protected boolean agD;
    protected int agE;

    public void a(b bVar) {
    }

    protected void sb() {
    }

    public void setActiveMarker(int i) {
    }

    public void setScroll(int i, int i2) {
    }

    public void setShouldAutoHide(boolean z) {
    }

    public PageIndicator(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.agD = true;
        this.agE = 1;
        setWillNotDraw(false);
    }

    public void setAnimateEnable(boolean z) {
        this.agD = z;
    }

    public void rZ() {
        this.agE++;
        sb();
    }

    public void sa() {
        this.agE--;
        sb();
    }

    public void setMarkersCount(int i) {
        this.agE = i;
        sb();
    }

    public a getCaretDrawable() {
        return this.NT;
    }

    public void setCaretDrawable(a aVar) {
        if (this.NT != null) {
            this.NT.setCallback(null);
        }
        this.NT = aVar;
        if (this.NT != null) {
            this.NT.setCallback(this);
        }
    }

    @Override // android.view.View
    protected boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == getCaretDrawable();
    }
}
