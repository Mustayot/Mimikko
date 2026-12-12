package com.github.chrisbanes.photoview;

import android.content.Context;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.VelocityTracker;
import android.view.ViewConfiguration;

/* compiled from: CustomGestureDetector.java */
/* loaded from: classes.dex */
class c {
    private static final int INVALID_POINTER_ID = -1;
    private final ScaleGestureDetector aSd;
    private float aSe;
    private final float aSf;
    private d aSg;
    private final float akt;
    private float aoq;
    private boolean aor;
    private VelocityTracker mVelocityTracker;
    private int mActivePointerId = -1;
    private int aSc = 0;

    c(Context context, d dVar) {
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.aSf = viewConfiguration.getScaledMinimumFlingVelocity();
        this.akt = viewConfiguration.getScaledTouchSlop();
        this.aSg = dVar;
        this.aSd = new ScaleGestureDetector(context, new ScaleGestureDetector.OnScaleGestureListener() { // from class: com.github.chrisbanes.photoview.c.1
            @Override // android.view.ScaleGestureDetector.OnScaleGestureListener
            public boolean onScaleBegin(ScaleGestureDetector scaleGestureDetector) {
                return true;
            }

            @Override // android.view.ScaleGestureDetector.OnScaleGestureListener
            public void onScaleEnd(ScaleGestureDetector scaleGestureDetector) {
            }

            @Override // android.view.ScaleGestureDetector.OnScaleGestureListener
            public boolean onScale(ScaleGestureDetector scaleGestureDetector) {
                float scaleFactor = scaleGestureDetector.getScaleFactor();
                if (Float.isNaN(scaleFactor) || Float.isInfinite(scaleFactor)) {
                    return false;
                }
                c.this.aSg.f(scaleFactor, scaleGestureDetector.getFocusX(), scaleGestureDetector.getFocusY());
                return true;
            }
        });
    }

    private float v(MotionEvent motionEvent) {
        try {
            return motionEvent.getX(this.aSc);
        } catch (Exception unused) {
            return motionEvent.getX();
        }
    }

    private float w(MotionEvent motionEvent) {
        try {
            return motionEvent.getY(this.aSc);
        } catch (Exception unused) {
            return motionEvent.getY();
        }
    }

    public boolean GL() {
        return this.aSd.isInProgress();
    }

    public boolean isDragging() {
        return this.aor;
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        try {
            this.aSd.onTouchEvent(motionEvent);
            return x(motionEvent);
        } catch (IllegalArgumentException unused) {
            return true;
        }
    }

    private boolean x(MotionEvent motionEvent) {
        int action = motionEvent.getAction() & 255;
        if (action != 6) {
            switch (action) {
                case 0:
                    this.mActivePointerId = motionEvent.getPointerId(0);
                    this.mVelocityTracker = VelocityTracker.obtain();
                    if (this.mVelocityTracker != null) {
                        this.mVelocityTracker.addMovement(motionEvent);
                    }
                    this.aSe = v(motionEvent);
                    this.aoq = w(motionEvent);
                    this.aor = false;
                    break;
                case 1:
                    this.mActivePointerId = -1;
                    if (this.aor && this.mVelocityTracker != null) {
                        this.aSe = v(motionEvent);
                        this.aoq = w(motionEvent);
                        this.mVelocityTracker.addMovement(motionEvent);
                        this.mVelocityTracker.computeCurrentVelocity(1000);
                        float xVelocity = this.mVelocityTracker.getXVelocity();
                        float yVelocity = this.mVelocityTracker.getYVelocity();
                        if (Math.max(Math.abs(xVelocity), Math.abs(yVelocity)) >= this.aSf) {
                            this.aSg.c(this.aSe, this.aoq, -xVelocity, -yVelocity);
                        }
                    }
                    if (this.mVelocityTracker != null) {
                        this.mVelocityTracker.recycle();
                        this.mVelocityTracker = null;
                        break;
                    }
                    break;
                case 2:
                    float v = v(motionEvent);
                    float w = w(motionEvent);
                    float f = v - this.aSe;
                    float f2 = w - this.aoq;
                    if (!this.aor) {
                        this.aor = Math.sqrt((double) ((f * f) + (f2 * f2))) >= ((double) this.akt);
                    }
                    if (this.aor) {
                        this.aSg.r(f, f2);
                        this.aSe = v;
                        this.aoq = w;
                        if (this.mVelocityTracker != null) {
                            this.mVelocityTracker.addMovement(motionEvent);
                            break;
                        }
                    }
                    break;
                case 3:
                    this.mActivePointerId = -1;
                    if (this.mVelocityTracker != null) {
                        this.mVelocityTracker.recycle();
                        this.mVelocityTracker = null;
                        break;
                    }
                    break;
            }
        } else {
            int eB = l.eB(motionEvent.getAction());
            if (motionEvent.getPointerId(eB) == this.mActivePointerId) {
                int i = eB == 0 ? 1 : 0;
                this.mActivePointerId = motionEvent.getPointerId(i);
                this.aSe = motionEvent.getX(i);
                this.aoq = motionEvent.getY(i);
            }
        }
        this.aSc = motionEvent.findPointerIndex(this.mActivePointerId != -1 ? this.mActivePointerId : 0);
        return true;
    }
}
