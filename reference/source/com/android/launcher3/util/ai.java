package com.android.launcher3.util;

import android.app.WallpaperManager;
import android.os.IBinder;
import android.util.Log;
import android.view.Choreographer;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import com.android.launcher3.Workspace;
import com.android.launcher3.bf;

/* compiled from: WallpaperOffsetInterpolator.java */
/* loaded from: classes.dex */
public class ai implements Choreographer.FrameCallback {
    private static final int ANIMATION_DURATION = 250;
    private static final String TAG = "WPOffsetInterpolator";
    private static final int anO = 4;
    private final WallpaperManager Io;
    private IBinder UR;
    private boolean anP;
    private boolean anT;
    private boolean anU;
    private long anV;
    private float anW;
    int anX;
    int anY;
    private boolean mAnimating;
    private final boolean mIsRtl;
    private final Workspace zQ;
    private float anQ = 0.0f;
    private float anR = 0.0f;
    private float anS = 0.5f;
    private final Choreographer mChoreographer = Choreographer.getInstance();
    private final Interpolator mInterpolator = new DecelerateInterpolator(1.5f);

    public ai(Workspace workspace) {
        this.zQ = workspace;
        this.Io = WallpaperManager.getInstance(workspace.getContext());
        this.mIsRtl = bf.b(workspace.getResources());
    }

    @Override // android.view.Choreographer.FrameCallback
    public void doFrame(long j) {
        aQ(false);
    }

    private void aQ(boolean z) {
        if (this.anT || z) {
            this.anT = false;
            if (!computeScrollOffset() || this.UR == null) {
                return;
            }
            try {
                this.Io.setWallpaperOffsets(this.UR, tn(), 0.5f);
                tr();
            } catch (IllegalArgumentException e) {
                Log.e(TAG, "Error updating wallpaper offset: " + e);
            }
        }
    }

    public void aR(boolean z) {
        this.anU = z;
    }

    public boolean ti() {
        return this.anU;
    }

    public boolean computeScrollOffset() {
        float f = this.anS;
        if (this.mAnimating) {
            long currentTimeMillis = System.currentTimeMillis() - this.anV;
            this.anS = this.anW + ((this.anR - this.anW) * this.mInterpolator.getInterpolation(currentTimeMillis / 250.0f));
            this.mAnimating = currentTimeMillis < 250;
        } else {
            this.anS = this.anR;
        }
        if (Math.abs(this.anS - this.anR) > 1.0E-7f) {
            ts();
        }
        return Math.abs(f - this.anS) > 1.0E-7f;
    }

    public float bJ(int i) {
        int nj;
        int i2;
        int tl = tl();
        if (this.anU || tl <= 1) {
            return this.mIsRtl ? 1.0f : 0.0f;
        }
        if (this.anP) {
            this.anY = tl;
        } else {
            this.anY = Math.max(4, tl);
        }
        if (this.mIsRtl) {
            i2 = this.zQ.nj();
            nj = (i2 + tl) - 1;
        } else {
            nj = this.zQ.nj();
            i2 = (nj + tl) - 1;
        }
        int am = this.zQ.am(i2) - this.zQ.am(nj);
        if (am == 0) {
            return 0.0f;
        }
        return (this.mIsRtl ? ((this.anY - 1) - (tl - 1)) / (this.anY - 1) : 0.0f) + (bf.b(((i - r5) - this.zQ.an(0)) / am, 0.0f, 1.0f) * ((tl - 1) / (this.anY - 1)));
    }

    private float tj() {
        return bJ(this.zQ.getScrollX());
    }

    private int tk() {
        return (this.zQ.getChildCount() - this.zQ.nj() < 4 || !this.zQ.mR()) ? 0 : 1;
    }

    private int tl() {
        return (this.zQ.getChildCount() - tk()) - this.zQ.nj();
    }

    public void tm() {
        aa(tj());
        aQ(true);
    }

    public float tn() {
        return this.anS;
    }

    public float tp() {
        return this.anR;
    }

    private void tq() {
        this.mAnimating = true;
        this.anW = this.anS;
        this.anV = System.currentTimeMillis();
    }

    private void tr() {
        float f = 1.0f / (this.anY - 1);
        if (f != this.anQ) {
            this.Io.setWallpaperOffsetSteps(f, 1.0f);
            this.anQ = f;
        }
    }

    public void aa(float f) {
        ts();
        this.anR = Math.max(0.0f, Math.min(f, 1.0f));
        if (tl() != this.anX) {
            if (this.anX > 0 && Float.compare(this.anS, this.anR) != 0) {
                tq();
            }
            this.anX = tl();
        }
    }

    private void ts() {
        if (this.anT) {
            return;
        }
        this.mChoreographer.postFrameCallback(this);
        this.anT = true;
    }

    public void tt() {
        this.anS = this.anR;
    }

    public void onResume() {
        this.anP = this.Io.getWallpaperInfo() != null;
        this.anQ = 0.0f;
    }

    public void a(IBinder iBinder) {
        this.UR = iBinder;
    }
}
