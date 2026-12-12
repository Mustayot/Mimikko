/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayb
 * 原始类名 : MimikkoLauncherStateTransitionAnimation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.support.v4.view.animation.LinearOutSlowInInterpolator;
import android.util.Log;
import android.util.Property;
import android.view.View;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import com.android.launcher3.BaseContainerView;
import com.android.launcher3.Launcher;
import com.android.launcher3.Workspace;
import com.android.launcher3.am;
import com.android.launcher3.ba;
import com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher;
import com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView;
import com.mimikko.mimikkoui.launcher3.customization.overpanel.BottomPage;

/* compiled from: MimikkoLauncherStateTransitionAnimation.java */
/* loaded from: classes3.dex */
public class MimikkoLauncherStateTransitionAnimation extends com.android.launcher3.am {
    private int cku;
    private int ckv;
    private int ckw;

    public ayb(Launcher launcher, com.android.launcher3.allapps.d dVar) {
        super(launcher, dVar);
        this.cku = launcher.getResources().getInteger(ba.k.config_overlayTransitionTime);
        this.ckv = launcher.getResources().getInteger(ba.k.config_mimikko_applist_animation_duration);
        this.ckw = bhk.gm(this.pD);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r8v1 */
    /* JADX WARN: Type inference failed for: r8v14 */
    /* JADX WARN: Type inference failed for: r8v2, types: [boolean, int] */
    public void a(Launcher.State state, boolean z, final Runnable runnable) {
        ?? r8 = state == Launcher.State.LAUNCHER_MENU ? 1 : 0;
        BottomPage bottomPage = (BottomPage) this.pD.jv();
        Workspace jt = this.pD.jt();
        bh();
        if (r8 != 0) {
            jt.lM();
            bottomPage.bringToFront();
        } else {
            jt.lL();
        }
        a(r8 != 0 ? Workspace.State.NORMAL_HIDDEN : Workspace.State.NORMAL);
        if (!z) {
            if (r8 != 0) {
                bottomPage.setAlpha(1.0f);
                bottomPage.dT(true);
                if (runnable != null) {
                    runnable.run();
                    return;
                }
                return;
            }
            bottomPage.setAlpha(0.0f);
            bottomPage.dT(false);
            return;
        }
        gl glVar = new AnimationLayerSet();
        this.Fg = com.android.launcher3.ac.kt();
        Animator dJ = bottomPage.dJ(r8);
        dJ.setDuration(this.cku);
        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(bottomPage, (Property<BottomPage, Float>) View.ALPHA, (float) r8);
        ofFloat.addListener(new com.android.launcher3.c(bottomPage, true));
        ofFloat.setDuration(this.cku);
        glVar.addView(bottomPage);
        if (r8 != 0) {
            dJ.setInterpolator(new DecelerateInterpolator(2.0f));
            this.Fg.play(dJ);
            ofFloat.setInterpolator(new DecelerateInterpolator(2.0f));
            ofFloat.addListener(new AnimatorListenerAdapter() { // from class: def.ayb.1
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    if (runnable != null) {
                        runnable.run();
                    }
                }
            });
            this.Fg.play(ofFloat);
        } else {
            dJ.setInterpolator(null);
            this.Fg.play(dJ);
        }
        this.Fg.addListener(glVar);
        bottomPage.post(new PathKeyframe.b(this.Fg, bottomPage));
    }

