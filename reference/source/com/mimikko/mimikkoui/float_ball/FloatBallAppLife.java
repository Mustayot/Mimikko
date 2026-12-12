package com.mimikko.mimikkoui.float_ball;

import android.app.Application;
import android.content.Context;
import com.mimikko.mimikkoui.toolkit.applife.AppLife;
import def.bhh;
import def.bhp;
import def.ee;

/* loaded from: classes2.dex */
public class FloatBallAppLife extends AppLife {
    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public void onCreate() {
        super.onCreate();
        if (bhh.aa(this.aX, "")) {
            final Application application = this.aX;
            if (g.dY(application)) {
                bhp.d(new Runnable() { // from class: com.mimikko.mimikkoui.float_ball.-$$Lambda$FloatBallAppLife$sI_m9TergoCzhtAbRONBm7eFTN0
                    @Override // java.lang.Runnable
                    public final void run() {
                        FloatBallAppLife.dx(application);
                    }
                }, 100L);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void dx(Context context) {
        if (ee.ey().check(context)) {
            d.agP().dR(context);
        }
    }
}
