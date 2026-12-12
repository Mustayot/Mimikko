package com.mimikko.mimikkoui.toolkit.applife;

import android.app.Application;
import android.content.res.Configuration;

/* compiled from: IAppLife.java */
/* loaded from: classes.dex */
public interface a {
    void e(Application application);

    int eU();

    boolean enable();

    void onConfigurationChanged(Configuration configuration);

    void onCreate();

    void onLowMemory();

    void onTerminate();

    void onTrimMemory(int i);
}
