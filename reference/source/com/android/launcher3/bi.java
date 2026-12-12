package com.android.launcher3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.res.Resources;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.DecelerateInterpolator;
import com.android.launcher3.Launcher;
import com.android.launcher3.Workspace;
import com.android.launcher3.ba;
import com.android.launcher3.dragndrop.DragLayer;
import com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher;
import com.mimikko.mimikkoui.task.TaskType;
import def.azn;
import def.azo;
import def.gl;
import def.gn;

/* compiled from: WorkspaceStateTransitionAnimation.java */
/* loaded from: classes.dex */
public class bi {
    static final int MJ = 350;
    public static final String TAG = "WorkspaceStateTransitionAnimation";
    protected float KR;
    protected float LK;
    protected boolean Ld;
    protected AnimatorSet MK;
    protected float ML;
    protected final bk MM = new bk();
    protected float MN;
    protected float MO;
    protected int MP;
    protected int MQ;
    protected int MR;
    protected int MS;
    protected final Launcher pD;
    protected final Workspace zQ;

    public bi(Launcher launcher, Workspace workspace) {
        this.pD = launcher;
        this.zQ = workspace;
        k gT = this.pD.gT();
        Resources resources = launcher.getResources();
        this.MP = resources.getInteger(ba.k.config_allAppsTransitionTime);
        this.MQ = resources.getInteger(ba.k.config_overviewTransitionTime);
        this.MR = resources.getInteger(ba.k.config_overlayTransitionTime);
        this.MS = this.MR / 2;
        this.MN = this.pD.gT().vs;
        this.KR = resources.getInteger(ba.k.config_workspaceOverviewShrinkPercentage) / 100.0f;
        this.MO = resources.getInteger(ba.k.config_workspaceScrimAlpha) / 100.0f;
        this.Ld = gT.ii();
    }

    public void ay(int i) {
        this.zQ.a(i, this.MQ, this.MM);
    }

    public AnimatorSet a(Workspace.State state, Workspace.State state2, boolean z, gl glVar) {
        boolean isEnabled = ((AccessibilityManager) this.pD.getSystemService("accessibility")).isEnabled();
        be beVar = new be(state, state2);
        a(beVar, z, a(beVar), glVar, isEnabled);
        a(beVar, z, 350);
        return this.MK;
    }

    public float nJ() {
        return this.ML;
    }

    private int a(be beVar) {
        if (beVar.IY || beVar.IZ) {
            return this.MP;
        }
        if (beVar.Jb || beVar.Jc) {
            return this.MQ;
        }
        if (this.pD.zH == Launcher.State.WORKSPACE_SPRING_LOADED || (beVar.IJ && beVar.IT)) {
            return this.MS;
        }
        if (beVar.IX) {
            return this.MP;
        }
        return this.MR;
    }

