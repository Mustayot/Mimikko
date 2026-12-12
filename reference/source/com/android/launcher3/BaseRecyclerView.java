package com.android.launcher3;

import android.content.Context;
import android.graphics.Canvas;
import android.support.v7.widget.RecyclerView;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.ViewGroup;
import android.widget.TextView;
import com.android.launcher3.ba;
import com.android.launcher3.views.RecyclerViewFastScroller;

/* loaded from: classes.dex */
public abstract class BaseRecyclerView extends RecyclerView implements RecyclerView.OnItemTouchListener {
    protected RecyclerViewFastScroller rq;

    public abstract void M(int i);

    protected abstract int getAvailableScrollHeight();

    public abstract int getCurrentScrollY();

    public boolean ha() {
        return true;
    }

    public void hb() {
    }

    public abstract String m(float f);

    @Override // android.support.v7.widget.RecyclerView.OnItemTouchListener
    public void onRequestDisallowInterceptTouchEvent(boolean z) {
    }

    public BaseRecyclerView(Context context) {
        this(context, null);
    }

    public BaseRecyclerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public BaseRecyclerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        addOnItemTouchListener(this);
    }

    @Override // android.support.v7.widget.RecyclerView, android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        ViewGroup viewGroup = (ViewGroup) getParent();
        this.rq = (RecyclerViewFastScroller) viewGroup.findViewById(ba.j.fast_scroller);
        this.rq.setRecyclerView(this, (TextView) viewGroup.findViewById(ba.j.fast_scroller_popup));
    }

    @Override // android.support.v7.widget.RecyclerView.OnItemTouchListener
    public boolean onInterceptTouchEvent(RecyclerView recyclerView, MotionEvent motionEvent) {
        return f(motionEvent);
    }

    @Override // android.support.v7.widget.RecyclerView.OnItemTouchListener
    public void onTouchEvent(RecyclerView recyclerView, MotionEvent motionEvent) {
        f(motionEvent);
    }

    private boolean f(MotionEvent motionEvent) {
        motionEvent.offsetLocation(getLeft() - this.rq.getLeft(), getTop() - this.rq.getTop());
        try {
            return this.rq.f(motionEvent);
        } finally {
            motionEvent.offsetLocation(-r0, -r1);
        }
    }

    public int getScrollbarTrackHeight() {
        return (getHeight() - getPaddingTop()) - getPaddingBottom();
    }

    protected int getAvailableScrollBarHeight() {
        return getScrollbarTrackHeight() - this.rq.getThumbHeight();
    }

    public RecyclerViewFastScroller getScrollBar() {
        return this.rq;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        M(0);
        super.dispatchDraw(canvas);
    }

    protected void h(int i, int i2) {
        if (i2 <= 0) {
            this.rq.setThumbOffsetY(-1);
        } else {
            this.rq.setThumbOffsetY((int) ((i / i2) * getAvailableScrollBarHeight()));
        }
    }
}
