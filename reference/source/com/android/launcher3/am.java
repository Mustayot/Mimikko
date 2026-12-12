package com.android.launcher3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.content.res.Resources;
import android.util.Log;
import android.util.Property;
import android.view.View;
import android.view.animation.AccelerateInterpolator;
import com.android.launcher3.Launcher;
import com.android.launcher3.Workspace;
import com.android.launcher3.ba;
import com.android.launcher3.widget.WidgetsContainerView;
import def.gl;
import def.gm;

/* compiled from: LauncherStateTransitionAnimation.java */
/* loaded from: classes.dex */
public class am {
    public static final int Fc = 0;
    public static final int Fd = 1;
    protected static final float Fe = 0.3f;
    public static final int Ff = 16;
    public static final String TAG = "LSTAnimation";
    protected com.android.launcher3.allapps.d Ac;
    protected AnimatorSet Fg;
    protected Launcher pD;

    /* JADX INFO: Access modifiers changed from: protected */
    /* compiled from: LauncherStateTransitionAnimation.java */
    public static class a {
        public final float Fq;

        public AnimatorListenerAdapter a(View view, View view2) {
            return null;
        }

        public float lu() {
            return 0.0f;
        }

        public void lv() {
        }

        public a(float f) {
            this.Fq = f;
        }
    }

    public am(Launcher launcher, com.android.launcher3.allapps.d dVar) {
        this.pD = launcher;
        this.Ac = dVar;
    }

