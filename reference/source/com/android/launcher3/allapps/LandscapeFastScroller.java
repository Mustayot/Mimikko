package com.android.launcher3.allapps;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import com.android.launcher3.views.RecyclerViewFastScroller;

/* loaded from: classes.dex */
public class LandscapeFastScroller extends RecyclerViewFastScroller {
    @Override // com.android.launcher3.views.RecyclerViewFastScroller
    public boolean f(MotionEvent motionEvent) {
        return false;
    }

    public LandscapeFastScroller(Context context) {
        super(context);
    }

    public LandscapeFastScroller(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public LandscapeFastScroller(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        motionEvent.offsetLocation(0.0f, -this.aoA.getPaddingTop());
        if (super.f(motionEvent)) {
            getParent().requestDisallowInterceptTouchEvent(true);
        }
        motionEvent.offsetLocation(0.0f, this.aoA.getPaddingTop());
        return true;
    }

    @Override // com.android.launcher3.views.RecyclerViewFastScroller
    public boolean C(int i, int i2) {
        return i >= 0 && i < getWidth() && i2 >= 0 && i2 < getHeight();
    }
}
