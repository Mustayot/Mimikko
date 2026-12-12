package com.liulishuo.filedownloader.services;

import android.app.Notification;
import android.content.Intent;
import android.os.IBinder;
import android.os.RemoteCallbackList;
import android.os.RemoteException;
import com.liulishuo.filedownloader.message.MessageSnapshot;
import com.liulishuo.filedownloader.message.c;
import com.liulishuo.filedownloader.model.FileDownloadHeader;
import def.aor;
import def.aos;
import def.apc;
import java.lang.ref.WeakReference;

/* compiled from: FDServiceSeparateHandler.java */
/* loaded from: classes.dex */
public class d extends aos.a implements c.b, j {
    private final RemoteCallbackList<aor> bAN = new RemoteCallbackList<>();
    private final g bAO;
    private final WeakReference<FileDownloadService> bAP;

    @Override // com.liulishuo.filedownloader.services.j
    public void a(Intent intent, int i, int i2) {
    }

    @Override // com.liulishuo.filedownloader.services.j
    public IBinder onBind(Intent intent) {
        return this;
    }

    private synchronized int v(MessageSnapshot messageSnapshot) {
        int beginBroadcast;
        RemoteCallbackList<aor> remoteCallbackList;
        beginBroadcast = this.bAN.beginBroadcast();
        for (int i = 0; i < beginBroadcast; i++) {
            try {
                try {
                    this.bAN.getBroadcastItem(i).q(messageSnapshot);
                } catch (Throwable th) {
                    this.bAN.finishBroadcast();
                    throw th;
                }
            } catch (RemoteException e) {
                apc.a(this, e, "callback error", new Object[0]);
                remoteCallbackList = this.bAN;
            }
        }
        remoteCallbackList = this.bAN;
        remoteCallbackList.finishBroadcast();
        return beginBroadcast;
    }

    d(WeakReference<FileDownloadService> weakReference, g gVar) {
        this.bAP = weakReference;
        this.bAO = gVar;
        com.liulishuo.filedownloader.message.c.UF().a(this);
    }

    @Override // def.aos
    public void a(aor aorVar) throws RemoteException {
        this.bAN.register(aorVar);
    }

    @Override // def.aos
    public void b(aor aorVar) throws RemoteException {
        this.bAN.unregister(aorVar);
    }

    @Override // def.aos
    public boolean K(String str, String str2) throws RemoteException {
        return this.bAO.I(str, str2);
    }

    @Override // def.aos
    public void b(String str, String str2, boolean z, int i, int i2, int i3, boolean z2, FileDownloadHeader fileDownloadHeader, boolean z3) throws RemoteException {
        this.bAO.b(str, str2, z, i, i2, i3, z2, fileDownloadHeader, z3);
    }

    @Override // def.aos
    public boolean hZ(int i) throws RemoteException {
        return this.bAO.hZ(i);
    }

    @Override // def.aos
    public void SS() throws RemoteException {
        this.bAO.Tg();
    }

    @Override // def.aos
    public boolean ic(int i) throws RemoteException {
        return this.bAO.ic(i);
    }

    @Override // def.aos
    public long ia(int i) throws RemoteException {
        return this.bAO.hP(i);
    }

    @Override // def.aos
    public long hQ(int i) throws RemoteException {
        return this.bAO.hQ(i);
    }

    @Override // def.aos
    public byte ib(int i) throws RemoteException {
        return this.bAO.ib(i);
    }

    @Override // def.aos
    public boolean isIdle() throws RemoteException {
        return this.bAO.isIdle();
    }

    @Override // def.aos
    public void startForeground(int i, Notification notification) throws RemoteException {
        if (this.bAP == null || this.bAP.get() == null) {
            return;
        }
        this.bAP.get().startForeground(i, notification);
    }

    @Override // def.aos
    public void stopForeground(boolean z) throws RemoteException {
        if (this.bAP == null || this.bAP.get() == null) {
            return;
        }
        this.bAP.get().stopForeground(z);
    }

    @Override // def.aos
    public boolean id(int i) throws RemoteException {
        return this.bAO.id(i);
    }

    @Override // def.aos
    public void ST() throws RemoteException {
        this.bAO.ST();
    }

    @Override // com.liulishuo.filedownloader.services.j
    public void onDestroy() {
        com.liulishuo.filedownloader.message.c.UF().a(null);
    }

    @Override // com.liulishuo.filedownloader.message.c.b
    public void r(MessageSnapshot messageSnapshot) {
        v(messageSnapshot);
    }
}
