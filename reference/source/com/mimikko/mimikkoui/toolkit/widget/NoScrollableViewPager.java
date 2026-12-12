package com.mimikko.mimikkoui.toolkit.widget;

import android.content.Context;
import android.support.v4.view.ViewPager;
import android.util.AttributeSet;
import android.view.MotionEvent;

/* loaded from: classes2.dex */
public class NoScrollableViewPager extends ViewPager {
    private boolean cUR;

    public NoScrollableViewPager(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.cUR = false;
    }

    public NoScrollableViewPager(Context context) {
        super(context);
        this.cUR = false;
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // android.support.v4.view.ViewPager, android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (this.cUR) {
            return super.onInterceptTouchEvent(motionEvent);
        }
        return false;
    }

    @Override // android.support.v4.view.ViewPager, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (this.cUR) {
            return super.onTouchEvent(motionEvent);
        }
        return true;
    }

    public boolean isScrollable() {
        return this.cUR;
    }

    public void setIsScrollable(boolean z) {
        this.cUR = z;
    }
}