    public void al(boolean z) {
        BaseContainerView jr = this.pD.jr();
        a(Workspace.State.NORMAL_HIDDEN, this.pD.jo(), jr, z, 1, new a(1.0f) { // from class: com.android.launcher3.am.1
            @Override // com.android.launcher3.am.a
            public float lu() {
                return am.this.pD.gT().vZ / 2;
            }

            @Override // com.android.launcher3.am.a
            public AnimatorListenerAdapter a(View view, final View view2) {
                return new AnimatorListenerAdapter() { // from class: com.android.launcher3.am.1.1
                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationStart(Animator animator) {
                        view2.setVisibility(4);
                    }

                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        view2.setVisibility(0);
                    }
                };
            }

            @Override // com.android.launcher3.am.a
            public void lv() {
                am.this.pD.gV().rg();
            }
        });
    }

    public void am(boolean z) {
        WidgetsContainerView js = this.pD.js();
        a(Workspace.State.OVERVIEW_HIDDEN, this.pD.jp(), js, z, 0, new a(Fe) { // from class: com.android.launcher3.am.3
            @Override // com.android.launcher3.am.a
            public void lv() {
                am.this.pD.gV().rg();
            }
        });
    }

    public void a(Launcher.State state, Workspace.State state2, Workspace.State state3, boolean z, Runnable runnable) {
        if (state3 != Workspace.State.NORMAL && state3 != Workspace.State.SPRING_LOADED && state3 != Workspace.State.OVERVIEW) {
            Log.e(TAG, "Unexpected call to startAnimationToWorkspace");
        }
        if (state == Launcher.State.APPS || state == Launcher.State.APPS_SPRING_LOADED || this.Ac.nW()) {
            a(state2, state3, z, 1, runnable);
        } else if (state == Launcher.State.WIDGETS || state == Launcher.State.WIDGETS_SPRING_LOADED) {
            a(state2, state3, z, runnable);
        } else {
            b(state2, state3, z, runnable);
        }
    }

    protected void a(Workspace.State state, View view, BaseContainerView baseContainerView, boolean z, int i, final a aVar) {
        AnimatorSet kt = ac.kt();
        Resources resources = this.pD.getResources();
        int integer = resources.getInteger(ba.k.config_overlayRevealTime);
        int integer2 = resources.getInteger(ba.k.config_overlaySlideRevealTime);
        int integer3 = resources.getInteger(ba.k.config_overlayItemsAlphaStagger);
        gl glVar = new gl();
        boolean z2 = view != null;
        bh();
        View contentView = baseContainerView.getContentView();
        a(state, z, z2, kt, glVar);
        if (!z || !z2) {
            if (state == Workspace.State.NORMAL_HIDDEN) {
                this.Ac.nY();
            }
            baseContainerView.setTranslationX(0.0f);
            baseContainerView.setTranslationY(0.0f);
            baseContainerView.setScaleX(1.0f);
            baseContainerView.setScaleY(1.0f);
            baseContainerView.setAlpha(1.0f);
            baseContainerView.setVisibility(0);
            contentView.setVisibility(0);
            aVar.lv();
            return;
        }
        if (i != 0) {
            if (i == 1) {
                kt.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.am.5
                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        am.this.lt();
                        aVar.lv();
                    }
                });
                boolean a2 = this.Ac.a(kt, integer2);
                b bVar = new b(kt, baseContainerView);
                this.Fg = kt;
                this.Fg.addListener(glVar);
                if (a2) {
                    baseContainerView.post(bVar);
                    return;
                } else {
                    bVar.run();
                    return;
                }
            }
            return;
        }
        final View revealView = baseContainerView.getRevealView();
        int measuredWidth = revealView.getMeasuredWidth() / 2;
        int measuredHeight = revealView.getMeasuredHeight() / 2;
        float hypot = (float) Math.hypot(measuredWidth, measuredHeight);
        revealView.setVisibility(0);
        revealView.setAlpha(0.0f);
        revealView.setTranslationY(0.0f);
        revealView.setTranslationX(0.0f);
        int[] b2 = bf.b(revealView, view);
        float f = aVar.Fq;
        float f2 = b2[0];
        float f3 = b2[1];
        ObjectAnimator ofPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(revealView, PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, f, 1.0f), PropertyValuesHolder.ofFloat((Property<?, Float>) View.TRANSLATION_Y, f3, 0.0f), PropertyValuesHolder.ofFloat((Property<?, Float>) View.TRANSLATION_X, f2, 0.0f));
        long j = integer;
        ofPropertyValuesHolder.setDuration(j);
        ofPropertyValuesHolder.setInterpolator(new ao(100, 0));
        glVar.addView(revealView);
        kt.play(ofPropertyValuesHolder);
        contentView.setVisibility(0);
        contentView.setAlpha(0.0f);
        contentView.setTranslationY(f3);
        glVar.addView(contentView);
        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(contentView, "translationY", f3, 0.0f);
        ofFloat.setDuration(j);
        ofFloat.setInterpolator(new ao(100, 0));
        long j2 = integer3;
        ofFloat.setStartDelay(j2);
        kt.play(ofFloat);
        ObjectAnimator ofFloat2 = ObjectAnimator.ofFloat(contentView, "alpha", 0.0f, 1.0f);
        ofFloat2.setDuration(j);
        ofFloat2.setInterpolator(new AccelerateInterpolator(1.5f));
        ofFloat2.setStartDelay(j2);
        kt.play(ofFloat2);
        float lu = aVar.lu();
        Animator.AnimatorListener a3 = aVar.a(revealView, view);
        if (bf.Jv) {
            Animator H = new gm(measuredWidth, measuredHeight, lu, hypot).H(revealView);
            H.setDuration(j);
            H.setInterpolator(new ao(100, 0));
            if (a3 != null) {
                H.addListener(a3);
            }
            kt.play(H);
        }
        kt.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.am.4
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                revealView.setVisibility(4);
                am.this.lt();
                aVar.lv();
            }
        });
        baseContainerView.bringToFront();
        baseContainerView.setVisibility(0);
        kt.addListener(glVar);
        baseContainerView.post(new b(kt, baseContainerView));
        this.Fg = kt;
    }

    protected void a(Workspace.State state, boolean z, boolean z2, AnimatorSet animatorSet, gl glVar) {
        Animator a2 = this.pD.a(state, z, glVar);
        if (z && z2 && a2 != null) {
            animatorSet.play(a2);
        }
    }

    protected void a(Workspace.State state, Workspace.State state2, boolean z, int i, Runnable runnable) {
        a(state, state2, this.pD.jo(), this.pD.jr(), z, i, runnable, new a(1.0f) { // from class: com.android.launcher3.am.6
            @Override // com.android.launcher3.am.a
            public float lu() {
                return am.this.pD.gT().vZ / 2;
            }

            @Override // com.android.launcher3.am.a
            public AnimatorListenerAdapter a(final View view, final View view2) {
                return new AnimatorListenerAdapter() { // from class: com.android.launcher3.am.6.1
                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationStart(Animator animator) {
                        view2.setVisibility(0);
                        view2.setAlpha(0.0f);
                    }

                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        view.setVisibility(4);
                        view2.setAlpha(1.0f);
                    }
                };
            }

            @Override // com.android.launcher3.am.a
            public void lv() {
                am.this.pD.gV().rg();
            }
        });
    }

    protected void a(Workspace.State state, Workspace.State state2, boolean z, Runnable runnable) {
        a(state, state2, this.pD.jp(), this.pD.js(), z, 0, runnable, new a(Fe) { // from class: com.android.launcher3.am.7
            @Override // com.android.launcher3.am.a
            public AnimatorListenerAdapter a(final View view, View view2) {
                return new AnimatorListenerAdapter() { // from class: com.android.launcher3.am.7.1
                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        view.setVisibility(4);
                    }
                };
            }

            @Override // com.android.launcher3.am.a
            public void lv() {
                am.this.pD.gV().rg();
            }
        });
    }

    protected void b(Workspace.State state, Workspace.State state2, boolean z, final Runnable runnable) {
        Workspace jt = this.pD.jt();
        gl glVar = new gl();
        AnimatorSet kt = ac.kt();
        bh();
        a(state2, z, z, kt, glVar);
        this.pD.gV().rg();
        if (z) {
            kt.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.am.8
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    if (runnable != null) {
                        runnable.run();
                    }
                    am.this.lt();
                }
            });
            kt.addListener(glVar);
            jt.post(new b(kt, null));
            this.Fg = kt;
            return;
        }
        if (runnable != null) {
            runnable.run();
        }
        this.Fg = null;
    }

    protected void a(Workspace.State state, Workspace.State state2, View view, final BaseContainerView baseContainerView, boolean z, int i, final Runnable runnable, final a aVar) {
        gl glVar;
        View view2;
        am amVar = this;
        AnimatorSet kt = ac.kt();
        Resources resources = amVar.pD.getResources();
        int integer = resources.getInteger(ba.k.config_overlayRevealTime);
        int integer2 = resources.getInteger(ba.k.config_overlaySlideRevealTime);
        int integer3 = resources.getInteger(ba.k.config_overlayItemsAlphaStagger);
        Workspace jt = amVar.pD.jt();
        View revealView = baseContainerView.getRevealView();
        View contentView = baseContainerView.getContentView();
        gl glVar2 = new gl();
        boolean z2 = view != null;
        bh();
        a(state2, z, z2, kt, glVar2);
        if (!z || !z2) {
            if (state == Workspace.State.NORMAL_HIDDEN) {
                amVar.Ac.nZ();
            }
            baseContainerView.setVisibility(8);
            aVar.lv();
            if (runnable != null) {
                runnable.run();
                return;
            }
            return;
        }
        if (i != 0) {
            if (i == 1) {
                glVar2.addView(contentView);
                kt.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.am.2
                    boolean canceled = false;

                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationCancel(Animator animator) {
                        this.canceled = true;
                    }

                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        if (this.canceled) {
                            return;
                        }
                        if (runnable != null) {
                            runnable.run();
                        }
                        am.this.lt();
                        aVar.lv();
                    }
                });
                boolean b2 = amVar.Ac.b(kt, integer2);
                b bVar = amVar.new b(kt, jt);
                amVar.Fg = kt;
                amVar.Fg.addListener(glVar2);
                if (b2) {
                    baseContainerView.post(bVar);
                    return;
                } else {
                    bVar.run();
                    return;
                }
            }
            return;
        }
        if (baseContainerView.getVisibility() == 0) {
            int measuredWidth = revealView.getMeasuredWidth() / 2;
            int measuredHeight = revealView.getMeasuredHeight() / 2;
            float hypot = (float) Math.hypot(measuredWidth, measuredHeight);
            revealView.setVisibility(0);
            revealView.setAlpha(1.0f);
            revealView.setTranslationY(0.0f);
            glVar = glVar2;
            glVar.addView(revealView);
            int[] b3 = bf.b(revealView, view);
            float f = b3[0];
            float f2 = b3[1];
            ao aoVar = new ao(100, 0);
            ObjectAnimator ofFloat = ObjectAnimator.ofFloat(revealView, "translationY", 0.0f, f2);
            long j = integer - 16;
            ofFloat.setDuration(j);
            long j2 = integer3 + 16;
            ofFloat.setStartDelay(j2);
            ofFloat.setInterpolator(aoVar);
            kt.play(ofFloat);
            ObjectAnimator ofFloat2 = ObjectAnimator.ofFloat(revealView, "translationX", 0.0f, f);
            ofFloat2.setDuration(j);
            ofFloat2.setStartDelay(j2);
            ofFloat2.setInterpolator(aoVar);
            kt.play(ofFloat2);
            if (aVar.Fq != 1.0f) {
                ObjectAnimator ofFloat3 = ObjectAnimator.ofFloat(revealView, "alpha", 1.0f, aVar.Fq);
                ofFloat3.setDuration(integer);
                ofFloat3.setInterpolator(aoVar);
                kt.play(ofFloat3);
            }
            view2 = contentView;
            glVar.addView(view2);
            ObjectAnimator ofFloat4 = ObjectAnimator.ofFloat(view2, "translationY", 0.0f, f2);
            view2.setTranslationY(0.0f);
            ofFloat4.setDuration(j);
            ofFloat4.setInterpolator(aoVar);
            ofFloat4.setStartDelay(j2);
            kt.play(ofFloat4);
            view2.setAlpha(1.0f);
            ObjectAnimator ofFloat5 = ObjectAnimator.ofFloat(view2, "alpha", 1.0f, 0.0f);
            ofFloat5.setDuration(100L);
            ofFloat5.setInterpolator(aoVar);
            kt.play(ofFloat5);
            ValueAnimator ofFloat6 = ValueAnimator.ofFloat(0.0f, 1.0f);
            amVar = this;
            ofFloat6.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.launcher3.am.9
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(ValueAnimator valueAnimator) {
                    am.this.pD.jq().px();
                }
            });
            kt.play(ofFloat6);
            if (bf.Jv) {
                float lu = aVar.lu();
                Animator.AnimatorListener a2 = aVar.a(revealView, view);
                Animator H = new gm(measuredWidth, measuredHeight, hypot, lu).H(revealView);
                H.setInterpolator(new ao(100, 0));
                H.setDuration(integer);
                H.setStartDelay(integer3);
                if (a2 != null) {
                    H.addListener(a2);
                }
                kt.play(H);
            }
        } else {
            glVar = glVar2;
            view2 = contentView;
        }
        final View view3 = view2;
        kt.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.am.10
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                baseContainerView.setVisibility(8);
                if (runnable != null) {
                    runnable.run();
                }
                if (view3 != null) {
                    view3.setTranslationX(0.0f);
                    view3.setTranslationY(0.0f);
                    view3.setAlpha(1.0f);
                }
                am.this.lt();
                aVar.lv();
            }
        });
        amVar.Fg = kt;
        amVar.Fg.addListener(glVar);
        baseContainerView.post(amVar.new b(kt, null));
    }

    protected void bh() {
        if (this.Fg != null) {
            this.Fg.setDuration(0L);
            this.Fg.cancel();
            this.Fg = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    public void lt() {
        this.Fg = null;
    }

    /* compiled from: LauncherStateTransitionAnimation.java */
    protected class b implements Runnable {
        private final AnimatorSet Fr;
        private final View Fs;

        public b(AnimatorSet animatorSet, View view) {
            this.Fr = animatorSet;
            this.Fs = view;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (am.this.Fg != this.Fr) {
                return;
            }
            if (this.Fs != null) {
                this.Fs.requestFocus();
            }
            this.Fr.start();
        }
    }
}
