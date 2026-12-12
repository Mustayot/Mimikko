package com.amap.api.location;

import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.os.IBinder;
import def.aqb;
import def.asd;
import def.asi;
import def.asj;

/* loaded from: classes.dex */
public class APSService extends Service {
    private c oS;

    /* JADX WARN: Can't wrap try/catch for region: R(11:0|1|2|(1:4)(8:18|(1:20)|7|8|(1:10)|11|12|13)|5|7|8|(0)|11|12|13) */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x0042, code lost:
    
        r8 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x0043, code lost:
    
        def.asj.b(r8, "APSService", "onCreate");
     */
    /* JADX WARN: Removed duplicated region for block: B:10:0x0035 A[Catch: Throwable -> 0x0042, TryCatch #1 {Throwable -> 0x0042, blocks: (B:8:0x0031, B:10:0x0035, B:11:0x003c), top: B:7:0x0031 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void I(Context context) {
        c asiVar;
        if (!asd.bR(context)) {
            if (this.oS == null) {
                asiVar = new asi(this);
            }
            if (this.oS == null) {
                this.oS = new asi(this);
            }
            this.oS.onCreate();
            super.onCreate();
        }
        asiVar = (c) aqb.a(context, asj.ej("loc"), "com.amap.api.location.APSServiceWrapper", asi.class, new Class[]{Context.class}, new Object[]{context});
        this.oS = asiVar;
        if (this.oS == null) {
        }
        this.oS.onCreate();
        super.onCreate();
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        try {
            return this.oS.onBind(intent);
        } catch (Throwable th) {
            asj.b(th, "APSService", "onBind");
            return null;
        }
    }

    @Override // android.app.Service
    public void onCreate() {
        I(this);
    }

    @Override // android.app.Service
    public void onDestroy() {
        try {
            this.oS.onDestroy();
        } catch (Throwable th) {
            asj.b(th, "APSService", "onDestroy");
        }
        super.onDestroy();
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        try {
            return this.oS.onStartCommand(intent, i, i2);
        } catch (Throwable th) {
            asj.b(th, "APSService", "onStartCommand");
            return super.onStartCommand(intent, i, i2);
        }
    }
}
