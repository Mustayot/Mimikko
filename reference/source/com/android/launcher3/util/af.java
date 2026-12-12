package com.android.launcher3.util;

import android.graphics.Rect;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.TouchDelegate;
import android.view.View;

/* compiled from: TransformingTouchDelegate.java */
/* loaded from: classes.dex */
public class af extends TouchDelegate {
    private static final Rect KM = new Rect();
    private boolean anA;
    private final RectF anx;
    private final RectF any;
    private float anz;
    private boolean mDelegateTargeted;
    private View mDelegateView;

    public af(View view) {
        super(KM, view);
        this.mDelegateView = view;
        this.anx = new RectF();
        this.any = new RectF();
    }

    public void setBounds(int i, int i2, int i3, int i4) {
        this.anx.set(i, i2, i3, i4);
        tc();
    }

    public void Z(float f) {
        this.anz = f;
        tc();
    }

    private void tc() {
        this.any.set(this.anx);
        this.any.inset(-this.anz, -this.anz);
    }

    public void T(View view) {
        this.mDelegateView = view;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // android.view.TouchDelegate
    public boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z = true;
        switch (motionEvent.getAction()) {
            case 0:
                this.mDelegateTargeted = this.any.contains(motionEvent.getX(), motionEvent.getY());
                if (this.mDelegateTargeted) {
                    this.anA = !this.anx.contains(motionEvent.getX(), motionEvent.getY());
                    break;
                }
                z = false;
                break;
            case 1:
            case 3:
                z = this.mDelegateTargeted;
                this.mDelegateTargeted = false;
                break;
            case 2:
                z = this.mDelegateTargeted;
                break;
            default:
                z = false;
                break;
        }
        if (!z) {
            return false;
        }
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        if (this.anA) {
            motionEvent.setLocation(this.anx.centerX(), this.anx.centerY());
        } else {
            motionEvent.offsetLocation(-this.anx.left, -this.anx.top);
        }
        boolean dispatchTouchEvent = this.mDelegateView.dispatchTouchEvent(motionEvent);
        motionEvent.setLocation(x, y);
        return dispatchTouchEvent;
    }
}
