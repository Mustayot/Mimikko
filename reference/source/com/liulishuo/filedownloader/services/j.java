package com.liulishuo.filedownloader.services;

import android.content.Intent;
import android.os.IBinder;

/* compiled from: IFileDownloadServiceHandler.java */
/* loaded from: classes.dex */
interface j {
    void a(Intent intent, int i, int i2);

    IBinder onBind(Intent intent);

    void onDestroy();
}
