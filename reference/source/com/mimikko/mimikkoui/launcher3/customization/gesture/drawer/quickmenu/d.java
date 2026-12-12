package com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu;

import android.app.Activity;
import android.support.annotation.NonNull;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.a;
import def.atf;
import def.ayj;
import def.ayk;
import def.ayo;
import def.azp;
import def.bgl;

/* compiled from: QuickMenuManager.java */
/* loaded from: classes2.dex */
public class d extends ayk implements a.b, ayo {
    private static final String TAG = "QuickMenuManager";
    private QuickMenuContainer coU;
    private boolean coV = false;
    private ViewGroup coW;
    private boolean cox;

    @Override // def.ayn
    public void agG() {
    }

    @Override // def.ayo
    public int akE() {
        return 0;
    }

    @Override // def.ayn
    public void onHidden() {
    }

    @Override // def.ayk, def.ayn
    public void onResume() {
    }

    @Override // def.ayn
    public boolean z(MotionEvent motionEvent) {
        return false;
    }

    private d(boolean z) {
        this.cox = z;
    }

    public static d akA() {
        return dP(false);
    }

    public static d dP(boolean z) {
        return new d(z);
    }

    @Override // def.ayn
    public View i(@NonNull ViewGroup viewGroup) {
        this.coW = viewGroup;
        if (this.coU != null) {
            viewGroup.removeView(this.coU);
        }
        this.coU = new QuickMenuContainer(viewGroup.getContext());
        this.coU.setQuickMenuManager(this);
        this.coU.setItemOperateCallback(this);
        this.coU.setQuickPoolOpenedRunnable(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.-$$Lambda$d$mAFhXOIMaqwZSCG5qdv2OgHGpm8
            @Override // java.lang.Runnable
            public final void run() {
                d.this.akB();
            }
        });
        this.coU.setQuickPoolClosedRunnable(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.-$$Lambda$d$bzVdi5p5H0DxuK8nxfB60APKVVE
            @Override // java.lang.Runnable
            public final void run() {
                d.this.akC();
            }
        });
        this.coU.setEnabled(!this.cox);
        this.coU.setPreviewState(this.cox);
        return this.coU;
    }

    @Override // def.ayn
    public View akp() {
        return this.coU;
    }

    @Override // def.ayn
    public boolean akq() {
        return this.coU.aks();
    }

    @Override // def.ayn
    public boolean isShowing() {
        return this.coU != null && this.coU.getVisibility() == 0;
    }

    @Override // def.ayk, def.ayn
    public void show(int i) {
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIp, (Object) true);
        super.show(i);
        this.coU.agG();
        this.coU.b(ayj.lt(i), new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.-$$Lambda$d$UtbGQzVbU-kTotAe-R23L7Pw5aY
            @Override // java.lang.Runnable
            public final void run() {
                d.this.akG();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void akG() {
        this.coV = true;
        azp.a((Activity) this.coW.getContext(), this.coU.getQuickMenuRecyclerView());
    }

    @Override // def.ayn
    public void ly(int i) {
        if (this.coU.onBackPressed() || !this.coV) {
            return;
        }
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIo, (Object) true);
        this.coU.c(ayj.lt(i) != 0 ? 0 : 1, new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.-$$Lambda$d$aEQYbWpSqnHf5s9h2LiNeiD3K0w
            @Override // java.lang.Runnable
            public final void run() {
                d.this.akF();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void akF() {
        this.coV = false;
        akD();
        this.coU.setVisibility(8);
    }

    @Override // def.ayn
    public void n(int i, boolean z) {
        if (this.coU.onBackPressed() || !this.coV) {
            return;
        }
        if (!z) {
            bgl.d(TAG, "hidden not alreadyOnHome");
        } else {
            ly(i);
        }
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.a.b
    public void k(final ViewGroup viewGroup) {
        viewGroup.post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.-$$Lambda$d$Q-KiA_yR9fagg3c5SvcQbhQ980s
            @Override // java.lang.Runnable
            public final void run() {
                d.this.m(viewGroup);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void m(ViewGroup viewGroup) {
        azp.a((Activity) this.coW.getContext(), this.coU.getQuickMenuRecyclerView(), viewGroup);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void akB() {
        azp.a((Activity) this.coW.getContext(), this.coU.getQuickMenuPoolView(), this.coU.getQuickMenuRecyclerView());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void akC() {
        azp.b((Activity) this.coW.getContext(), this.coU.getQuickMenuRecyclerView());
    }

    private void akD() {
        azp.eD(this.coW.getContext());
    }
}
