package com.liulishuo.filedownloader.services;

import android.util.SparseArray;
import def.aog;
import def.apa;
import def.apc;
import def.apd;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ThreadPoolExecutor;

/* compiled from: FileDownloadThreadPool.java */
/* loaded from: classes.dex */
class h {
    private int bAY;
    private ThreadPoolExecutor mThreadPool;
    private SparseArray<aog> bAW = new SparseArray<>();
    private final String bAX = "Network";
    private int bAZ = 0;

    h(int i) {
        this.mThreadPool = apa.p(i, "Network");
        this.bAY = i;
    }

    public synchronized boolean ic(int i) {
        if (Vm() > 0) {
            apc.d(this, "Can't change the max network thread count, because the  network thread pool isn't in IDLE, please try again after all running tasks are completed or invoking FileDownloader#pauseAll directly.", new Object[0]);
            return false;
        }
        int iT = apd.iT(i);
        if (apc.bBo) {
            apc.c(this, "change the max network thread count, from %d to %d", Integer.valueOf(this.bAY), Integer.valueOf(iT));
        }
        List<Runnable> shutdownNow = this.mThreadPool.shutdownNow();
        this.mThreadPool = apa.p(iT, "Network");
        if (shutdownNow.size() > 0) {
            apc.d(this, "recreate the network thread pool and discard %d tasks", Integer.valueOf(shutdownNow.size()));
        }
        this.bAY = iT;
        return true;
    }

    public void a(aog aogVar) {
        aogVar.TZ();
        synchronized (this) {
            this.bAW.put(aogVar.getId(), aogVar);
        }
        this.mThreadPool.execute(aogVar);
        if (this.bAZ >= 600) {
            Vl();
            this.bAZ = 0;
        } else {
            this.bAZ++;
        }
    }

    public void cancel(int i) {
        Vl();
        synchronized (this) {
            aog aogVar = this.bAW.get(i);
            if (aogVar != null) {
                aogVar.pause();
                boolean remove = this.mThreadPool.remove(aogVar);
                if (apc.bBo) {
                    apc.c(this, "successful cancel %d %B", Integer.valueOf(i), Boolean.valueOf(remove));
                }
            }
            this.bAW.remove(i);
        }
    }

    private synchronized void Vl() {
        SparseArray<aog> sparseArray = new SparseArray<>();
        int size = this.bAW.size();
        for (int i = 0; i < size; i++) {
            int keyAt = this.bAW.keyAt(i);
            aog aogVar = this.bAW.get(keyAt);
            if (aogVar != null && aogVar.isAlive()) {
                sparseArray.put(keyAt, aogVar);
            }
        }
        this.bAW = sparseArray;
    }

    public boolean iQ(int i) {
        aog aogVar = this.bAW.get(i);
        return aogVar != null && aogVar.isAlive();
    }

    public int n(String str, int i) {
        if (str == null) {
            return 0;
        }
        int size = this.bAW.size();
        for (int i2 = 0; i2 < size; i2++) {
            aog valueAt = this.bAW.valueAt(i2);
            if (valueAt != null && valueAt.isAlive() && valueAt.getId() != i && str.equals(valueAt.Ug())) {
                return valueAt.getId();
            }
        }
        return 0;
    }

    public synchronized int Vm() {
        Vl();
        return this.bAW.size();
    }

    public synchronized List<Integer> Vn() {
        ArrayList arrayList;
        Vl();
        arrayList = new ArrayList();
        for (int i = 0; i < this.bAW.size(); i++) {
            arrayList.add(Integer.valueOf(this.bAW.get(this.bAW.keyAt(i)).getId()));
        }
        return arrayList;
    }
}
