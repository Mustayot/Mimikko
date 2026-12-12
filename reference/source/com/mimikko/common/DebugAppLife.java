package com.mimikko.common;

import android.os.StrictMode;
import com.mimikko.common.utils.d;
import com.mimikko.mimikkoui.toolkit.applife.AppLife;
import def.bgl;
import def.bnm;

/* loaded from: classes.dex */
public class DebugAppLife extends AppLife {
    private static final String TAG = "DebugAppLife";

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public boolean enable() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public void onCreate() {
        super.onCreate();
        bgl.d(TAG, "onCreate...");
        Xk();
        d.cs(this.aX);
        if (bnm.hI(this.aX)) {
        }
    }

    private void Xk() {
        StrictMode.setThreadPolicy(new StrictMode.ThreadPolicy.Builder().detectAll().penaltyLog().build());
        StrictMode.setVmPolicy(new StrictMode.VmPolicy.Builder().detectAll().penaltyLog().build());
    }
}
