package com.mimikko.mimikkoui.launcher3.customization;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.SystemClock;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import com.android.launcher3.aa;
import com.android.launcher3.ad;
import com.android.launcher3.af;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.compat.r;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.launcher_settings_service.ISetDefLauncherDialogService;
import com.mimikko.mimikkoui.app_widget_providers.IPluginCallback;
import com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView;
import com.mimikko.mimikkoui.launcher3.customization.model.MimikkoLauncherModel;
import com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.MimikkoSpecAppWidgetHostView;
import com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.MimikkoSpecLauncherAppWidgetProviderInfo;
import com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.e;
import com.mimikko.mimikkoui.servant_service.IAppResumeService;
import com.mimikko.mimikkoui.user_service.IOutUserService;
import com.mimikko.mimikkoui.wallpaper_service.IWallpaperService;
import def.atf;
import def.atr;
import def.ayi;
import def.ayr;
import def.azf;
import def.azk;
import def.azm;
import def.bfq;
import def.bgl;
import def.bhj;
import def.bjm;
import def.bjn;
import def.bjo;
import def.ec;
import def.yt;
import def.yw;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: MimikkoLauncherPresenter.java */
/* loaded from: classes.dex */
public class c {
    private static final String TAG = "MimikkoLauncherPresente";
    public static final long ckM = 150;
    private a ckN;
    private ISetDefLauncherDialogService ckO;
    private ayi ckP;
    private e ckR;
    private List<IAppResumeService> ckS;
    private long ckU;
    private IOutUserService ckV;
    private IWallpaperService ckZ;
    private Context context;
    private int state;
    private boolean ckQ = false;
    private MimikkoAllAppsContainerView.a ckW = new MimikkoAllAppsContainerView.a() { // from class: com.mimikko.mimikkoui.launcher3.customization.c.1
        @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView.a
        public void av(List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list) {
            c.this.au(list);
        }

        @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView.a
        public void aw(List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list) {
            ayr.alr().aE(list);
            azk.D((Activity) c.this.ckN);
        }

        @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView.a
        public void b(String str, List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list) {
            ayr.alr().h(list, str);
            if (list.size() >= 2) {
                azk.i((MimikkoLauncher) c.this.ckN);
            }
        }
    };
    private Runnable ckX = new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.c.3
        @Override // java.lang.Runnable
        public void run() {
            bjm.d(c.TAG, "mStopRun...");
            c.this.ckT.aiT();
        }
    };
    private Runnable ckY = new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.c.4
        @Override // java.lang.Runnable
        public void run() {
            bjm.d(c.TAG, "mStartRun...");
            c.this.aiY();
            c.this.ckT.aiS();
            if (c.this.ckO != null && !c.this.ckN.getActivity().isDestroyed()) {
                c.this.ckO.checkIsNeedShowDialog(c.this.context);
            }
            MimikkoLauncherModel mimikkoLauncherModel = (MimikkoLauncherModel) c.this.ckN.jy();
            if (mimikkoLauncherModel.alx()) {
                c.this.ckN.aiv();
                mimikkoLauncherModel.dS(false);
            }
            bfq.atz().jL(1);
            c.this.aiZ();
            if (c.this.ckV != null) {
                c.this.ckV.checkVipStatus(c.this.context);
            }
        }
    };
    private ServiceConnection cla = new ServiceConnection() { // from class: com.mimikko.mimikkoui.launcher3.customization.c.5
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            bgl.d(c.TAG, "onServiceConnected name=" + componentName + ", state=" + c.this.state);
            c.this.ckZ = IWallpaperService.Stub.asInterface(iBinder);
            try {
                if (c.this.state == 0) {
                    c.this.ckZ.checkWeeklyWallpaper();
                } else {
                    c.this.ckZ.checkRandomWallpaper();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            bgl.d(c.TAG, "onServiceDisconnected name=" + componentName);
            c.this.ckZ = null;
        }
    };
    private azf ckT = new azf();

    public void aiR() {
    }

    public void d(int i, int i2, Intent intent) {
    }

    public void dE(boolean z) {
    }

    public c(Context context, a aVar) {
        this.ckS = null;
        this.context = context;
        this.ckN = aVar;
        this.ckS = ec.l(IAppResumeService.class);
        if (this.ckS != null) {
            Iterator<IAppResumeService> it = this.ckS.iterator();
            while (it.hasNext()) {
                it.next().init(context);
            }
        }
        this.ckV = (IOutUserService) ec.k(IOutUserService.class);
    }

    public azf aiH() {
        return this.ckT;
    }

    public ayi aiI() {
        if (this.ckP == null) {
            this.ckP = new ayi(this.ckN);
        }
        return this.ckP;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void au(List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list) {
        Iterator<com.mimikko.mimikkoui.launcher3.customization.apphider.b> it = list.iterator();
        while (it.hasNext()) {
            it.next().N(true);
        }
        this.ckN.ait().as(list);
        ad.T(this.ckN.getActivity()).ky().aI(list);
        ayr.alr().aH(list);
        this.ckN.aiv();
        atr.XL().eA("/apphider/main").cn(this.ckN.getActivity());
    }

    public void aiJ() {
        com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.a.alW().init(this.context);
        this.ckR = new e(this.ckN.getActivity());
    }

    public void aiK() {
        this.ckO = (ISetDefLauncherDialogService) bhj.ac(ISetDefLauncherDialogService.class);
    }

    void jm() {
        ((MimikkoAllAppsContainerView) this.ckN.getActivity().findViewById(ba.j.mimikko_apps_view)).setAppListSelectedCallback(this.ckW);
    }

    public boolean aiL() {
        if (!bjo.gI(this.context).getBoolean(bjn.cYc, false)) {
            atr.XL().eA("/launcher_init/guide").cn(this.context);
            return false;
        }
        if (!com.mimikko.mimikkoui.servant_library.utils.b.fA(this.context)) {
            return true;
        }
        atr.XL().eA("/launcher_init/new_features").cn(this.context);
        return false;
    }

    public boolean aiM() {
        return bjo.gH(this.context).a(bjn.cYc, (Boolean) false).get().booleanValue() && !com.mimikko.mimikkoui.servant_library.utils.b.fA(this.context);
    }

    public void aiN() {
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
    }

    public void aiO() {
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
    }

    public void aiP() {
        aiJ();
        aiK();
        aiN();
    }

    public boolean dF(boolean z) {
        boolean z2 = this.ckQ;
        if (this.ckQ) {
            this.ckQ = false;
        }
        if (z && Math.abs(SystemClock.elapsedRealtime() - this.ckU) > 150) {
            z = false;
        }
        return aiI().dL(z);
    }

    public void aiQ() {
        this.ckY.run();
    }

    public void aiS() {
        this.ckQ = false;
        if (this.ckS != null) {
            Iterator<IAppResumeService> it = this.ckS.iterator();
            while (it.hasNext()) {
                it.next().onResume();
            }
        }
        aiI().onResume();
        this.ckN.jt().post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.-$$Lambda$c$lvkT4Ilfgr1zA-fzG3BzMsAQAIg
            @Override // java.lang.Runnable
            public final void run() {
                c.this.aje();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aje() {
        azm.k((MimikkoLauncher) this.ckN);
    }

    public void aiT() {
        this.ckQ = true;
        if (this.ckS != null) {
            Iterator<IAppResumeService> it = this.ckS.iterator();
            while (it.hasNext()) {
                it.next().onPause();
            }
        }
        this.ckU = SystemClock.elapsedRealtime();
    }

    public void aiU() {
        this.ckX.run();
    }

    public void aiV() {
        this.ckP = null;
        this.ckT.b(this.ckN);
        if (this.ckO != null) {
            this.ckO.onDilaogDismiss();
        }
        ajd();
    }

    public void aiW() {
        this.ckT.aiW();
    }

    public void aiX() {
        this.ckT.aiX();
    }

    public void a(final aa aaVar, MimikkoSpecLauncherAppWidgetProviderInfo mimikkoSpecLauncherAppWidgetProviderInfo) {
        final com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.b bVar = new com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.b(mimikkoSpecLauncherAppWidgetProviderInfo.provider, mimikkoSpecLauncherAppWidgetProviderInfo.csA);
        bVar.spanX = aaVar.spanX;
        bVar.spanY = aaVar.spanY;
        bVar.zf = aaVar.zf;
        bVar.zg = aaVar.zg;
        bVar.tN = aaVar.tN;
        bVar.tO = aaVar.tO;
        bVar.tH = aaVar.tH;
        bVar.tG = aaVar.tG;
        bVar.yl = bf.Jv ? mimikkoSpecLauncherAppWidgetProviderInfo.getUser() : r.oY();
        bVar.csw = 1001;
        final MimikkoSpecAppWidgetHostView eA = MimikkoSpecAppWidgetHostView.eA(this.context);
        if (this.ckR.a(bVar.ze, eA, mimikkoSpecLauncherAppWidgetProviderInfo.provider, new IPluginCallback() { // from class: com.mimikko.mimikkoui.launcher3.customization.c.2
            @Override // com.mimikko.mimikkoui.app_widget_providers.IPluginCallback
            public void a(String str, View view) {
                eA.removeAllViews();
                eA.addView(view);
                bVar.csx = str;
                c.this.ckN.jz().d(bVar, aaVar.tH, aaVar.tG, aaVar.tN, aaVar.tO);
            }

            @Override // com.mimikko.mimikkoui.app_widget_providers.IPluginCallback
            public void onCanceled() {
                c.this.ckN.jt().E(eA);
            }
        }) == null) {
            bgl.e(TAG, "completeAddMimikkoSpecWidget, null targetView itemInfo=" + aaVar + ", appWidgetInfo=" + mimikkoSpecLauncherAppWidgetProviderInfo);
            return;
        }
        a(eA, bVar);
        this.ckN.jt().b(eA, bVar);
    }

    public View a(com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.b bVar) {
        if (bVar.Cm == null) {
            return null;
        }
        MimikkoSpecLauncherAppWidgetProviderInfo g = com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.a.alW().g(bVar.Cm, null);
        if (g == null) {
            bgl.e(TAG, "inflateMimikkoSpecWidgets: providerName = " + bVar.Cm);
            return null;
        }
        bVar.zf = g.zf;
        bVar.zg = g.zg;
        MimikkoSpecAppWidgetHostView eA = MimikkoSpecAppWidgetHostView.eA(this.ckN.getActivity());
        View a = a(g.csA, eA, bVar.csx);
        if (a == null) {
            ArrayList arrayList = new ArrayList();
            arrayList.add(bVar);
            this.ckN.jz().a(arrayList);
            return null;
        }
        eA.addView(a);
        a(eA, bVar);
        return eA;
    }

    public void d(af afVar) {
        if (afVar instanceof com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.b) {
            com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.b bVar = (com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.b) afVar;
            y(bVar.ze, bVar.csx);
        }
    }

    public void a(MimikkoSpecAppWidgetHostView mimikkoSpecAppWidgetHostView, af afVar) {
        mimikkoSpecAppWidgetHostView.setTag(afVar);
        mimikkoSpecAppWidgetHostView.setFocusable(true);
        mimikkoSpecAppWidgetHostView.setOnFocusChangeListener(this.ckN.aiu());
    }

    public View a(int i, ViewGroup viewGroup, String str) {
        return this.ckR.a(i, viewGroup, str);
    }

    public void y(int i, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.ckR.y(i, str);
    }

    public boolean c(int i, int i2, Intent intent) {
        return this.ckR.c(i, i2, intent);
    }

    public void gq(String str) {
        if (this.ckN == null || this.ckN.getActivity() == null) {
            bgl.e(TAG, "letServantTease mimikkoLauncher == null " + this.ckN);
            return;
        }
        if (com.mimikko.mimikkoui.servant_library.utils.b.isAppSilent()) {
            return;
        }
        com.mimikko.mimikkoui.servant_library.utils.b.Q(this.ckN.getActivity(), str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aiY() {
        yw gH = bjo.gH(this.context);
        if (gH == null) {
            return;
        }
        yt<Boolean> a = gH.a(bjn.cYe, (Boolean) false);
        if (a.get().booleanValue()) {
            return;
        }
        a.set(true);
        com.mimikko.common.utils.e.l(this.ckN.getActivity());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aiZ() {
        aja();
    }

    private void aja() {
        if (this.ckZ == null) {
            this.state = 0;
            ajc();
        } else {
            try {
                this.ckZ.checkWeeklyWallpaper();
            } catch (Exception e) {
                bgl.e(TAG, "bindWeeklyWallpaperService: ", e);
            }
        }
    }

    public void ajb() {
        if (this.ckZ == null) {
            this.state = 1;
            ajc();
        } else {
            try {
                this.ckZ.checkRandomWallpaper();
            } catch (Exception e) {
                bgl.e(TAG, "checkNeedChangeRandomWallpaper: ", e);
            }
        }
    }

    private void ajc() {
        Intent b;
        if (this.context == null || (b = bhj.b(this.context, IWallpaperService.class)) == null) {
            return;
        }
        try {
            this.context.bindService(b, this.cla, 33);
        } catch (Exception e) {
            bgl.e(TAG, "bindWallpaperService: ", e);
        }
    }

    private void ajd() {
        bgl.d(TAG, "unBindWallpaperService...");
        try {
            this.context.unbindService(this.cla);
            this.ckZ = null;
        } catch (Exception e) {
            bgl.e(TAG, "unBindWallpaperService: ", e);
        }
        this.context = null;
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIj, XW = EventThread.MAIN_THREAD)
    public void dA(boolean z) {
        this.ckN.dC(z);
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIk, XW = EventThread.MAIN_THREAD)
    public void dG(boolean z) {
        bjm.d("notifyFolderIconTypeChanged");
        this.ckN.jt().nE();
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIm, XW = EventThread.MAIN_THREAD)
    public void dH(boolean z) {
        this.ckN.getActivity().findViewById(ba.j.launcher).animate().alpha(z ? 1.0f : 0.0f).setDuration(350L).start();
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIn, XW = EventThread.MAIN_THREAD)
    public void dI(boolean z) {
        boolean fz = com.mimikko.mimikkoui.servant_library.utils.b.fz(this.ckN.getActivity());
        bjm.d(TAG, "notifyRefreshAllWidgets hasServantBoarTool=" + fz);
        if (fz) {
            return;
        }
        this.ckN.aiz();
    }
}
