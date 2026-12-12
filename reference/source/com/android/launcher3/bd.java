package com.android.launcher3;

import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;

/* compiled from: StylusEventHelper.java */
/* loaded from: classes.dex */
public class bd {
    private boolean IH;
    private a II;
    private View mView;
    private final float rz;

    /* compiled from: StylusEventHelper.java */
    public interface a {
        boolean j(MotionEvent motionEvent);

        boolean k(MotionEvent motionEvent);
    }

    public bd(a aVar, View view) {
        this.II = aVar;
        this.mView = view;
        if (this.mView != null) {
            this.rz = ViewConfiguration.get(this.mView.getContext()).getScaledTouchSlop();
        } else {
            this.rz = ViewConfiguration.getTouchSlop();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public boolean l(MotionEvent motionEvent) {
        boolean m = m(motionEvent);
        switch (motionEvent.getAction()) {
            case 0:
                this.IH = m;
                if (this.IH) {
                    return this.II.j(motionEvent);
                }
                return false;
            case 1:
            case 3:
                if (this.IH) {
                    this.IH = false;
                    return this.II.k(motionEvent);
                }
                return false;
            case 2:
                if (!bf.pointInView(this.mView, motionEvent.getX(), motionEvent.getY(), this.rz)) {
                    return false;
                }
                if (!this.IH && m) {
                    this.IH = true;
                    return this.II.j(motionEvent);
                }
                if (this.IH && !m) {
                    this.IH = false;
                    return this.II.k(motionEvent);
                }
                return false;
            default:
                return false;
        }
    }

    public boolean mv() {
        return this.IH;
    }

    private static boolean m(MotionEvent motionEvent) {
        return motionEvent.getToolType(0) == 2 && (motionEvent.getButtonState() & 2) == 2;
    }
}
