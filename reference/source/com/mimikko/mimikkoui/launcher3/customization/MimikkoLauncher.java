package com.mimikko.mimikkoui.launcher3.customization;

import android.animation.AnimatorSet;
import android.app.Activity;
import android.app.Dialog;
import android.content.ComponentName;
import android.content.Intent;
import android.graphics.Rect;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import com.android.launcher3.AbstractFloatingView;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.CellLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.LauncherAppWidgetProviderInfo;
import com.android.launcher3.Workspace;
import com.android.launcher3.aa;
import com.android.launcher3.ac;
import com.android.launcher3.ad;
import com.android.launcher3.af;
import com.android.launcher3.al;
import com.android.launcher3.az;
import com.android.launcher3.ba;
import com.android.launcher3.bb;
import com.android.launcher3.bf;
import com.android.launcher3.dragndrop.d;
import com.android.launcher3.folder.Folder;
import com.android.launcher3.folder.FolderIcon;
import com.android.launcher3.popup.PopupContainerWithArrow;
import com.android.launcher3.q;
import com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher;
import com.mimikko.mimikkoui.launcher3.customization.hotseat.MimikkoHotSeat;
import com.mimikko.mimikkoui.launcher3.customization.model.MimikkoLauncherModel;
import com.mimikko.mimikkoui.launcher3.customization.topmenu.TopMenuBar;
import com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.MimikkoSpecLauncherAppWidgetProviderInfo;
import com.mimikko.mimikkoui.launcher3.customization.workspace.MimikkoWorkspace;
import def.atf;
import def.ayn;
import def.azq;
import def.azs;
import def.bfc;
import def.bfg;
import def.bfy;
import def.bgl;
import def.bhq;
import def.bjm;
import def.ha;
import def.he;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes2.dex */
public class MimikkoLauncher extends Launcher implements a {
    private static final List<MimikkoLauncher> ckF = new ArrayList(2);
    private c ckG;
    private azq ckH;
    private MimikkoWorkspace ckI;
    private ViewGroup ckJ;
    private TopMenuBar ckK;
    private Dialog mDialog;

    @Override // com.mimikko.mimikkoui.launcher3.customization.a
    public Activity getActivity() {
        return this;
    }

    @Override // com.android.launcher3.Launcher, android.app.Activity
    public void onCreate(@Nullable Bundle bundle) {
        bjm.i(Launcher.TAG, "in onCreate hash=" + hashCode());
        synchronized (ckF) {
            boolean z = false;
            if (ckF.size() > 0) {
                for (MimikkoLauncher mimikkoLauncher : ckF) {
                    if (mimikkoLauncher != this) {
                        bgl.e(Launcher.TAG, "onCreate initialize error check other launcher object and finish. hash=" + mimikkoLauncher.hashCode());
                        mimikkoLauncher.finish();
                    } else {
                        z = true;
                    }
                }
            }
            if (!z) {
                ckF.add(this);
            }
        }
        this.ckG = new c(this, this);
        super.onCreate(bundle);
        this.ckG.aiP();
        bjm.i(Launcher.TAG, "end onCreate");
    }

    @Override // com.android.launcher3.Launcher
    protected void jm() {
        super.jm();
        this.ckI = (MimikkoWorkspace) this.zQ;
        this.ckG.jm();
        this.ckK = (TopMenuBar) findViewById(ba.j.top_menu_bar);
        if (this.ckK != null) {
            this.ckK.setup(this.zQ);
        }
    }

    public TopMenuBar aiB() {
        return this.ckK;
    }

    public void ch(long j) {
        this.ckG.aiH().ch(j);
    }

    public void a(@NonNull CellLayout cellLayout, long j) {
        this.ckG.aiH().b(this, cellLayout, j);
    }

    public void b(@NonNull CellLayout cellLayout, long j) {
        this.ckG.aiH().a(this, cellLayout, j);
    }

    @Override // com.android.launcher3.Launcher, com.android.launcher3.LauncherModel.b
    public void b(ArrayList<Long> arrayList) {
        if (this.zQ == null) {
            return;
        }
        super.b(arrayList);
        this.zQ.setCurrentPage(this.zQ.v(bf.ak(this)));
    }

    @Override // com.android.launcher3.Launcher
    protected void jZ() {
        super.jZ();
        bjm.d(Launcher.TAG, "bindCustomPages add assistant screenPage");
        a(this.ckI.ci(-1001L), -1001L);
    }

