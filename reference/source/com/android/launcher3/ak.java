package com.android.launcher3;

import android.animation.TimeInterpolator;
import android.content.Context;
import android.view.ViewConfiguration;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;

/* compiled from: LauncherScroller.java */
/* loaded from: classes.dex */
public class ak {
    private static final int DW = 250;
    private static final int DX = 0;
    private static final int DY = 1;
    private static final float Ea = 0.35f;
    private static final float Eb = 0.5f;
    private static final float Ec = 1.0f;
    private static final float Ed = 0.175f;
    private static final float Ee = 0.35000002f;
    private static final int Ef = 100;
    private static float El;
    private static float Em;
    private int DF;
    private int DG;
    private int DH;
    private int DI;
    private int DJ;
    private int DK;
    private int DL;
    private int DM;
    private float DN;
    private float DQ;
    private float DR;
    private boolean DS;
    private float DT;
    private int DU;
    private float DV;
    private float Ei;
    private final float Ej;
    private float Ek;
    private int mDuration;
    private boolean mFinished;
    private TimeInterpolator mInterpolator;
    private int mMode;
    private long mStartTime;
    private int mStartX;
    private int mStartY;
    private float mVelocity;
    private static float DZ = (float) (Math.log(0.78d) / Math.log(0.9d));
    private static final float[] Eg = new float[101];
    private static final float[] Eh = new float[101];

    static {
        float f;
        float f2;
        float f3;
        float f4;
        float f5;
        float f6;
        float f7;
        float f8;
        float f9;
        float f10;
        float f11 = 0.0f;
        float f12 = 0.0f;
        for (int i = 0; i < 100; i++) {
            float f13 = i / 100.0f;
            float f14 = 1.0f;
            while (true) {
                f = 2.0f;
                f2 = ((f14 - f11) / 2.0f) + f11;
                f3 = 3.0f;
                f4 = 1.0f - f2;
                f5 = f2 * 3.0f * f4;
                f6 = f2 * f2 * f2;
                float f15 = (((f4 * Ed) + (f2 * Ee)) * f5) + f6;
                if (Math.abs(f15 - f13) < 1.0E-5d) {
                    break;
                } else if (f15 > f13) {
                    f14 = f2;
                } else {
                    f11 = f2;
                }
            }
            Eg[i] = (f5 * ((f4 * 0.5f) + f2)) + f6;
            float f16 = 1.0f;
            while (true) {
                f7 = ((f16 - f12) / f) + f12;
                f8 = 1.0f - f7;
                f9 = f7 * f3 * f8;
                f10 = f7 * f7 * f7;
                float f17 = (((f8 * 0.5f) + f7) * f9) + f10;
                if (Math.abs(f17 - f13) < 1.0E-5d) {
                    break;
                }
                if (f17 > f13) {
                    f16 = f7;
                } else {
                    f12 = f7;
                }
                f = 2.0f;
                f3 = 3.0f;
            }
            Eh[i] = (f9 * ((f8 * Ed) + (f7 * Ee))) + f10;
        }
        float[] fArr = Eg;
        Eh[100] = 1.0f;
        fArr[100] = 1.0f;
        El = 8.0f;
        Em = 1.0f;
        Em = 1.0f / v(1.0f);
    }

    public void setInterpolator(TimeInterpolator timeInterpolator) {
        this.mInterpolator = timeInterpolator;
    }

    public ak(Context context) {
        this(context, null);
    }

    public ak(Context context, Interpolator interpolator) {
        this(context, interpolator, context.getApplicationInfo().targetSdkVersion >= 11);
    }

    public ak(Context context, Interpolator interpolator, boolean z) {
        this.DV = ViewConfiguration.getScrollFriction();
        this.mFinished = true;
        this.mInterpolator = interpolator;
        this.Ej = context.getResources().getDisplayMetrics().density * 160.0f;
        this.Ei = r(ViewConfiguration.getScrollFriction());
        this.DS = z;
        this.Ek = r(0.84f);
    }

    public final void setFriction(float f) {
        this.Ei = r(f);
        this.DV = f;
    }

    private float r(float f) {
        return this.Ej * 386.0878f * f;
    }

    public final boolean isFinished() {
        return this.mFinished;
    }

    public final void forceFinished(boolean z) {
        this.mFinished = z;
    }

    public final int getDuration() {
        return this.mDuration;
    }

    public final int getCurrX() {
        return this.DL;
    }

    public final int getCurrY() {
        return this.DM;
    }

    public float getCurrVelocity() {
        return this.mMode == 1 ? this.DT : this.mVelocity - ((this.Ei * timePassed()) / 2000.0f);
    }

    public final int getStartX() {
        return this.mStartX;
    }

    public final int getStartY() {
        return this.mStartY;
    }

    public final int getFinalX() {
        return this.DF;
    }

