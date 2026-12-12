package com.liulishuo.filedownloader.services;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Binder;
import android.os.Build;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;
import com.liulishuo.filedownloader.event.DownloadServiceConnectChangedEvent;
import def.ams;
import def.ank;
import def.aoz;
import def.apc;
import def.apf;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* compiled from: BaseFileServiceUIGuard.java */
/* loaded from: classes.dex */
public abstract class a<CALLBACK extends Binder, INTERFACE extends IInterface> implements ServiceConnection, ank {
    private volatile INTERFACE bAC;
    private final Class<?> bzm;
    protected boolean bwp = false;
    private final HashMap<String, Object> bAD = new HashMap<>();
    private final List<Context> bAE = new ArrayList();
    private final ArrayList<Runnable> bwq = new ArrayList<>();
    private final CALLBACK bAB = SX();

    protected abstract CALLBACK SX();

    protected abstract void a(INTERFACE r1, CALLBACK callback) throws RemoteException;

    protected abstract void b(INTERFACE r1, CALLBACK callback) throws RemoteException;

    protected abstract INTERFACE c(IBinder iBinder);

    protected CALLBACK UW() {
        return this.bAB;
    }

    protected INTERFACE UX() {
        return this.bAC;
    }

    protected a(Class<?> cls) {
        this.bzm = cls;
    }

    @Override // android.content.ServiceConnection
    public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        this.bAC = c(iBinder);
        if (apc.bBo) {
            apc.c(this, "onServiceConnected %s %s", componentName, this.bAC);
        }
        try {
            b((a<CALLBACK, INTERFACE>) this.bAC, (INTERFACE) this.bAB);
        } catch (RemoteException e) {
            e.printStackTrace();
        }
        List list = (List) this.bwq.clone();
        this.bwq.clear();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ((Runnable) it.next()).run();
        }
        ams.Sy().c(new DownloadServiceConnectChangedEvent(DownloadServiceConnectChangedEvent.ConnectStatus.connected, this.bzm));
    }

    @Override // android.content.ServiceConnection
    public void onServiceDisconnected(ComponentName componentName) {
        if (apc.bBo) {
            apc.c(this, "onServiceDisconnected %s %s", componentName, this.bAC);
        }
        cp(true);
    }

    private void cp(boolean z) {
        if (!z && this.bAC != null) {
            try {
                a(this.bAC, this.bAB);
            } catch (RemoteException e) {
                e.printStackTrace();
            }
        }
        if (apc.bBo) {
            apc.c(this, "release connect resources %s", this.bAC);
        }
        this.bAC = null;
        ams.Sy().c(new DownloadServiceConnectChangedEvent(z ? DownloadServiceConnectChangedEvent.ConnectStatus.lost : DownloadServiceConnectChangedEvent.ConnectStatus.disconnected, this.bzm));
    }

    @Override // def.ank
    public void bB(Context context) {
        b(context, (Runnable) null);
    }

    @Override // def.ank
    public void b(Context context, Runnable runnable) {
        if (apf.bH(context)) {
            throw new IllegalStateException("Fatal-Exception: You can't bind the FileDownloadService in :filedownloader process.\n It's the invalid operation and is likely to cause unexpected problems.\n Maybe you want to use non-separate process mode for FileDownloader, More detail about non-separate mode, please move to wiki manually: https://github.com/lingochamp/FileDownloader/wiki/filedownloader.properties");
        }
        if (apc.bBo) {
            apc.c(this, "bindStartByContext %s", context.getClass().getSimpleName());
        }
        Intent intent = new Intent(context, this.bzm);
        if (runnable != null && !this.bwq.contains(runnable)) {
            this.bwq.add(runnable);
        }
        if (!this.bAE.contains(context)) {
            this.bAE.add(context);
        }
        this.bwp = apf.bM(context);
        intent.putExtra(aoz.bBk, this.bwp);
        context.bindService(intent, this, 1);
        if (this.bwp) {
            if (apc.bBo) {
                apc.c(this, "start foreground service", new Object[0]);
            }
            if (Build.VERSION.SDK_INT >= 26) {
                context.startForegroundService(intent);
                return;
            }
            return;
        }
        context.startService(intent);
    }

    @Override // def.ank
    public void bC(Context context) {
        if (this.bAE.contains(context)) {
            if (apc.bBo) {
                apc.c(this, "unbindByContext %s", context);
            }
            this.bAE.remove(context);
            if (this.bAE.isEmpty()) {
                cp(false);
            }
            Intent intent = new Intent(context, this.bzm);
            context.unbindService(this);
            context.stopService(intent);
        }
    }

    @Override // def.ank
    public boolean SU() {
        return this.bwp;
    }

    protected Object dG(String str) {
        return this.bAD.remove(str);
    }

    protected String ai(Object obj) {
        if (obj == null) {
            return null;
        }
        String obj2 = obj.toString();
        this.bAD.put(obj2, obj);
        return obj2;
    }

    @Override // def.ank
    public boolean isConnected() {
        return UX() != null;
    }
}
