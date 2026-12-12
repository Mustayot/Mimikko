package com.mimikko.mimikkoui.launcher3;

import android.app.Application;
import com.mimikko.mimikkoui.toolkit.applife.AppLife;
import def.bah;
import def.bey;
import def.bgp;
import def.bhh;
import def.bhp;
import def.bhr;
import def.zb;
import def.zo;

/* loaded from: classes2.dex */
public class Launcher3AppLife extends AppLife {
    private static final String TAG = "Launcher3AppLife";

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public void e(Application application) {
        super.e(application);
        if (bgp.afV() && bhh.aa(this.aX, "")) {
            bhr.ix("Launcher3#init");
        }
    }

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public void onCreate() {
        super.onCreate();
        bey.hU("mimikko_sp");
        if (bhh.aa(this.aX, "")) {
            bhp.execute(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.-$$Lambda$Launcher3AppLife$PhrjCEoNu3xrqY3GfL8TuNMxi18
                @Override // java.lang.Runnable
                public final void run() {
                    Launcher3AppLife.this.agD();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void agD() {
        bhr.ix("Pinyin.init");
        zb.a b = zb.GV().b(zo.bq(this.aX));
        b.b(new bah(this.aX));
        zb.a(b);
        bhr.end("Pinyin.init");
    }
}
