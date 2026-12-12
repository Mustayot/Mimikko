package com.mimikko.mimikkoui.eyeshield;

import android.app.Application;
import android.content.Context;
import com.mimikko.mimikkoui.toolkit.applife.AppLife;
import def.bhh;
import def.bhp;
import def.ee;

/* loaded from: classes.dex */
public class EyeShieldAppLife extends AppLife {
    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public void onCreate() {
        super.onCreate();
        if (bhh.fv(this.aX)) {
            final Application application = this.aX;
            if (e.dI(application)) {
                bhp.d(new Runnable() { // from class: com.mimikko.mimikkoui.eyeshield.-$$Lambda$EyeShieldAppLife$JXcqQfN-xn51WKAzm2YxkYXcs_4
                    @Override // java.lang.Runnable
                    public final void run() {
                        EyeShieldAppLife.dx(application);
                    }
                }, 200L);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void dx(Context context) {
        if (ee.ey().check(context)) {
            c.abP().dy(context);
        }
    }
}
