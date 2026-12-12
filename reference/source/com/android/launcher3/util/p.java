package com.android.launcher3.util;

import android.os.Looper;
import android.os.MessageQueue;
import com.android.launcher3.bf;

/* compiled from: LooperIdleLock.java */
/* loaded from: classes.dex */
public class p implements MessageQueue.IdleHandler, Runnable {
    private boolean amI = true;
    private final Object mLock;

    public p(Object obj, Looper looper) {
        this.mLock = obj;
        if (bf.Jt) {
            looper.getQueue().addIdleHandler(this);
        } else {
            new o(looper).execute(this);
        }
    }

    @Override // java.lang.Runnable
    public void run() {
        Looper.myQueue().addIdleHandler(this);
    }

    @Override // android.os.MessageQueue.IdleHandler
    public boolean queueIdle() {
        synchronized (this.mLock) {
            this.amI = false;
            this.mLock.notify();
        }
        return false;
    }

    public boolean D(long j) {
        if (this.amI) {
            try {
                this.mLock.wait(j);
            } catch (InterruptedException unused) {
            }
        }
        return this.amI;
    }
}
