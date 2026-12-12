package com.mimikko.mimikkoui.feature_launcher_settings.utils;

import android.app.Application;
import com.mimikko.mimikkoui.toolkit.applife.AppLife;
import def.atg;
import def.ath;
import def.bgl;
import def.bgp;
import def.bjm;
import def.bjo;

/* loaded from: classes.dex */
public class DevelopAppLife extends AppLife {
    private static final int aHK = 10;
    private final String TAG = "DevelopAppLife";

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public int eU() {
        return 10;
    }

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public void e(Application application) {
        super.e(application);
        bjm.d("DevelopAppLife", " DevelopAppLife attachBaseContext=" + application);
    }

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public void onCreate() {
        super.onCreate();
        bjm.d("DevelopAppLife", " DevelopAppLife onCreate");
        com.mimikko.common.network.a.XG();
        a.afU().init(this.aX);
        ath.bIT = a.afU().afV();
        ath.bJp = a.afU().afX();
        ath.bJs = fI(a.afU().afY());
        ath.bJr = fI(a.afU().afZ());
        ath.bJq = fI(a.afU().aga());
        ath.bJt = fI(a.afU().agb());
        ath.bJv = bjo.gM(this.aX).getBoolean(com.mimikko.common.settings.b.bLw, ath.bJv);
        ath.bJu = bjo.gM(this.aX).getBoolean(com.mimikko.common.settings.b.bLx, ath.bJu);
        ath.bJw = a.afU().agc();
        bgl.d("DevelopAppLife", " isTestNoteHmtl = " + a.afU().agc() + " = " + ath.bJw);
        atg.bIL = a.afU().age();
        atg.bIK = a.afU().agd();
        bgl.d("DevelopAppLife", " SHORTCUT_MENU_ANIMATE_OUT_DURATION = " + a.afU().age() + " SHORTCUT_MENU_ANIMATE_IN_DURATION " + a.afU().agd());
    }

    private String fI(String str) {
        if (str == null) {
            return null;
        }
        return str.replace(ath.bJi, ath.bIT ? ath.bJg : ath.bJh);
    }

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public boolean enable() {
        return bgp.afV();
    }
}
