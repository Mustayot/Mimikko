package com.mimikko.mimikkoui.toolkit.applife;

import android.app.Application;
import android.content.Context;
import android.content.res.Configuration;
import android.support.multidex.MultiDex;

/* loaded from: classes.dex */
public class AppLifeApplication extends Application {
    ApplicationDelegate cRR;

    @Override // android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        super.attachBaseContext(context);
        MultiDex.install(this);
        this.cRR = new ApplicationDelegate();
        this.cRR.e(this);
    }

    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        this.cRR.onCreate();
    }

    @Override // android.app.Application, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.cRR.onConfigurationChanged(configuration);
    }

    @Override // android.app.Application
    public void onTerminate() {
        super.onTerminate();
        this.cRR.onTerminate();
    }

    @Override // android.app.Application, android.content.ComponentCallbacks
    public void onLowMemory() {
        super.onLowMemory();
        this.cRR.onLowMemory();
    }

    @Override // android.app.Application, android.content.ComponentCallbacks2
    public void onTrimMemory(int i) {
        super.onTrimMemory(i);
        this.cRR.onTrimMemory(i);
    }
}
