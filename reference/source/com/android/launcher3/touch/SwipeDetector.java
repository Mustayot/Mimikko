package com.android.launcher3.touch;

import android.content.Context;
import android.graphics.PointF;
import android.support.annotation.NonNull;
import android.support.annotation.VisibleForTesting;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.view.animation.Interpolator;

/* loaded from: classes.dex */
public class SwipeDetector {
    private static final boolean DBG = false;
    private static final String TAG = "SwipeDetector";
    public static final int akg = 1;
    public static final int akh = 2;
    public static final int aki = 3;
    private static final float akj = 1200.0f;
    private static final float akk = 10.0f;
    public static final float akl = 1.0f;
    public static final float akm = 15.915494f;
    public static final a ako = new a() { // from class: com.android.launcher3.touch.SwipeDetector.1
        @Override // com.android.launcher3.touch.SwipeDetector.a
        float a(MotionEvent motionEvent, int i, PointF pointF) {
            return motionEvent.getY(i) - pointF.y;
        }

        @Override // com.android.launcher3.touch.SwipeDetector.a
        float b(MotionEvent motionEvent, int i, PointF pointF) {
            return Math.abs(motionEvent.getX(i) - pointF.x);
        }
    };
    public static final a akp = new a() { // from class: com.android.launcher3.touch.SwipeDetector.2
        @Override // com.android.launcher3.touch.SwipeDetector.a
        float a(MotionEvent motionEvent, int i, PointF pointF) {
            return motionEvent.getX(i) - pointF.x;
        }

        @Override // com.android.launcher3.touch.SwipeDetector.a
        float b(MotionEvent motionEvent, int i, PointF pointF) {
            return Math.abs(motionEvent.getY(i) - pointF.y);
        }
    };
    private int akf;
    private ScrollState akn;
    private final PointF akq;
    private final PointF akr;
    private final a aks;
    private final float akt;
    private final b aku;
    private long akv;
    private float akw;
    private float akx;
    private float aky;
    private boolean akz;
    protected int mActivePointerId;
    private float mVelocity;

    enum ScrollState {
        IDLE,
        DRAGGING,
        SETTLING
    }

    public static abstract class a {
        abstract float a(MotionEvent motionEvent, int i, PointF pointF);

        abstract float b(MotionEvent motionEvent, int i, PointF pointF);
    }

    public interface b {
        void aD(boolean z);

        void b(float f, boolean z);

        boolean j(float f, float f2);
    }

    private static float X(float f) {
        return f / (15.915494f + f);
    }

    private static float e(float f, float f2, float f3) {
        return ((1.0f - f3) * f) + (f3 * f2);
    }

    private void a(ScrollState scrollState) {
        if (scrollState == ScrollState.DRAGGING) {
            sB();
            if (this.akn == ScrollState.IDLE) {
                aP(false);
            } else if (this.akn == ScrollState.SETTLING) {
                aP(true);
            }
        }
        if (scrollState == ScrollState.SETTLING) {
            sD();
        }
        this.akn = scrollState;
    }

    public boolean sw() {
        return this.akn == ScrollState.DRAGGING || this.akn == ScrollState.SETTLING;
    }

    public boolean sx() {
        return this.akn == ScrollState.IDLE;
    }

    public boolean sy() {
        return this.akn == ScrollState.SETTLING;
    }

    public boolean sz() {
        return this.akn == ScrollState.DRAGGING;
    }

    public SwipeDetector(@NonNull Context context, @NonNull b bVar, @NonNull a aVar) {
        this(ViewConfiguration.get(context).getScaledTouchSlop(), bVar, aVar);
    }

    @VisibleForTesting
    protected SwipeDetector(float f, @NonNull b bVar, @NonNull a aVar) {
        this.mActivePointerId = -1;
        this.akn = ScrollState.IDLE;
        this.akq = new PointF();
        this.akr = new PointF();
        this.akt = f;
        this.aku = bVar;
        this.aks = aVar;
    }

    public void d(int i, boolean z) {
        this.akf = i;
        this.akz = z;
    }

