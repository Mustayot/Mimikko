package com.android.launcher3.folder;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import com.android.launcher3.ac;

/* compiled from: FolderPreviewItemAnim.java */
/* loaded from: classes.dex */
class d {
    private static g aaf = new g(0.0f, 0.0f, 0.0f, 0.0f);
    float aag;
    float aah;
    private ValueAnimator mValueAnimator;
    float ud;

    d(final h hVar, final g gVar, int i, int i2, int i3, int i4, int i5, final Runnable runnable) {
        hVar.a(i3, i4, aaf);
        this.ud = aaf.scale;
        this.aag = aaf.abl;
        this.aah = aaf.abm;
        hVar.a(i, i2, aaf);
        final float f = aaf.scale;
        final float f2 = aaf.abl;
        final float f3 = aaf.abm;
        this.mValueAnimator = ac.ofFloat(0.0f, 1.0f);
        this.mValueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.launcher3.folder.d.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                float animatedFraction = valueAnimator.getAnimatedFraction();
                gVar.abl = f2 + ((d.this.aag - f2) * animatedFraction);
                gVar.abm = f3 + ((d.this.aah - f3) * animatedFraction);
                gVar.scale = f + (animatedFraction * (d.this.ud - f));
                hVar.qR();
            }
        });
        this.mValueAnimator.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.folder.d.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (runnable != null) {
                    runnable.run();
                }
                gVar.abo = null;
            }
        });
        this.mValueAnimator.setDuration(i5);
    }

    public void start() {
        this.mValueAnimator.start();
    }

    public void cancel() {
        this.mValueAnimator.cancel();
    }

    public boolean a(d dVar) {
        return this.aah == dVar.aah && this.aag == dVar.aag && this.ud == dVar.ud;
    }
}
