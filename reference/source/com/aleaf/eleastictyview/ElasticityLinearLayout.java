package com.aleaf.eleastictyview;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.Canvas;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.widget.LinearLayout;

/* loaded from: classes.dex */
public class ElasticityLinearLayout extends LinearLayout implements d {
    protected e lD;

    @Override // com.aleaf.eleastictyview.d
    public boolean ej() {
        return false;
    }

    public ElasticityLinearLayout(Context context) {
        this(context, null);
    }

    public ElasticityLinearLayout(Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ElasticityLinearLayout(Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.lD = new e(this);
        this.lD.a(attributeSet, i);
        setOrientation(getOrientation());
    }

    @Override // android.widget.LinearLayout
    public void setOrientation(int i) {
        super.setOrientation(i);
        if (this.lD != null) {
            this.lD.H("SpringLinearLayout setOrientation=" + i);
            this.lD.setOrientation(i == 0 ? 0 : 1);
        }
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (this.lD.eo() && this.lD.onInterceptTouchEvent(motionEvent)) {
            return true;
        }
        return super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (this.lD.eo()) {
            this.lD.onTouchEvent(motionEvent);
            return true;
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.lD.onDetachedFromWindow();
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.lD.eq();
    }

    @Override // android.view.View
    @SuppressLint({"MissingSuperCall"})
    public void draw(Canvas canvas) {
        this.lD.draw(canvas);
    }

    @Override // com.aleaf.eleastictyview.d
    public void c(Canvas canvas) {
        super.draw(canvas);
    }

    @Override // com.aleaf.eleastictyview.d
    public boolean b(MotionEvent motionEvent) {
        return super.onTouchEvent(motionEvent);
    }

    @Override // com.aleaf.eleastictyview.d
    public void ek() {
        super.awakenScrollBars();
    }
}