    public void dy(boolean z) {
        a(this.pD.jp(), this.pD.js(), z, 0, (Runnable) null, new PathKeyframe.a(0.3f) { // from class: def.ayb.3
            @Override // com.android.launcher3.am.a
            public AnimatorListenerAdapter a(final View view, View view2) {
                return new AnimatorListenerAdapter() { // from class: def.ayb.3.1
                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        view.setVisibility(4);
                    }
                };
            }

            @Override // com.android.launcher3.am.a
            public void lv() {
                ayb.this.pD.gV().rg();
            }
        });
    }

    protected void a(View view, final BaseContainerView baseContainerView, boolean z, int i, final Runnable runnable, final am.a aVar) {
        ayb aybVar = this;
        AnimatorSet kt = com.android.launcher3.ac.kt();
        Resources resources = aybVar.pD.getResources();
        int integer = resources.getInteger(ba.k.config_overlayRevealTime);
        int integer2 = resources.getInteger(ba.k.config_overlayItemsAlphaStagger);
        View revealView = baseContainerView.getRevealView();
        final View contentView = baseContainerView.getContentView();
        gl glVar = new AnimationLayerSet();
        boolean z2 = view != null;
        bh();
        aybVar.a(Workspace.State.NORMAL);
        if (!z || !z2) {
            aybVar.Ac.nZ();
            baseContainerView.setVisibility(8);
            aVar.lv();
            if (runnable != null) {
                runnable.run();
                return;
            }
            return;
        }
        if (i == 0) {
            if (baseContainerView.getVisibility() == 0) {
                int measuredWidth = revealView.getMeasuredWidth() / 2;
                int measuredHeight = revealView.getMeasuredHeight() / 2;
                float hypot = (float) Math.hypot(measuredWidth, measuredHeight);
                revealView.setVisibility(0);
                revealView.setAlpha(1.0f);
                revealView.setTranslationY(0.0f);
                glVar.addView(revealView);
                int[] b = com.android.launcher3.bf.b(revealView, view);
                float f = b[0];
                float f2 = b[1];
                com.android.launcher3.ao aoVar = new com.android.launcher3.ao(100, 0);
                ObjectAnimator ofFloat = ObjectAnimator.ofFloat(revealView, "translationY", 0.0f, f2);
                long j = integer - 16;
                ofFloat.setDuration(j);
                long j2 = integer2 + 16;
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
                glVar.addView(contentView);
                ObjectAnimator ofFloat4 = ObjectAnimator.ofFloat(contentView, "translationY", 0.0f, f2);
                contentView.setTranslationY(0.0f);
                ofFloat4.setDuration(j);
                ofFloat4.setInterpolator(aoVar);
                ofFloat4.setStartDelay(j2);
                kt.play(ofFloat4);
                contentView.setAlpha(1.0f);
                ObjectAnimator ofFloat5 = ObjectAnimator.ofFloat(contentView, "alpha", 1.0f, 0.0f);
                ofFloat5.setDuration(100L);
                ofFloat5.setInterpolator(aoVar);
                kt.play(ofFloat5);
                ValueAnimator ofFloat6 = ValueAnimator.ofFloat(0.0f, 1.0f);
                aybVar = this;
                ofFloat6.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: def.ayb.4
                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public void onAnimationUpdate(ValueAnimator valueAnimator) {
                        ayb.this.pD.jq().px();
                    }
                });
                kt.play(ofFloat6);
                if (com.android.launcher3.bf.Jv) {
                    float lu = aVar.lu();
                    AnimatorListenerAdapter a = aVar.a(revealView, view);
                    ValueAnimator H = new CircleRevealOutlineProvider(measuredWidth, measuredHeight, hypot, lu).H(revealView);
                    H.setInterpolator(new com.android.launcher3.ao(100, 0));
                    H.setDuration(integer);
                    H.setStartDelay(integer2);
                    if (a != null) {
                        H.addListener(a);
                    }
                    kt.play(H);
                }
            }
            kt.addListener(new AnimatorListenerAdapter() { // from class: def.ayb.5
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    baseContainerView.setVisibility(8);
                    if (runnable != null) {
                        runnable.run();
                    }
                    if (contentView != null) {
                        contentView.setTranslationX(0.0f);
                        contentView.setTranslationY(0.0f);
                        contentView.setAlpha(1.0f);
                    }
                    ayb.this.lt();
                    aVar.lv();
                }
            });
            aybVar.Fg = kt;
            aybVar.Fg.addListener(glVar);
            baseContainerView.post(new PathKeyframe.b(kt, null));
        }
    }

    protected void a(View view, BaseContainerView baseContainerView, boolean z, int i, final am.a aVar) {
        AnimatorSet kt = com.android.launcher3.ac.kt();
        Resources resources = this.pD.getResources();
        int integer = resources.getInteger(ba.k.config_overlayRevealTime);
        int integer2 = resources.getInteger(ba.k.config_overlayItemsAlphaStagger);
        gl glVar = new AnimationLayerSet();
        boolean z2 = view != null;
        bh();
        View contentView = baseContainerView.getContentView();
        a(Workspace.State.LAUNCHER_MENU_HIDE);
        if (!z || !z2) {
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
        if (i == 0) {
            final View revealView = baseContainerView.getRevealView();
            int measuredWidth = revealView.getMeasuredWidth() / 2;
            int measuredHeight = revealView.getMeasuredHeight() / 2;
            float hypot = (float) Math.hypot(measuredWidth, measuredHeight);
            revealView.setVisibility(0);
            revealView.setAlpha(0.0f);
            revealView.setTranslationY(0.0f);
            revealView.setTranslationX(0.0f);
            int[] b = com.android.launcher3.bf.b(revealView, view);
            float f = aVar.Fq;
            float f2 = b[0];
            float f3 = b[1];
            ObjectAnimator ofPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(revealView, PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, f, 1.0f), PropertyValuesHolder.ofFloat((Property<?, Float>) View.TRANSLATION_Y, f3, 0.0f), PropertyValuesHolder.ofFloat((Property<?, Float>) View.TRANSLATION_X, f2, 0.0f));
            long j = integer;
            ofPropertyValuesHolder.setDuration(j);
            ofPropertyValuesHolder.setInterpolator(new com.android.launcher3.ao(100, 0));
            glVar.addView(revealView);
            kt.play(ofPropertyValuesHolder);
            contentView.setVisibility(0);
            contentView.setAlpha(0.0f);
            contentView.setTranslationY(f3);
            glVar.addView(contentView);
            ObjectAnimator ofFloat = ObjectAnimator.ofFloat(contentView, "translationY", f3, 0.0f);
            ofFloat.setDuration(j);
            ofFloat.setInterpolator(new com.android.launcher3.ao(100, 0));
            long j2 = integer2;
            ofFloat.setStartDelay(j2);
            kt.play(ofFloat);
            ObjectAnimator ofFloat2 = ObjectAnimator.ofFloat(contentView, "alpha", 0.0f, 1.0f);
            ofFloat2.setDuration(j);
            ofFloat2.setInterpolator(new AccelerateInterpolator(1.5f));
            ofFloat2.setStartDelay(j2);
            kt.play(ofFloat2);
            float lu = aVar.lu();
            AnimatorListenerAdapter a = aVar.a(revealView, view);
            if (com.android.launcher3.bf.Jv) {
                ValueAnimator H = new CircleRevealOutlineProvider(measuredWidth, measuredHeight, lu, hypot).H(revealView);
                H.setDuration(j);
                H.setInterpolator(new com.android.launcher3.ao(100, 0));
                if (a != null) {
                    H.addListener(a);
                }
                kt.play(H);
            }
            kt.addListener(new AnimatorListenerAdapter() { // from class: def.ayb.6
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    revealView.setVisibility(4);
                    ayb.this.lt();
                    aVar.lv();
                }
            });
            baseContainerView.bringToFront();
            baseContainerView.setVisibility(0);
            kt.addListener(glVar);
            baseContainerView.post(new PathKeyframe.b(kt, baseContainerView));
            this.Fg = kt;
        }
    }

    private void a(Workspace.State state) {
        ((MimikkoLauncher) this.pD).b(state);
    }

    @Override // com.android.launcher3.am
    public void al(boolean z) {
        a(true, Workspace.State.NORMAL, Workspace.State.NORMAL_HIDDEN, z, (Runnable) null);
    }

    @Override // com.android.launcher3.am
    protected void a(Workspace.State state, Workspace.State state2, boolean z, int i, Runnable runnable) {
        b(false, state, state2, z, runnable);
    }

    private void a(boolean z, final Workspace.State state, final Workspace.State state2, boolean z2, final Runnable runnable) {
        AnimatorSet kt = com.android.launcher3.ac.kt();
        gl glVar = new AnimationLayerSet();
        bh();
        a(state2, z2, true, kt, glVar);
        int i = z2 ? this.ckv : 0;
        final MimikkoAllAppsContainerView mimikkoAllAppsContainerView = (MimikkoAllAppsContainerView) this.pD.jr();
        View appListContainer = mimikkoAllAppsContainerView.getAppListContainer();
        appListContainer.setScaleX(1.0f);
        appListContainer.setScaleY(1.0f);
        if (z) {
            mimikkoAllAppsContainerView.getCurrentLauncherBackgroundWithoutSelf();
            appListContainer.setAlpha(0.0f);
            mimikkoAllAppsContainerView.setVisibility(0);
            mimikkoAllAppsContainerView.bringToFront();
        }
        int i2 = this.ckw / 4;
        ObjectAnimator ofPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(appListContainer, PropertyValuesHolder.ofFloat((Property<?, Float>) View.TRANSLATION_Y, z ? i2 : 0.0f, z ? 0.0f : i2), PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, z ? 0.0f : 1.0f, z ? 1.0f : 0.0f));
        if (z) {
            ofPropertyValuesHolder.setInterpolator(new LinearOutSlowInInterpolator());
        } else {
            ofPropertyValuesHolder.setInterpolator(new LinearOutSlowInInterpolator());
            ofPropertyValuesHolder.addListener(new AnimatorListenerAdapter() { // from class: def.ayb.7
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    mimikkoAllAppsContainerView.setVisibility(4);
                }
            });
        }
        long j = i;
        ofPropertyValuesHolder.setDuration(j);
        kt.play(ofPropertyValuesHolder);
        glVar.addView(appListContainer);
        if (z) {
            Animator dJ = mimikkoAllAppsContainerView.dJ(true);
            dJ.setInterpolator(new com.android.launcher3.ao(100, 0));
            dJ.setDuration(j);
            kt.play(dJ);
            glVar.addView(mimikkoAllAppsContainerView.getBlurBackgroundView());
        } else {
            mimikkoAllAppsContainerView.getBlurBackgroundView().setVisibility(4);
        }
        this.Fg = kt;
        this.Fg.addListener(glVar);
        if (z2) {
            kt.addListener(new AnimatorListenerAdapter() { // from class: def.ayb.8
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    if (runnable != null) {
                        runnable.run();
                    }
                    if (state == Workspace.State.NORMAL && state2 == Workspace.State.NORMAL_HIDDEN) {
                        azk.C(ayb.this.pD);
                        azk.j((MimikkoLauncher) ayb.this.pD);
                    }
                    ayb.this.lt();
                }
            });
            kt.addListener(glVar);
        } else if (runnable != null) {
            runnable.run();
        }
        mimikkoAllAppsContainerView.post(new PathKeyframe.b(kt, mimikkoAllAppsContainerView));
    }

    public void b(boolean z, Workspace.State state, Workspace.State state2, boolean z2, final Runnable runnable) {
        AnimatorSet kt = com.android.launcher3.ac.kt();
        gl glVar = new AnimationLayerSet();
        bh();
        a(state2, z2, true, kt, glVar);
        float f = z ? 0.0f : 1.0f;
        float f2 = z ? 1.0f : 0.0f;
        final MimikkoAllAppsContainerView mimikkoAllAppsContainerView = (MimikkoAllAppsContainerView) this.pD.jr();
        View appListContainer = mimikkoAllAppsContainerView.getAppListContainer();
        if (z) {
            appListContainer.setAlpha(0.0f);
            mimikkoAllAppsContainerView.setVisibility(0);
            mimikkoAllAppsContainerView.bringToFront();
        }
        ObjectAnimator ofPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(appListContainer, PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, f, f2));
        if (z) {
            ofPropertyValuesHolder.setDuration(this.ckv);
            ofPropertyValuesHolder.setInterpolator(new com.android.launcher3.ao(100, 0));
        } else {
            Animator dJ = mimikkoAllAppsContainerView.dJ(false);
            dJ.setDuration(this.ckv);
            kt.play(dJ);
            glVar.addView(mimikkoAllAppsContainerView.getBlurBackgroundView());
            ofPropertyValuesHolder.setDuration(this.ckv / 2);
            ofPropertyValuesHolder.setInterpolator(new AccelerateInterpolator(1.0f));
            ofPropertyValuesHolder.addListener(new AnimatorListenerAdapter() { // from class: def.ayb.9
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    mimikkoAllAppsContainerView.setVisibility(4);
                    mimikkoAllAppsContainerView.getBlurBackgroundView().setVisibility(4);
                }
            });
        }
        kt.play(ofPropertyValuesHolder);
        this.Fg = kt;
        if (z2) {
            kt.addListener(new AnimatorListenerAdapter() { // from class: def.ayb.10
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    if (runnable != null) {
                        runnable.run();
                    }
                    ayb.this.lt();
                }
            });
            kt.addListener(glVar);
        } else if (runnable != null) {
            runnable.run();
        }
        mimikkoAllAppsContainerView.post(new PathKeyframe.b(kt, mimikkoAllAppsContainerView));
    }

    public void dz(boolean z) {
        AnimatorSet kt = com.android.launcher3.ac.kt();
        gl glVar = new AnimationLayerSet();
        bh();
        int i = z ? this.ckv : 0;
        a(Workspace.State.NORMAL_HIDDEN);
        MimikkoAllAppsContainerView mimikkoAllAppsContainerView = (MimikkoAllAppsContainerView) this.pD.jr();
        View appListContainer = mimikkoAllAppsContainerView.getAppListContainer();
        appListContainer.setAlpha(0.0f);
        mimikkoAllAppsContainerView.setVisibility(0);
        mimikkoAllAppsContainerView.bringToFront();
        final BottomPage bottomPage = (BottomPage) this.pD.jv();
        mimikkoAllAppsContainerView.getBlurBackgroundView().setVisibility(0);
        mimikkoAllAppsContainerView.getBlurBackgroundView().setAlpha(1.0f);
        mimikkoAllAppsContainerView.getBlurBackgroundView().setBackground(new BitmapDrawable(mimikkoAllAppsContainerView.getResources(), Bitmap.createBitmap(bottomPage.getBlurBitmap())));
        ObjectAnimator ofPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(appListContainer, PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, 0.0f, 1.0f));
        ofPropertyValuesHolder.setDuration(i);
        ofPropertyValuesHolder.addListener(new AnimatorListenerAdapter() { // from class: def.ayb.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                bottomPage.setChildVisibility(4);
                bottomPage.setVisibility(4);
            }
        });
        glVar.addView(appListContainer);
        kt.play(ofPropertyValuesHolder);
        this.Fg = kt;
        this.Fg.addListener(glVar);
        mimikkoAllAppsContainerView.post(new PathKeyframe.b(kt, mimikkoAllAppsContainerView));
    }

    @Override // com.android.launcher3.am
    public void a(Launcher.State state, Workspace.State state2, Workspace.State state3, boolean z, Runnable runnable) {
        if (state3 != Workspace.State.NORMAL && state3 != Workspace.State.SPRING_LOADED && state3 != Workspace.State.OVERVIEW) {
            Log.e(com.android.launcher3.am.TAG, "Unexpected call to startAnimationToWorkspace");
        }
        if (state == Launcher.State.APPS || state == Launcher.State.APPS_SPRING_LOADED) {
            a(state2, state3, z, 1, runnable);
            return;
        }
        if (state == Launcher.State.WIDGETS || state == Launcher.State.WIDGETS_SPRING_LOADED) {
            a(state2, state3, z, runnable);
            return;
        }
        if (state == Launcher.State.WORKSPACE && state2 == Workspace.State.LAUNCHER_MENU_HIDE) {
            if (this.pD.jr().getVisibility() == 0) {
                a(state2, Workspace.State.NORMAL, z, 1, runnable);
                return;
            } else {
                if (this.pD.js().getVisibility() == 0) {
                    a(state2, state3, z, runnable);
                    return;
                }
                return;
            }
        }
        b(state2, state3, z, runnable);
    }
}