    @Override // com.android.launcher3.Launcher
    public void c(ArrayList<Long> arrayList) {
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            long longValue = arrayList.get(i).longValue();
            if (longValue == 1000) {
                bjm.d(Launcher.TAG, "bindAddScreens add servant screenPage");
                b(this.ckI.a(true, longValue), longValue);
            } else {
                this.zQ.s(longValue);
            }
        }
    }

    @Override // android.app.Activity
    public void setContentView(View view) {
        this.ckJ = this.ckG.aiI().bo(view);
        super.setContentView(this.ckJ, new ViewGroup.LayoutParams(-1, -1));
    }

    @Override // com.android.launcher3.Launcher, android.app.Activity
    public <T extends View> T findViewById(int i) {
        if (this.ckJ != null) {
            return (T) this.ckJ.findViewById(i);
        }
        return (T) super.findViewById(i);
    }

    @Override // com.android.launcher3.Launcher, android.app.Activity
    protected void onStart() {
        super.onStart();
        bjm.d(Launcher.TAG, "onStart");
        if (this.ckG.aiL()) {
            this.ckG.aiQ();
        }
    }

    @Override // com.android.launcher3.Launcher, com.android.launcher3.BaseActivity, android.app.Activity
    protected void onResume() {
        bjm.d(Launcher.TAG, "onResume");
        super.onResume();
        if (this.ckG.aiL()) {
            this.ckG.aiS();
        }
        this.ckG.aiR();
        if (!bfc.atp().atr() || aiE()) {
            return;
        }
        aiF();
    }

    @Override // com.android.launcher3.Launcher, com.android.launcher3.BaseActivity, android.app.Activity
    protected void onPause() {
        bjm.d(Launcher.TAG, "onPause");
        super.onPause();
        this.ckG.aiT();
    }

    @Override // com.android.launcher3.Launcher, android.app.Activity
    protected void onStop() {
        super.onStop();
        bjm.d(Launcher.TAG, "onStop");
        this.ckG.aiU();
    }

    @Override // com.android.launcher3.Launcher, android.app.Activity, android.view.Window.Callback
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.ckG.aiW();
    }

    @Override // com.android.launcher3.Launcher, android.app.Activity, android.view.Window.Callback
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.ckG.aiX();
    }

    @Override // com.android.launcher3.Launcher, android.app.Activity
    public void onDestroy() {
        synchronized (ckF) {
            ckF.remove(this);
        }
        if (aiw() != null) {
            aiw().onDestroy();
        }
        this.ckG.aiO();
        this.ckG.aiV();
        azs.b(this.ckH);
        this.ckH = null;
        dismissDialog();
        super.onDestroy();
        if (this.ckJ != null) {
            this.ckJ.removeAllViews();
            this.ckJ = null;
        }
        this.zQ = null;
        this.ckI = null;
        this.pI = null;
        this.Ab = null;
        this.Ad = null;
        this.ckK = null;
        this.zY = null;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.a
    public MimikkoHotSeat aiw() {
        return (MimikkoHotSeat) this.zX;
    }

    @Override // com.android.launcher3.Launcher, android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (this.ckG != null) {
            this.ckG.dE(z);
        }
        bgl.d(Launcher.TAG, "onWindowFocusChanged hasFocus=" + z);
    }

    @Override // com.android.launcher3.Launcher, android.app.Activity
    protected void onNewIntent(Intent intent) {
        bgl.d(Launcher.TAG, "onNewIntent...hasFocus=" + this.Ao);
        boolean booleanExtra = intent.getBooleanExtra("home_has_focus", false);
        if (booleanExtra && this.ckG != null) {
            this.ckG.dE(booleanExtra);
        }
        if (com.mimikko.mimikkoui.task.b.asG().fJ(this)) {
            bgl.e(Launcher.TAG, "onNewIntent hasGuideUI in Launcher, return");
        } else {
            super.onNewIntent(intent);
        }
    }

    @Override // com.android.launcher3.Launcher
    protected boolean b(Intent intent, boolean z) {
        bgl.d(Launcher.TAG, "shouldInterceptNewIntent alreadyOnHome=" + z);
        return this.ckG.dF(z);
    }

    @Override // com.android.launcher3.Launcher
    public void f(Rect rect) {
        super.f(rect);
        if (this.ckG != null) {
            this.ckG.aiI().i(rect);
        }
    }

    @Override // com.android.launcher3.Launcher, com.android.launcher3.BaseActivity, android.app.Activity
    public void onActivityResult(int i, int i2, Intent intent) {
        if (this.ckG.c(i, i2, intent)) {
            return;
        }
        super.onActivityResult(i, i2, intent);
        this.ckG.d(i, i2, intent);
    }

    @Override // com.android.launcher3.Launcher, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        if (i == 82) {
            if (!jD() && !this.zS.isDragging()) {
                AbstractFloatingView.a(this);
                this.zQ.nq();
                long currentPageScreenId = ((MimikkoWorkspace) this.zQ).getCurrentPageScreenId();
                if (currentPageScreenId != -1001 && currentPageScreenId != 1000 && this.zH == Launcher.State.WORKSPACE && !this.zQ.ns() && !this.zQ.mV()) {
                    this.zY.requestFocus();
                    ad(true);
                }
            }
            return true;
        }
        return super.onKeyUp(i, keyEvent);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.a
    public void setWidgetButton(View view) {
        this.Aa = view;
    }

    @Override // com.android.launcher3.Launcher
    protected void a(com.android.launcher3.widget.b bVar) {
        LauncherAppWidgetProviderInfo launcherAppWidgetProviderInfo = bVar.aoC;
        if (!(launcherAppWidgetProviderInfo instanceof MimikkoSpecLauncherAppWidgetProviderInfo)) {
            super.a(bVar);
            return;
        }
        Runnable runnable = new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher.1
            @Override // java.lang.Runnable
            public void run() {
                MimikkoLauncher.this.a(true, 500, (Runnable) null);
            }
        };
        this.ckG.a(bVar, (MimikkoSpecLauncherAppWidgetProviderInfo) launcherAppWidgetProviderInfo);
        this.zQ.a(true, runnable, 0, false);
    }

    /* JADX WARN: Removed duplicated region for block: B:28:0x0096  */
    /* JADX WARN: Removed duplicated region for block: B:36:0x00e1  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x00f5 A[SYNTHETIC] */
    @Override // com.android.launcher3.Launcher, com.android.launcher3.LauncherModel.b
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void a(final List<aa> list, final boolean z) {
        View c;
        CellLayout u;
        if (f(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher.2
            @Override // java.lang.Runnable
            public void run() {
                MimikkoLauncher.this.a(list, z);
            }
        })) {
            return;
        }
        final AnimatorSet kt = ac.kt();
        final ArrayList arrayList = new ArrayList();
        boolean z2 = z && kb();
        Workspace workspace = this.zQ;
        int size = list.size();
        long j = -1;
        for (int i = 0; i < size; i++) {
            aa aaVar = list.get(i);
            if (aaVar.tH != -101 || this.zX != null) {
                int i2 = aaVar.ze;
                if (i2 != 4) {
                    if (i2 != 6) {
                        switch (i2) {
                            case 0:
                            case 1:
                                break;
                            case 2:
                                c = FolderIcon.a(ba.m.folder_icon, this, (ViewGroup) workspace.getChildAt(workspace.getCurrentPage()), (q) aaVar);
                                if (aaVar.tH != -100 && (u = this.zQ.u(aaVar.tG)) != null && u.l(aaVar.tN, aaVar.tO)) {
                                    Log.d(Launcher.TAG, "Collision while binding workspace item: " + aaVar + ". Collides with " + u.i(aaVar.tN, aaVar.tO).getTag());
                                    jz().n(aaVar);
                                    break;
                                } else {
                                    workspace.a(c, aaVar);
                                    if (z2) {
                                        break;
                                    } else {
                                        c.setAlpha(0.0f);
                                        c.setScaleX(0.0f);
                                        c.setScaleY(0.0f);
                                        arrayList.add(b(c, i));
                                        j = aaVar.tG;
                                        break;
                                    }
                                }
                                break;
                            default:
                                switch (i2) {
                                    case al.d.EE /* 8214 */:
                                    case al.d.EF /* 8215 */:
                                        c = this.ckG.a((com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.b) aaVar);
                                        if (c == null) {
                                            break;
                                        }
                                        if (aaVar.tH != -100) {
                                            break;
                                        }
                                        workspace.a(c, aaVar);
                                        if (z2) {
                                        }
                                        break;
                                    default:
                                        throw new RuntimeException("Invalid Item Type");
                                }
                        }
                    }
                    c = c((bb) aaVar);
                    if (aaVar.tH != -100) {
                    }
                    workspace.a(c, aaVar);
                    if (z2) {
                    }
                } else {
                    c = c((af) aaVar);
                    if (c == null) {
                    }
                    if (aaVar.tH != -100) {
                    }
                    workspace.a(c, aaVar);
                    if (z2) {
                    }
                }
            }
        }
        if (z2 && j > -1) {
            long ax = this.zQ.ax(this.zQ.getNextPage());
            final int v = this.zQ.v(j);
            final Runnable runnable = new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher.3
                @Override // java.lang.Runnable
                public void run() {
                    kt.playTogether(arrayList);
                    kt.start();
                }
            };
            if (j != ax) {
                this.zQ.postDelayed(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher.4
                    @Override // java.lang.Runnable
                    public void run() {
                        if (MimikkoLauncher.this.zQ != null) {
                            MimikkoLauncher.this.zQ.ar(v);
                            MimikkoLauncher.this.zQ.postDelayed(runnable, 500L);
                        }
                    }
                }, 500L);
            } else {
                this.zQ.postDelayed(runnable, 500L);
            }
        }
        workspace.requestLayout();
    }

    @Override // com.android.launcher3.Launcher
    public boolean a(View view, aa aaVar, boolean z) {
        if (aaVar instanceof bb) {
            View x = this.zQ.x(aaVar.tH);
            if (x instanceof FolderIcon) {
                ((q) x.getTag()).c((bb) aaVar, true);
            } else {
                this.zQ.E(view);
            }
            if (z) {
                jz().n(aaVar);
            }
        } else if (aaVar instanceof q) {
            q qVar = (q) aaVar;
            if (view instanceof FolderIcon) {
                ((FolderIcon) view).removeListeners();
            }
            this.zQ.E(view);
            if (z) {
                jz().c(qVar);
            }
        } else {
            if (!(aaVar instanceof af)) {
                return false;
            }
            af afVar = (af) aaVar;
            this.ckG.d(afVar);
            this.zQ.E(view);
            if (z) {
                a(afVar);
            }
        }
        return true;
    }

    @Override // com.android.launcher3.Launcher, android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        View view2;
        boolean z = false;
        if (!je() || jF() || this.zH != Launcher.State.WORKSPACE) {
            return false;
        }
        boolean n = this.ri.n(this.AE);
        if (view instanceof Workspace) {
            if (this.zQ.ns() || this.zQ.mH() || n) {
                return false;
            }
            gV().c(1, 0, 1, this.zQ.getCurrentPage());
            ad(true);
            this.zQ.performHapticFeedback(0, 1);
            return true;
        }
        CellLayout.a aVar = null;
        if (view.getTag() instanceof aa) {
            CellLayout.a aVar2 = new CellLayout.a(view, (aa) view.getTag());
            view2 = aVar2.tF;
            this.AD = null;
            aVar = aVar2;
        } else {
            view2 = null;
        }
        if (!this.zS.isDragging()) {
            if (view2 == null) {
                if (this.zQ.ns()) {
                    this.zQ.x(view);
                    gV().g(1, 0, 6);
                } else {
                    if (n) {
                        return false;
                    }
                    gV().c(1, 0, 1, this.zQ.getCurrentPage());
                    ad(true);
                }
                this.zQ.performHapticFeedback(0, 1);
            } else {
                if (k(view) && this.ri.uT.Z(this.zX.p(aVar.tN, aVar.tO))) {
                    z = true;
                }
                if (!(view2 instanceof Folder) && !z) {
                    this.zQ.a(aVar, new d());
                }
            }
        }
        return true;
    }

    @Override // com.android.launcher3.Launcher, android.app.Activity
    public void onBackPressed() {
        if (com.mimikko.mimikkoui.task.b.asG().fJ(this)) {
            bgl.d(Launcher.TAG, "onBackPressed now has guide ui, return");
            return;
        }
        if (this.ckG.aiI().onBackPressed()) {
            return;
        }
        if (this.AI == null || !this.AI.kR()) {
            if (this.zS.isDragging()) {
                this.zS.pk();
                return;
            }
            he gV = gV();
            AbstractFloatingView b = AbstractFloatingView.b(this);
            if (b != null) {
                if (b.getActiveTextView() != null) {
                    b.getActiveTextView().iu();
                    return;
                }
                if (b instanceof PopupContainerWithArrow) {
                    gV.b(1, b.getExtendedTouchView(), 9);
                } else if (b instanceof Folder) {
                    gV.b(1, ((Folder) b).getFolderIcon(), 3);
                }
                b.close(true);
                return;
            }
            if (jM()) {
                gV.P(1, 4);
                ac(true);
                com.mimikko.common.utils.eventbus.a.XT().h(atf.bIg, (Object) 1);
                return;
            }
            if (jN()) {
                gV.P(1, 5);
                ad(true);
                return;
            }
            if (this.zQ.ns()) {
                gV.P(1, 6);
                ac(true);
            } else if (aix()) {
                gV.P(1, 11);
                dB(true);
            } else if (this.Ab.getVisibility() == 0) {
                a(Launcher.State.APPS);
                ac(true);
            } else {
                this.zQ.nq();
                this.zQ.ng();
            }
        }
    }

    private boolean aiC() {
        return this.ckG != null && this.ckG.aiI().akh();
    }

    @Override // com.android.launcher3.Launcher, android.view.View.OnClickListener
    public void onClick(View view) {
        if (aiC()) {
            bgl.d(Launcher.TAG, "onClick hasShowingLayer, return");
            return;
        }
        super.onClick(view);
        if ((view instanceof CellLayout) && aix()) {
            dB(true);
        }
    }

    @Override // com.android.launcher3.Launcher
    protected boolean a(Launcher.State state, boolean z) {
        if (this.zH != Launcher.State.WORKSPACE && this.zH != Launcher.State.APPS_SPRING_LOADED && this.zH != Launcher.State.WIDGETS_SPRING_LOADED && this.zH != Launcher.State.LAUNCHER_MENU && (this.zH != Launcher.State.APPS || !this.Ac.nW())) {
            return false;
        }
        if (state != Launcher.State.APPS && state != Launcher.State.WIDGETS) {
            return false;
        }
        if (this.AA != null) {
            this.mHandler.removeCallbacks(this.AA);
            this.AA = null;
        }
        if (state == Launcher.State.APPS) {
            this.zI.al(z);
        } else {
            this.zI.am(z);
        }
        a(state);
        AbstractFloatingView.a(this);
        getWindow().getDecorView().sendAccessibilityEvent(32);
        return true;
    }

    @Override // com.android.launcher3.Launcher
    public boolean a(boolean z, Runnable runnable) {
        if (this.zH == Launcher.State.LAUNCHER_MENU) {
            dB(true);
            return true;
        }
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIg, (Object) 1);
        boolean a = super.a(z, runnable);
        bjm.d(Launcher.TAG, "showWorkspace animated=" + z + ", changed=" + a);
        ayn aki = this.ckG.aiI().aki();
        if (a && !(aki instanceof com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.d)) {
            com.mimikko.common.utils.eventbus.a.XT().h(atf.bIo, Boolean.valueOf(z));
        }
        return a;
    }

    @Override // com.android.launcher3.Launcher
    public void ad(boolean z) {
        super.ad(z);
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIp, Boolean.valueOf(z));
    }

    @Override // com.android.launcher3.Launcher
    protected void g(View view) {
        Intent intent;
        aa aaVar = (aa) view.getTag();
        if (aaVar instanceof az) {
            intent = ((az) aaVar).mo();
        } else {
            intent = aaVar.getIntent();
        }
        if (intent == null) {
            throw new IllegalArgumentException("Input must have a valid intent");
        }
        boolean a = a(view, intent, aaVar);
        ComponentName component = intent.getComponent();
        if (a && component != null) {
            this.ckG.gq(component.getPackageName());
        }
        gV().a(view, intent);
        if (a && (view instanceof BubbleTextView)) {
            this.Aw = (BubbleTextView) view;
            this.Aw.setStayPressed(true);
        }
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.a
    public boolean aix() {
        return this.zH == Launcher.State.LAUNCHER_MENU;
    }

    void dD(boolean z) {
        b(z, true, false);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.a
    public void dB(boolean z) {
        b(z, false, false);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.a
    public void dC(boolean z) {
        f(z, false);
    }

    void b(boolean z, boolean z2, boolean z3) {
        Runnable runnable = z3 ? new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher.5
            @Override // java.lang.Runnable
            public void run() {
                MimikkoLauncher.this.zY.requestFocusFromTouch();
            }
        } : null;
        Launcher.State state = z2 ? Launcher.State.LAUNCHER_MENU : Launcher.State.WORKSPACE;
        a(state);
        this.zI.a(state, z, runnable);
        this.zQ.requestDisallowInterceptTouchEvent(z);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.a
    public void dA(boolean z) {
        this.zI.dz(z);
        a(Launcher.State.APPS);
    }

    public void b(Workspace.State state) {
        Workspace.State state2 = this.zQ.getState();
        ((MimikkoWorkspace) this.zQ).setStateWithoutAnimation(state);
        a(state2, state);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.a
    public ha aiu() {
        return this.AF;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.a
    public c ais() {
        return this.ckG;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.a
    public void aiv() {
        this.Ab.setApps(ad.T(getApplicationContext()).kx().CN.pg);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.a
    public b ait() {
        return ((MimikkoLauncherModel) jy()).alw();
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.a
    public Launcher.State aiy() {
        return this.zH;
    }

    @Override // com.android.launcher3.Launcher
    public void kn() {
        if (!bhq.cD(500L)) {
            bjm.d(Launcher.TAG, "notifyPageSwitched...");
            this.ckG.ajb();
        }
        if (this.ckK != null) {
            this.ckK.ko();
        }
    }

    @Override // com.android.launcher3.Launcher
    public void ko() {
        super.ko();
    }

    @Override // com.android.launcher3.Launcher, com.android.launcher3.LauncherModel.b
    public void ka() {
        super.ka();
        aiD();
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void li() {
        ad.T(this).kD().a(this, new bfg() { // from class: com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher.6
            @Override // def.bfg
            public void afv() {
            }

            @Override // def.bfg
            public void afu() {
                if (MimikkoLauncher.this.aiE()) {
                    return;
                }
                MimikkoLauncher.this.aiF();
            }
        });
    }

    /* renamed from: com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher$7, reason: invalid class name */
    class AnonymousClass7 implements azq {
        @Override // def.azq
        public void gM() {
        }

        AnonymousClass7() {
        }

        @Override // def.azq
        public void gN() {
            MimikkoLauncher.this.runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.-$$Lambda$MimikkoLauncher$7$jiUjVuSZPpsM1MrI0V1i7YQmHb8
                @Override // java.lang.Runnable
                public final void run() {
                    MimikkoLauncher.AnonymousClass7.this.aiG();
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void aiG() {
            bjm.d(Launcher.TAG, "onPosThemeChange...");
            if (MimikkoLauncher.this.mDialog != null) {
                MimikkoLauncher.this.mDialog.dismiss();
                MimikkoLauncher.this.mDialog = null;
            }
            bjm.d(Launcher.TAG, "onPosThemeChange...end");
        }
    }

    private void aiD() {
        this.ckH = new AnonymousClass7();
        azs.a(this.ckH);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean aiE() {
        return this.mDialog != null && this.mDialog.isShowing();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aiF() {
        this.mDialog = bfy.fU(this);
    }

    private void dismissDialog() {
        if (this.mDialog != null) {
            this.mDialog.dismiss();
            this.mDialog = null;
        }
    }

    @Override // com.android.launcher3.Launcher
    public void jP() {
        if (this.ckI.amv()) {
            return;
        }
        super.jP();
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIp, (Object) true);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.a
    public void aiz() {
        if (this.zQ != null) {
            this.zQ.b(new Workspace.c() { // from class: com.mimikko.mimikkoui.launcher3.customization.-$$Lambda$MimikkoLauncher$Tdu25vfmCKcPYxzM80_0Cbmbt1A
                @Override // com.android.launcher3.Workspace.c
                public final boolean evaluate(aa aaVar, View view) {
                    boolean c;
                    c = MimikkoLauncher.c(aaVar, view);
                    return c;
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean c(aa aaVar, View view) {
        if (!(aaVar instanceof com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.b)) {
            return false;
        }
        com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.b bVar = (com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.b) aaVar;
        if (bVar.ze != 8215) {
            return false;
        }
        bjm.d(Launcher.TAG, "find ServantBoardTools, to remove " + bVar);
        return true;
    }

    @Override // com.android.launcher3.Launcher
    protected void af(boolean z) {
        aiB().dU(z);
    }
}
