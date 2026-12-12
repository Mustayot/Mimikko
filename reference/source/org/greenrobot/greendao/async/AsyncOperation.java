package org.greenrobot.greendao.async;

import def.chq;
import def.cht;
import def.cid;

/* loaded from: classes2.dex */
public class AsyncOperation {
    public static final int ecA = 2;
    public static final int ecB = 4;
    public static final int ecz = 1;
    private volatile boolean completed;
    final OperationType ecC;
    private final cid ecD;
    final Object ecE;
    volatile long ecF;
    volatile long ecG;
    final Exception ecH;
    volatile int ecI;
    int ecJ;
    final chq<Object, Object> ecv;
    final int flags;
    volatile Object result;
    volatile Throwable throwable;

    public enum OperationType {
        Insert,
        InsertInTxIterable,
        InsertInTxArray,
        InsertOrReplace,
        InsertOrReplaceInTxIterable,
        InsertOrReplaceInTxArray,
        Update,
        UpdateInTxIterable,
        UpdateInTxArray,
        Delete,
        DeleteInTxIterable,
        DeleteInTxArray,
        DeleteByKey,
        DeleteAll,
        TransactionRunnable,
        TransactionCallable,
        QueryList,
        QueryUnique,
        Load,
        LoadAll,
        Count,
        Refresh
    }

    AsyncOperation(OperationType operationType, chq<?, ?> chqVar, cid cidVar, Object obj, int i) {
        this.ecC = operationType;
        this.flags = i;
        this.ecv = chqVar;
        this.ecD = cidVar;
        this.ecE = obj;
        this.ecH = (i & 4) != 0 ? new Exception("AsyncOperation was created here") : null;
    }

    public Throwable getThrowable() {
        return this.throwable;
    }

    public void T(Throwable th) {
        this.throwable = th;
    }

    public OperationType aXS() {
        return this.ecC;
    }

    public Object aXT() {
        return this.ecE;
    }

    public synchronized Object getResult() {
        if (!this.completed) {
            aXX();
        }
        if (this.throwable != null) {
            throw new a(this, this.throwable);
        }
        return this.result;
    }

    public boolean aXU() {
        return (this.flags & 1) != 0;
    }

    cid aXB() {
        return this.ecD != null ? this.ecD : this.ecv.aXB();
    }

    boolean a(AsyncOperation asyncOperation) {
        return asyncOperation != null && aXU() && asyncOperation.aXU() && aXB() == asyncOperation.aXB();
    }

    public long aXV() {
        return this.ecF;
    }

    public long aXW() {
        return this.ecG;
    }

    public long getDuration() {
        if (this.ecG == 0) {
            throw new cht("This operation did not yet complete");
        }
        return this.ecG - this.ecF;
    }

    public boolean isFailed() {
        return this.throwable != null;
    }

    public boolean isCompleted() {
        return this.completed;
    }

    public synchronized Object aXX() {
        while (!this.completed) {
            try {
                wait();
            } catch (InterruptedException e) {
                throw new cht("Interrupted while waiting for operation to complete", e);
            }
        }
        return this.result;
    }

    public synchronized boolean sT(int i) {
        if (!this.completed) {
            try {
                wait(i);
            } catch (InterruptedException e) {
                throw new cht("Interrupted while waiting for operation to complete", e);
            }
        }
        return this.completed;
    }

    synchronized void aXY() {
        this.completed = true;
        notifyAll();
    }

    public boolean aXZ() {
        return this.completed && this.throwable == null;
    }

    public int aYa() {
        return this.ecI;
    }

    public int getSequenceNumber() {
        return this.ecJ;
    }

    void reset() {
        this.ecF = 0L;
        this.ecG = 0L;
        this.completed = false;
        this.throwable = null;
        this.result = null;
        this.ecI = 0;
    }

    public Exception aYb() {
        return this.ecH;
    }
}
