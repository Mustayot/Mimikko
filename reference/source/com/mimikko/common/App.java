package com.mimikko.common;

import com.mimikko.common.network.ErrorCode;
import com.mimikko.mimikkoui.toolkit.applife.AppLifeApplication;
import def.bhr;
import def.bjl;

/* loaded from: classes.dex */
public class App extends AppLifeApplication {
    private static final String TAG = "App";
    private static App bHt;

    public static App WY() {
        return bHt;
    }

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLifeApplication, android.app.Application
    public void onCreate() {
        bhr.ix("App#onCreate");
        bHt = this;
        super.onCreate();
        registerActivityLifecycleCallbacks(bjl.avl());
        ErrorCode.a(bjl.avl());
        bhr.end("App#onCreate");
    }

    @Override // com.mimikko.mimikkoui.toolkit.applife.AppLifeApplication, android.app.Application
    public void onTerminate() {
        bjl.avl().avm();
        ErrorCode.XJ();
        unregisterActivityLifecycleCallbacks(bjl.avl());
        super.onTerminate();
    }
}
