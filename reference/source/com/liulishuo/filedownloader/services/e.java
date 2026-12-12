package com.liulishuo.filedownloader.services;

import android.app.Notification;
import android.content.Intent;
import android.os.IBinder;
import com.liulishuo.filedownloader.model.FileDownloadHeader;
import def.and;
import def.aor;
import def.aos;
import java.lang.ref.WeakReference;

/* compiled from: FDServiceSharedHandler.java */
/* loaded from: classes.dex */
public class e extends aos.a implements j {
    private final g bAO;
    private final WeakReference<FileDownloadService> bAP;

    /* compiled from: FDServiceSharedHandler.java */
    public interface a {
        void a(e eVar);

        void onDisconnected();
    }

    @Override // def.aos
    public void a(aor aorVar) {
    }

    @Override // def.aos
    public void b(aor aorVar) {
    }

    @Override // com.liulishuo.filedownloader.services.j
    public IBinder onBind(Intent intent) {
        return null;
    }

    e(WeakReference<FileDownloadService> weakReference, g gVar) {
        this.bAP = weakReference;
        this.bAO = gVar;
    }

    @Override // def.aos
    public boolean K(String str, String str2) {
        return this.bAO.I(str, str2);
    }

    @Override // def.aos
    public void b(String str, String str2, boolean z, int i, int i2, int i3, boolean z2, FileDownloadHeader fileDownloadHeader, boolean z3) {
        this.bAO.b(str, str2, z, i, i2, i3, z2, fileDownloadHeader, z3);
    }

    @Override // def.aos
    public boolean hZ(int i) {
        return this.bAO.hZ(i);
    }

    @Override // def.aos
    public void SS() {
        this.bAO.Tg();
    }

    @Override // def.aos
    public boolean ic(int i) {
        return this.bAO.ic(i);
    }

    @Override // def.aos
    public long ia(int i) {
        return this.bAO.hP(i);
    }

    @Override // def.aos
    public long hQ(int i) {
        return this.bAO.hQ(i);
    }

    @Override // def.aos
    public byte ib(int i) {
        return this.bAO.ib(i);
    }

    @Override // def.aos
    public boolean isIdle() {
        return this.bAO.isIdle();
    }

    @Override // def.aos
    public void startForeground(int i, Notification notification) {
        if (this.bAP == null || this.bAP.get() == null) {
            return;
        }
        this.bAP.get().startForeground(i, notification);
    }

    @Override // def.aos
    public void stopForeground(boolean z) {
        if (this.bAP == null || this.bAP.get() == null) {
            return;
        }
        this.bAP.get().stopForeground(z);
    }

    @Override // def.aos
    public boolean id(int i) {
        return this.bAO.id(i);
    }

    @Override // def.aos
    public void ST() {
        this.bAO.ST();
    }

    @Override // com.liulishuo.filedownloader.services.j
    public void a(Intent intent, int i, int i2) {
        and.SR().a(this);
    }

    @Override // com.liulishuo.filedownloader.services.j
    public void onDestroy() {
        and.SR().onDisconnected();
    }
}