    private boolean a(MotionEvent motionEvent, int i) {
        if (Math.max(this.aks.b(motionEvent, i, this.akq), this.akt) > Math.abs(this.akx)) {
            return false;
        }
        return ((this.akf & 2) > 0 && this.akx > 0.0f) || ((this.akf & 1) > 0 && this.akx < 0.0f);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 6) {
            switch (actionMasked) {
                case 0:
                    this.mActivePointerId = motionEvent.getPointerId(0);
                    this.akq.set(motionEvent.getX(), motionEvent.getY());
                    this.akr.set(this.akq);
                    this.akw = 0.0f;
                    this.akx = 0.0f;
                    this.mVelocity = 0.0f;
                    if (this.akn == ScrollState.SETTLING && this.akz) {
                        a(ScrollState.DRAGGING);
                        break;
                    }
                    break;
                case 1:
                case 3:
                    if (this.akn == ScrollState.DRAGGING) {
                        a(ScrollState.SETTLING);
                        break;
                    }
                    break;
                case 2:
                    int findPointerIndex = motionEvent.findPointerIndex(this.mActivePointerId);
                    if (findPointerIndex != -1) {
                        this.akx = this.aks.a(motionEvent, findPointerIndex, this.akq);
                        a(this.aks.a(motionEvent, findPointerIndex, this.akr), motionEvent.getEventTime());
                        if (this.akn != ScrollState.DRAGGING && a(motionEvent, findPointerIndex)) {
                            a(ScrollState.DRAGGING);
                        }
                        if (this.akn == ScrollState.DRAGGING) {
                            sC();
                        }
                        this.akr.set(motionEvent.getX(findPointerIndex), motionEvent.getY(findPointerIndex));
                        break;
                    }
                    break;
            }
        } else {
            int actionIndex = motionEvent.getActionIndex();
            if (motionEvent.getPointerId(actionIndex) == this.mActivePointerId) {
                int i = actionIndex == 0 ? 1 : 0;
                this.akq.set(motionEvent.getX(i) - (this.akr.x - this.akq.x), motionEvent.getY(i) - (this.akr.y - this.akq.y));
                this.akr.set(motionEvent.getX(i), motionEvent.getY(i));
                this.mActivePointerId = motionEvent.getPointerId(i);
            }
        }
        return true;
    }

    public void sA() {
        a(ScrollState.IDLE);
    }

    private boolean aP(boolean z) {
        this.aku.aD(!z);
        return true;
    }

    private void sB() {
        if (this.akn == ScrollState.SETTLING && this.akz) {
            this.aky = 0.0f;
        }
        if (this.akx > 0.0f) {
            this.aky = this.akt;
        } else {
            this.aky = -this.akt;
        }
    }

    private boolean sC() {
        if (this.akx == this.akw) {
            return true;
        }
        this.akw = this.akx;
        return this.aku.j(this.akx - this.aky, this.mVelocity);
    }

    private void sD() {
        this.aku.b(this.mVelocity, Math.abs(this.mVelocity) > 1.0f);
    }

    public float a(float f, long j) {
        long j2 = this.akv;
        this.akv = j;
        float f2 = this.akv - j2;
        float f3 = f2 > 0.0f ? f / f2 : 0.0f;
        if (Math.abs(this.mVelocity) < 0.001f) {
            this.mVelocity = f3;
        } else {
            this.mVelocity = e(this.mVelocity, f3, X(f2));
        }
        return this.mVelocity;
    }

    public static long p(float f, float f2) {
        float max = Math.max(2.0f, Math.abs(f * 0.5f));
        return (long) Math.max(100.0f, (akj / max) * Math.max(0.2f, f2));
    }

    public static class c implements Interpolator {
        boolean akA;

        public void Y(float f) {
            this.akA = f > 10.0f;
        }

        @Override // android.animation.TimeInterpolator
        public float getInterpolation(float f) {
            float f2 = f - 1.0f;
            float f3 = f2 * f2;
            float f4 = f2 * f3;
            if (this.akA) {
                f4 *= f3;
            }
            return f4 + 1.0f;
        }
    }
}
