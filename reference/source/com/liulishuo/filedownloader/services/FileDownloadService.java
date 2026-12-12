package com.liulishuo.filedownloader.services;

import android.annotation.SuppressLint;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Intent;
import android.os.Build;
import android.os.IBinder;
import def.anr;
import def.aof;
import def.aos;
import def.aoz;
import def.apb;
import def.apc;
import def.apd;
import def.apf;
import java.lang.ref.WeakReference;

@SuppressLint({"Registered"})
/* loaded from: classes.dex */
public class FileDownloadService extends Service {
    private j bAU;
    private anr bAV;

    public static class SeparateProcessService extends FileDownloadService {
    }

    public static class SharedMainProcessService extends FileDownloadService {
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        apb.bG(this);
        try {
            apf.iU(apd.Vw().bBx);
            apf.bT(apd.Vw().bBy);
        } catch (IllegalAccessException e) {
            e.printStackTrace();
        }
        g gVar = new g();
        if (apd.Vw().bBA) {
            this.bAU = new e(new WeakReference(this), gVar);
        } else {
            this.bAU = new d(new WeakReference(this), gVar);
        }
        anr.Tu();
        this.bAV = new anr((aos) this.bAU);
        this.bAV.Tv();
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        this.bAU.a(intent, i, i2);
        j(intent);
        return 1;
    }

    private void j(Intent intent) {
        if (intent != null && intent.getBooleanExtra(aoz.bBk, false)) {
            i TR = aof.TO().TR();
            if (TR.Vr() && Build.VERSION.SDK_INT >= 26) {
                NotificationChannel notificationChannel = new NotificationChannel(TR.Vp(), TR.Vq(), 2);
                NotificationManager notificationManager = (NotificationManager) getSystemService("notification");
                if (notificationManager == null) {
                    return;
                } else {
                    notificationManager.createNotificationChannel(notificationChannel);
                }
            }
            startForeground(TR.Vo(), TR.bE(this));
            if (apc.bBo) {
                apc.c(this, "run service foreground with config: %s", TR);
            }
        }
    }

    @Override // android.app.Service
    public void onDestroy() {
        this.bAV.Tw();
        stopForeground(true);
        super.onDestroy();
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return this.bAU.onBind(intent);
    }
}
