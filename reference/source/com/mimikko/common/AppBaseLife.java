package com.mimikko.common;

import android.app.Application;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.os.Build;
import android.support.v4.internal.view.SupportMenu;
import android.support.v7.app.AppCompatDelegate;
import android.text.TextUtils;
import com.mimikko.common.c;
import com.mimikko.mimikkoui.toolkit.applife.AppLife;
import def.atf;
import def.ath;
import def.atj;
import def.atr;
import def.ayc;
import def.bfq;
import def.bgc;
import def.bgk;
import def.bgl;
import def.bgp;
import def.bhh;
import def.bhr;
import def.bja;
import def.bjg;
import def.bjl;
import def.bjm;

/* loaded from: classes.dex */
public class AppBaseLife extends AppLife {
    private static final String TAG = "AppBaseLife";
    public static final String bHu = "MimikkoAnalytics";

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public int eU() {
        return 10000;
    }

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public void e(Application application) {
        bgp.cST = "beta".equals("release") || bgl.aB(bjm.TAG);
        bjm.setDebug(bgp.cST);
        bgp.cSU = false;
        super.e(application);
        Xh();
    }

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public void onCreate() {
        super.onCreate();
        bjm.d(TAG, "onCreate process=" + bhh.fu(this.aX));
        bjl.avl().clearAll();
        WZ();
        if (bhh.aa(this.aX, "")) {
            Xa();
        } else if (bhh.aa(this.aX, atj.bJL)) {
            Xb();
        }
    }

    private void WZ() {
        bgp.APPLICATION_ID = bgp.V(this.aX, ayc.APPLICATION_ID);
        if (TextUtils.isEmpty(bgp.APPLICATION_ID)) {
            bgp.APPLICATION_ID = this.aX.getPackageName();
        }
        Xe();
        Xf();
        Xd();
        Xc();
        bfq.atz().setDebug(bgp.cSU || bgl.aB(bHu));
        com.mimikko.common.network.a.ck(this.aX);
        com.mimikko.common.network.a.a(new com.mimikko.common.network.b() { // from class: com.mimikko.common.-$$Lambda$AppBaseLife$gHrSsfvL5BM6vlyIDbDBraG4rR8
            @Override // com.mimikko.common.network.b
            public final void onCalled() {
                AppBaseLife.Xj();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void Xj() {
        bgl.d(TAG, " setAuthInvalidCallback ");
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bHY, (Object) true);
    }

    protected void Xa() {
        bjm.i(TAG, "start init Main Progress.");
        Xg();
    }

    private void Xb() {
        bjm.i(TAG, "start init Mimikko Progress.");
    }

    private void Xc() {
        bjm.i(TAG, "in init initSkin.");
        bja.auY().b(this.aX);
        bja.auY().a(new bjg() { // from class: com.mimikko.common.-$$Lambda$AppBaseLife$AULEmjmiIKMzmGCPIiKrVysy_aM
            @Override // def.bjg
            public final void onSkinChanged() {
                AppBaseLife.Xi();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void Xi() {
        bjm.d(TAG, "enter the addSkinChangeListener");
        bgc.atT().init(bja.auY().getSkinThemeColor());
    }

    private void Xd() {
        bjm.i(TAG, "in init initLocalResolver.");
        b.init(this.aX, bgp.APPLICATION_ID);
    }

    private void Xe() {
        bjm.i(TAG, "in init initVectorCompat.");
        if (Build.VERSION.SDK_INT >= 21) {
            return;
        }
        AppCompatDelegate.setCompatVectorFromResourcesEnabled(true);
    }

    private void Xf() {
        bjm.i(TAG, "in init initArouter.");
        atr.b(this.aX);
    }

    private void Xg() {
        NotificationManager notificationManager;
        bjm.i(TAG, "in init initNotificationChannel.");
        if (Build.VERSION.SDK_INT >= 26 && (notificationManager = (NotificationManager) this.aX.getSystemService("notification")) != null) {
            notificationManager.deleteNotificationChannel(ath.bJf);
            String string = this.aX.getString(c.m.channel_name);
            String string2 = this.aX.getString(c.m.channel_description);
            NotificationChannel notificationChannel = new NotificationChannel(ath.bJf, string, 3);
            notificationChannel.setDescription(string2);
            notificationChannel.setLightColor(SupportMenu.CATEGORY_MASK);
            notificationChannel.setSound(null, null);
            notificationManager.createNotificationChannel(notificationChannel);
        }
    }

    private void Xh() {
        bhr.setDebug(bjm.avn());
        bgl.a(new bgk() { // from class: com.mimikko.common.AppBaseLife.1
            @Override // def.bgk
            public void v(String str, String str2) {
                bjm.v(str, str2);
            }

            @Override // def.bgk
            public void d(String str, String str2) {
                bjm.d(str, str2);
            }

            @Override // def.bgk
            public void i(String str, String str2) {
                bjm.i(str, str2);
            }

            @Override // def.bgk
            public void w(String str, String str2) {
                bjm.w(str, str2);
            }

            @Override // def.bgk
            public void e(String str, String str2) {
                bjm.e(str, str2);
            }

            @Override // def.bgk
            public void e(String str, String str2, Throwable th) {
                bjm.e(str, str2, th);
            }
        });
    }
}