    public final int getFinalY() {
        return this.DG;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public boolean computeScrollOffset() {
        float interpolation;
        if (this.mFinished) {
            return false;
        }
        int currentAnimationTimeMillis = (int) (AnimationUtils.currentAnimationTimeMillis() - this.mStartTime);
        if (currentAnimationTimeMillis < this.mDuration) {
            switch (this.mMode) {
                case 0:
                    float f = currentAnimationTimeMillis * this.DN;
                    if (this.mInterpolator == null) {
                        interpolation = v(f);
                    } else {
                        interpolation = this.mInterpolator.getInterpolation(f);
                    }
                    this.DL = this.mStartX + Math.round(this.DQ * interpolation);
                    this.DM = this.mStartY + Math.round(interpolation * this.DR);
                    break;
                case 1:
                    float f2 = currentAnimationTimeMillis / this.mDuration;
                    int i = (int) (f2 * 100.0f);
                    float f3 = 1.0f;
                    float f4 = 0.0f;
                    if (i < 100) {
                        float f5 = i / 100.0f;
                        int i2 = i + 1;
                        float f6 = Eg[i];
                        f4 = (Eg[i2] - f6) / ((i2 / 100.0f) - f5);
                        f3 = f6 + ((f2 - f5) * f4);
                    }
                    this.DT = ((f4 * this.DU) / this.mDuration) * 1000.0f;
                    this.DL = this.mStartX + Math.round((this.DF - this.mStartX) * f3);
                    this.DL = Math.min(this.DL, this.DI);
                    this.DL = Math.max(this.DL, this.DH);
                    this.DM = this.mStartY + Math.round(f3 * (this.DG - this.mStartY));
                    this.DM = Math.min(this.DM, this.DK);
                    this.DM = Math.max(this.DM, this.DJ);
                    if (this.DL == this.DF && this.DM == this.DG) {
                        this.mFinished = true;
                        break;
                    }
                    break;
            }
        } else {
            this.DL = this.DF;
            this.DM = this.DG;
            this.mFinished = true;
        }
        return true;
    }

    public void startScroll(int i, int i2, int i3, int i4) {
        startScroll(i, i2, i3, i4, 250);
    }

    public void startScroll(int i, int i2, int i3, int i4, int i5) {
        this.mMode = 0;
        this.mFinished = false;
        this.mDuration = i5;
        this.mStartTime = AnimationUtils.currentAnimationTimeMillis();
        this.mStartX = i;
        this.mStartY = i2;
        this.DF = i + i3;
        this.DG = i2 + i4;
        this.DQ = i3;
        this.DR = i4;
        this.DN = 1.0f / this.mDuration;
    }

    public void fling(int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        if (this.DS && !this.mFinished) {
            float currVelocity = getCurrVelocity();
            float f = this.DF - this.mStartX;
            float f2 = this.DG - this.mStartY;
            float hypot = (float) Math.hypot(f, f2);
            float f3 = (f / hypot) * currVelocity;
            float f4 = (f2 / hypot) * currVelocity;
            float f5 = i3;
            if (Math.signum(f5) == Math.signum(f3)) {
                float f6 = i4;
                if (Math.signum(f6) == Math.signum(f4)) {
                    i3 = (int) (f5 + f3);
                    i4 = (int) (f6 + f4);
                }
            }
        }
        this.mMode = 1;
        this.mFinished = false;
        float hypot2 = (float) Math.hypot(i3, i4);
        this.mVelocity = hypot2;
        this.mDuration = t(hypot2);
        this.mStartTime = AnimationUtils.currentAnimationTimeMillis();
        this.mStartX = i;
        this.mStartY = i2;
        float f7 = hypot2 == 0.0f ? 1.0f : i3 / hypot2;
        float f8 = hypot2 != 0.0f ? i4 / hypot2 : 1.0f;
        double u = u(hypot2);
        double signum = Math.signum(hypot2);
        Double.isNaN(signum);
        this.DU = (int) (signum * u);
        this.DH = i5;
        this.DI = i6;
        this.DJ = i7;
        this.DK = i8;
        double d = f7;
        Double.isNaN(d);
        this.DF = i + ((int) Math.round(d * u));
        this.DF = Math.min(this.DF, this.DI);
        this.DF = Math.max(this.DF, this.DH);
        double d2 = f8;
        Double.isNaN(d2);
        this.DG = i2 + ((int) Math.round(u * d2));
        this.DG = Math.min(this.DG, this.DK);
        this.DG = Math.max(this.DG, this.DJ);
    }

    private double s(float f) {
        return Math.log((Math.abs(f) * Ea) / (this.DV * this.Ek));
    }

    private int t(float f) {
        double s = s(f);
        double d = DZ;
        Double.isNaN(d);
        return (int) (Math.exp(s / (d - 1.0d)) * 1000.0d);
    }

    private double u(float f) {
        double s = s(f);
        double d = DZ;
        Double.isNaN(d);
        double d2 = this.DV * this.Ek;
        double d3 = DZ;
        Double.isNaN(d3);
        double exp = Math.exp((d3 / (d - 1.0d)) * s);
        Double.isNaN(d2);
        return d2 * exp;
    }

    static float v(float f) {
        float exp;
        float f2 = f * El;
        if (f2 < 1.0f) {
            exp = f2 - (1.0f - ((float) Math.exp(-f2)));
        } else {
            exp = ((1.0f - ((float) Math.exp(1.0f - f2))) * 0.63212055f) + 0.36787945f;
        }
        return exp * Em;
    }

    public void abortAnimation() {
        this.DL = this.DF;
        this.DM = this.DG;
        this.mFinished = true;
    }

    public void extendDuration(int i) {
        this.mDuration = timePassed() + i;
        this.DN = 1.0f / this.mDuration;
        this.mFinished = false;
    }

    public int timePassed() {
        return (int) (AnimationUtils.currentAnimationTimeMillis() - this.mStartTime);
    }

    public void setFinalX(int i) {
        this.DF = i;
        this.DQ = this.DF - this.mStartX;
        this.mFinished = false;
    }

    public void setFinalY(int i) {
        this.DG = i;
        this.DR = this.DG - this.mStartY;
        this.mFinished = false;
    }

    public boolean f(float f, float f2) {
        return !this.mFinished && Math.signum(f) == Math.signum((float) (this.DF - this.mStartX)) && Math.signum(f2) == Math.signum((float) (this.DG - this.mStartY));
    }
}
