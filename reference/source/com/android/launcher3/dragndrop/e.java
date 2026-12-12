package com.android.launcher3.dragndrop;

import android.graphics.PointF;
import android.os.SystemClock;
import android.view.DragEvent;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.ViewConfiguration;
import com.android.launcher3.ButtonDropTarget;
import com.android.launcher3.Launcher;
import com.android.launcher3.ba;
import com.android.launcher3.m;

/* compiled from: FlingToDeleteHelper.java */
/* loaded from: classes.dex */
public class e {
    private static final float WF = 35.0f;
    private final int WG;
    private ButtonDropTarget WH;
    private VelocityTracker mVelocityTracker;
    private final Launcher pD;

    public e(Launcher launcher) {
        this.pD = launcher;
        this.WG = launcher.getResources().getDimensionPixelSize(ba.g.drag_flingToDeleteMinVelocity);
    }

    public void s(MotionEvent motionEvent) {
        if (this.mVelocityTracker == null) {
            this.mVelocityTracker = VelocityTracker.obtain();
        }
        this.mVelocityTracker.addMovement(motionEvent);
    }

    public void b(long j, DragEvent dragEvent) {
        int i;
        int action = dragEvent.getAction();
        if (action != 4) {
            switch (action) {
                case 1:
                    i = 0;
                    break;
                case 2:
                    i = 2;
                    break;
                default:
                    return;
            }
        } else {
            i = 1;
        }
        MotionEvent obtain = MotionEvent.obtain(j, SystemClock.uptimeMillis(), i, dragEvent.getX(), dragEvent.getY(), 0);
        s(obtain);
        obtain.recycle();
    }

    public void releaseVelocityTracker() {
        if (this.mVelocityTracker != null) {
            this.mVelocityTracker.recycle();
            this.mVelocityTracker = null;
        }
    }

    public m pB() {
        return this.WH;
    }

    public Runnable j(m.a aVar) {
        PointF pC = pC();
        if (pC == null) {
            return null;
        }
        return new com.android.launcher3.util.f(aVar, pC, this.WH, this.pD);
    }

    private PointF pC() {
        if (this.WH == null) {
            this.WH = (ButtonDropTarget) this.pD.findViewById(ba.j.delete_target_text);
        }
        if (this.WH == null || !this.WH.hj()) {
            return null;
        }
        this.mVelocityTracker.computeCurrentVelocity(1000, ViewConfiguration.get(this.pD).getScaledMaximumFlingVelocity());
        PointF pointF = new PointF(this.mVelocityTracker.getXVelocity(), this.mVelocityTracker.getYVelocity());
        float f = 36.0f;
        if (this.mVelocityTracker.getYVelocity() < this.WG) {
            f = b(pointF, new PointF(0.0f, -1.0f));
        } else if (this.pD.gT().ih() && this.mVelocityTracker.getXVelocity() < this.WG) {
            f = b(pointF, new PointF(-1.0f, 0.0f));
        }
        if (f <= Math.toRadians(35.0d)) {
            return pointF;
        }
        return null;
    }

    private float b(PointF pointF, PointF pointF2) {
        return (float) Math.acos(((pointF.x * pointF2.x) + (pointF.y * pointF2.y)) / (pointF.length() * pointF2.length()));
    }
}
