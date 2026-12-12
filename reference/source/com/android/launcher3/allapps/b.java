package com.android.launcher3.allapps;

import android.animation.ObjectAnimator;
import android.view.animation.Interpolator;
import com.android.launcher3.Launcher;
import com.android.launcher3.ba;
import com.android.launcher3.compat.p;

/* compiled from: AllAppsCaretController.java */
/* loaded from: classes.dex */
public class b {
    private static final float NP = 0.015f;
    private static final float NQ = 0.5f;
    private static final float NR = 0.7f;
    private ObjectAnimator NS;
    private com.android.launcher3.pageindicators.a NT;
    private float NU;
    private boolean NV;
    private Launcher pD;

    public b(com.android.launcher3.pageindicators.a aVar, Launcher launcher) {
        this.pD = launcher;
        this.NT = aVar;
        long integer = launcher.getResources().getInteger(ba.k.config_caretAnimationDuration);
        Interpolator oU = p.oU();
        this.NS = ObjectAnimator.ofFloat(this.NT, "caretProgress", 0.0f);
        this.NS.setDuration(integer);
        this.NS.setInterpolator(oU);
    }

    public void a(float f, float f2, boolean z) {
        if (getThreshold() < f && f < 1.0f - getThreshold() && !this.pD.kc()) {
            this.NV = true;
            float max = Math.max(-1.0f, Math.min(f2 / 0.7f, 1.0f));
            this.NT.T(max);
            this.NU = max;
            H(0.0f);
            return;
        }
        if (z) {
            return;
        }
        if (f <= getThreshold()) {
            H(1.0f);
        } else if (f >= 1.0f - getThreshold()) {
            H(-1.0f);
        }
    }

    private void H(float f) {
        if (Float.compare(this.NU, f) == 0) {
            return;
        }
        if (this.NS.isRunning()) {
            this.NS.cancel();
        }
        this.NU = f;
        this.NS.setFloatValues(f);
        this.NS.start();
    }

    private float getThreshold() {
        if (this.pD.kc()) {
            return 0.5f;
        }
        if (this.NV) {
            return NP;
        }
        return 0.0f;
    }

    public void nM() {
        this.NV = false;
    }
}
