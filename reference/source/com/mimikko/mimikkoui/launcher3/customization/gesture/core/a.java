package com.mimikko.mimikkoui.launcher3.customization.gesture.core;

import android.app.Activity;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import com.android.launcher3.AbstractFloatingView;
import com.android.launcher3.Launcher;
import com.android.launcher3.util.ae;
import com.mimikko.mimikkoui.launcher3.customization.workspace.MimikkoWorkspace;
import def.ayp;
import def.bgt;

/* compiled from: GestureScrollToController.java */
/* loaded from: classes2.dex */
public class a implements ae {
    public static final int MIN_DISTANCE_FOR_FLING = 25;
    public static final int MIN_FLING_VELOCITY = 400;
    private float anF;
    private float anG;
    private final com.mimikko.mimikkoui.launcher3.customization.a ckN;
    private int con;
    private ayp coo;
    private int mMinFlingVelocity;
    private VelocityTracker mVelocityTracker;

    public a(com.mimikko.mimikkoui.launcher3.customization.a aVar) {
        this.ckN = aVar;
        Activity activity = aVar.getActivity();
        this.con = bgt.dip2px(activity, 25.0f);
        this.mMinFlingVelocity = bgt.dip2px(activity, 400.0f);
    }

    public void a(ayp aypVar) {
        this.coo = aypVar;
    }

    @Override // com.android.launcher3.util.ae
    public boolean d(MotionEvent motionEvent) {
        int actionIndex = motionEvent.getActionIndex();
        motionEvent.getActionMasked();
        int pointerId = motionEvent.getPointerId(actionIndex);
        switch (motionEvent.getAction()) {
            case 1:
            case 3:
                if (this.mVelocityTracker == null) {
                    return false;
                }
                float x = this.anF - motionEvent.getX();
                float y = this.anG - motionEvent.getY();
                float yVelocity = this.mVelocityTracker.getYVelocity(pointerId);
                this.mVelocityTracker.recycle();
                this.mVelocityTracker = null;
                this.anF = 0.0f;
                this.anG = 0.0f;
                if (Math.abs(y) > this.con && Math.abs(yVelocity) > this.mMinFlingVelocity && Math.abs(x) < Math.abs(y) / 2.0f) {
                    if (this.coo != null) {
                        this.coo.lx(y <= 0.0f ? 1 : 0);
                    }
                    return true;
                }
                break;
            case 0:
            default:
                return false;
            case 2:
                if (this.mVelocityTracker == null) {
                    return false;
                }
                this.mVelocityTracker.addMovement(motionEvent);
                this.mVelocityTracker.computeCurrentVelocity(1000);
                return true;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:39:0x00ca A[RETURN] */
    @Override // com.android.launcher3.util.ae
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean e(MotionEvent motionEvent) {
        if (((MimikkoWorkspace) this.ckN.jt()).getCurrentPageScreenId() == -1001) {
            return false;
        }
        if (this.coo != null && !this.coo.isShowing() && (this.ckN.jt().nm() || AbstractFloatingView.b((Launcher) this.ckN.getActivity()) != null)) {
            return false;
        }
        int pointerId = motionEvent.getPointerId(motionEvent.getActionIndex());
        switch (motionEvent.getAction()) {
            case 0:
                if (this.mVelocityTracker == null) {
                    this.mVelocityTracker = VelocityTracker.obtain();
                } else {
                    this.mVelocityTracker.clear();
                }
                this.anF = motionEvent.getX();
                this.anG = motionEvent.getY();
                this.mVelocityTracker.addMovement(motionEvent);
                return false;
            case 1:
            case 3:
            default:
                return false;
            case 2:
                if (this.mVelocityTracker == null) {
                    return false;
                }
                if (this.anF == 0.0f && this.anG == 0.0f) {
                    return false;
                }
                float abs = Math.abs(this.anF - motionEvent.getX());
                float abs2 = Math.abs(this.anG - motionEvent.getY());
                this.mVelocityTracker.addMovement(motionEvent);
                this.mVelocityTracker.computeCurrentVelocity(1000);
                if (abs2 > this.con && Math.abs(this.mVelocityTracker.getYVelocity(pointerId)) > this.mMinFlingVelocity && abs < abs2 / 2.0f && motionEvent.getPointerCount() == 1) {
                    return true;
                }
                break;
        }
    }
}