    /* JADX WARN: Code restructure failed: missing block: B:107:0x0124, code lost:
    
        r7 = 0.0f;
     */
    /* JADX WARN: Code restructure failed: missing block: B:113:0x0132, code lost:
    
        if (r15 >= r12) goto L93;
     */
    /* JADX WARN: Code restructure failed: missing block: B:74:0x011f, code lost:
    
        if (r15 == r21.zQ.getNextPage()) goto L92;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected void a(final be beVar, boolean z, int i, gl glVar, final boolean z2) {
        float overviewModeTranslationY;
        float f;
        int i2;
        float f2;
        int i3;
        int i4;
        boolean z3;
        float f3;
        bh();
        if (z) {
            this.MK = ac.kt();
        }
        if (beVar.IW) {
            this.zQ.mN();
        } else if (beVar.IR || beVar.IT) {
            this.zQ.mQ();
        }
        MimikkoLauncher mimikkoLauncher = (MimikkoLauncher) this.pD;
        if (mimikkoLauncher.aiB() != null) {
            if (beVar.Jb) {
                mimikkoLauncher.aiB().show(z);
            } else if (beVar.IR || beVar.IT || beVar.IU) {
                mimikkoLauncher.aiB().dW(z);
            }
        }
        float f4 = (beVar.IT || beVar.IW) ? 1.0f : 0.0f;
        float f5 = (beVar.IR || beVar.IT || beVar.IU) ? 1.0f : 0.0f;
        if (!beVar.IR) {
            boolean z4 = beVar.IU;
        }
        if (beVar.IW || beVar.IV) {
            overviewModeTranslationY = this.zQ.getOverviewModeTranslationY();
        } else {
            overviewModeTranslationY = (beVar.IT || beVar.Jd) ? this.zQ.getSpringLoadedTranslationY() : 0.0f;
        }
        int childCount = this.zQ.getChildCount();
        int nj = this.zQ.nj();
        this.ML = 1.0f;
        if (beVar.IP) {
            this.zQ.lM();
        } else if (beVar.IW) {
            this.zQ.lL();
        }
        if (!beVar.IR) {
            if (beVar.IT || beVar.Jd) {
                this.ML = this.MN;
            } else if (beVar.IW || beVar.IV) {
                this.ML = this.KR;
            }
        }
        int pageNearestToCenterOfScreen = this.zQ.getPageNearestToCenterOfScreen();
        int i5 = 0;
        while (i5 < childCount) {
            CellLayout cellLayout = (CellLayout) this.zQ.getChildAt(i5);
            if (beVar.IT && cellLayout.hy()) {
                f2 = f5;
                i2 = childCount;
                i3 = nj;
                i4 = pageNearestToCenterOfScreen;
            } else {
                float alpha = cellLayout.getShortcutsAndWidgets().getAlpha();
                if (beVar.IV || beVar.IX) {
                    f = 0.0f;
                } else {
                    if (!beVar.IU) {
                        if (beVar.IR && this.Ld) {
                            if (i5 != pageNearestToCenterOfScreen) {
                            }
                            f3 = 1.0f;
                        } else {
                            f = 1.0f;
                        }
                    }
                    f = f3;
                }
                if (this.zQ.mV() || !beVar.IY) {
                    i2 = childCount;
                } else {
                    if (i5 == pageNearestToCenterOfScreen) {
                        i2 = childCount;
                        z3 = true;
                    } else {
                        i2 = childCount;
                        z3 = false;
                    }
                    if (beVar.Ja && z3) {
                        alpha = 0.0f;
                    } else if (!z3) {
                        alpha = 0.0f;
                        f = 0.0f;
                    }
                    cellLayout.setShortcutAndWidgetAlpha(alpha);
                }
                float f6 = f;
                if (z) {
                    float backgroundAlpha = cellLayout.getBackgroundAlpha();
                    if (alpha != f6) {
                        i3 = nj;
                        f2 = f5;
                        i4 = pageNearestToCenterOfScreen;
                        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(cellLayout.getShortcutsAndWidgets(), (Property<ShortcutAndWidgetContainer, Float>) View.ALPHA, f6);
                        ofFloat.setDuration(i).setInterpolator(this.MM);
                        this.MK.play(ofFloat);
                    } else {
                        f2 = f5;
                        i3 = nj;
                        i4 = pageNearestToCenterOfScreen;
                    }
                    if (backgroundAlpha != 0.0f || f4 != 0.0f) {
                        ObjectAnimator ofFloat2 = ObjectAnimator.ofFloat(cellLayout, "backgroundAlpha", backgroundAlpha, f4);
                        ofFloat2.setInterpolator(this.MM);
                        ofFloat2.setDuration(i);
                        this.MK.play(ofFloat2);
                    }
                } else {
                    f2 = f5;
                    i3 = nj;
                    i4 = pageNearestToCenterOfScreen;
                    cellLayout.setBackgroundAlpha(f4);
                    cellLayout.setShortcutAndWidgetAlpha(f6);
                }
            }
            i5++;
            childCount = i2;
            nj = i3;
            pageNearestToCenterOfScreen = i4;
            f5 = f2;
        }
        float f7 = f5;
        final ViewGroup jv = this.pD.jv();
        float f8 = beVar.IW ? 1.0f : 0.0f;
        if (z) {
            if (f8 != jv.getAlpha()) {
                ObjectAnimator ofFloat3 = ObjectAnimator.ofFloat(jv, (Property<ViewGroup, Float>) View.ALPHA, f8);
                ofFloat3.addListener(new c(jv, z2));
                glVar.addView(jv);
                if (beVar.Jc) {
                    ofFloat3.setInterpolator(new DecelerateInterpolator(2.0f));
                } else if (beVar.Jb) {
                    ofFloat3.setInterpolator(null);
                }
                ofFloat3.setDuration(i);
                this.MK.play(ofFloat3);
            }
            if (!beVar.Je) {
                ObjectAnimator duration = ac.a(this.zQ, new gn().P(this.ML).M(overviewModeTranslationY).oC()).setDuration(i);
                duration.setInterpolator(this.MM);
                this.MK.play(duration);
            } else {
                this.zQ.setScaleX(this.ML);
                this.zQ.setScaleY(this.ML);
                this.zQ.setTranslationY(overviewModeTranslationY);
            }
            glVar.addView(this.pD.ju());
            glVar.addView(this.zQ.getPageIndicator());
            ValueAnimator F = this.zQ.F(f7);
            if (beVar.Jb) {
                F.setInterpolator(new DecelerateInterpolator(2.0f));
            } else if (beVar.Jc) {
                F.setInterpolator(null);
            }
            F.setDuration(i);
            this.MK.play(F);
            this.MK.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.bi.1
                boolean canceled = false;

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                    this.canceled = true;
                }

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    bi.this.zQ.getPageIndicator().setShouldAutoHide(!beVar.IT);
                }

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    bi.this.MK = null;
                    if (this.canceled) {
                        return;
                    }
                    if (z2 && jv.getVisibility() == 0) {
                        jv.getChildAt(0).performAccessibilityAction(64, null);
                    }
                    if (beVar.Jb) {
                        azo.I(bi.this.pD);
                        azn.m((MimikkoLauncher) bi.this.pD);
                    } else if (beVar.Jc) {
                        com.mimikko.mimikkoui.task.b.asG().b(TaskType.OVERVIEW_QUICK_ENTRY, bi.this.pD);
                        azo.L(bi.this.pD);
                    }
                }
            });
            return;
        }
        jv.setAlpha(f8);
        c.a(jv, z2);
        this.zQ.getPageIndicator().setShouldAutoHide(!beVar.IT);
        this.zQ.F(f7).end();
        this.zQ.nv();
        this.zQ.setScaleX(this.ML);
        this.zQ.setScaleY(this.ML);
        this.zQ.setTranslationY(overviewModeTranslationY);
        if (z2 && jv.getVisibility() == 0) {
            jv.getChildAt(0).performAccessibilityAction(64, null);
        }
    }

    private void a(be beVar, boolean z, int i) {
        final DragLayer jq = this.pD.jq();
        float backgroundAlpha = jq.getBackgroundAlpha();
        float f = (beVar.IR || beVar.IU) ? 0.0f : this.MO;
        if (f != backgroundAlpha) {
            if (z) {
                ValueAnimator ofFloat = ValueAnimator.ofFloat(backgroundAlpha, f);
                ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.launcher3.bi.2
                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public void onAnimationUpdate(ValueAnimator valueAnimator) {
                        jq.setBackgroundAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
                    }
                });
                ofFloat.setInterpolator(new DecelerateInterpolator(1.5f));
                ofFloat.setDuration(i);
                this.MK.play(ofFloat);
                return;
            }
            jq.setBackgroundAlpha(f);
        }
    }

    protected void bh() {
        if (this.MK != null) {
            this.MK.setDuration(0L);
            this.MK.cancel();
        }
        this.MK = null;
    }
}
