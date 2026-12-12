package com.amap.api.location;

import android.app.PendingIntent;

/* compiled from: LocationManagerBase.java */
/* loaded from: classes.dex */
public interface d {
    void a(PendingIntent pendingIntent, String str);

    void a(AMapLocationClientOption aMapLocationClientOption);

    void a(b bVar);

    void a(String str, double d, double d2, float f, long j, PendingIntent pendingIntent);

    void b(PendingIntent pendingIntent);

    void b(b bVar);

    void gi();

    void gj();

    AMapLocation gk();

    void gl();

    void gm();

    boolean isStarted();

    void onDestroy();
}
