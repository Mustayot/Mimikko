package com.mimikko.mimikkoui.web_library;

import android.os.Build;
import android.webkit.WebView;
import com.mimikko.mimikkoui.toolkit.applife.AppLife;
import com.mimikko.servant.utils.c;
import com.tencent.sonic.sdk.SonicConfig;
import com.tencent.sonic.sdk.SonicEngine;
import def.atj;
import def.bgc;
import def.bhh;
import def.bhp;
import def.bhr;
import def.bja;
import def.bjg;
import def.bjm;

/* loaded from: classes2.dex */
public class WebLibraryAppLife extends AppLife {
    private static final String TAG = "WebLibraryAppLife";

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public void onCreate() {
        super.onCreate();
        bjm.d(TAG, "init");
        if (bhh.aa(this.aX, atj.bJL)) {
            aws();
            Xc();
        }
    }

    private void Xc() {
        bjm.i(TAG, "in init initSkin.");
        if (Build.VERSION.SDK_INT >= 28) {
            WebView.setDataDirectorySuffix(c.djU);
        }
        bja.auY().b(this.aX);
        bja.auY().a(new bjg() { // from class: com.mimikko.mimikkoui.web_library.-$$Lambda$WebLibraryAppLife$HGGE3JxRoX6q2Pmkkms_PSQv5z0
            @Override // def.bjg
            public final void onSkinChanged() {
                WebLibraryAppLife.awu();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void awu() {
        bjm.d(TAG, "enter the addSkinChangeListener");
        bgc.atT().init(bja.auY().getSkinThemeColor());
    }

    private void aws() {
        bhp.execute(new Runnable() { // from class: com.mimikko.mimikkoui.web_library.-$$Lambda$WebLibraryAppLife$dujs9xzXpmALtskKqqvJgKhedLY
            @Override // java.lang.Runnable
            public final void run() {
                WebLibraryAppLife.this.awt();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void awt() {
        bhr.ix("WebLibraryAppLife#initSonicEngine");
        if (!SonicEngine.isGetInstanceAllowed()) {
            SonicEngine.createInstance(new com.mimikko.mimikkoui.web_library.sonic.a(this.aX), new SonicConfig.Builder().build());
        }
        bhr.end("WebLibraryAppLife#initSonicEngine");
    }
}
