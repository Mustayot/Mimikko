package org.greenrobot.greendao.async;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import def.cht;
import def.chu;
import def.cid;
import def.ciy;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/* compiled from: AsyncOperationExecutor.java */
/* loaded from: classes2.dex */
class b implements Handler.Callback, Runnable {
    private static ExecutorService executorService = Executors.newCachedThreadPool();
    private volatile boolean ecM;
    private volatile c ecO;
    private volatile c ecP;
    private int ecR;
    private int ecS;
    private Handler ecT;
    private int ecU;
    private final BlockingQueue<AsyncOperation> ecL = new LinkedBlockingQueue();
    private volatile int ecN = 50;
    private volatile int ecQ = 50;

    b() {
    }

    public void b(AsyncOperation asyncOperation) {
        synchronized (this) {
            int i = this.ecU + 1;
            this.ecU = i;
            asyncOperation.ecJ = i;
            this.ecL.add(asyncOperation);
            this.ecR++;
            if (!this.ecM) {
                this.ecM = true;
                executorService.execute(this);
            }
        }
    }

    public int aYc() {
        return this.ecN;
    }

    public void sU(int i) {
        this.ecN = i;
    }

    public int aYd() {
        return this.ecQ;
    }

    public void sV(int i) {
        this.ecQ = i;
    }

    public c aYe() {
        return this.ecO;
    }

    public void a(c cVar) {
        this.ecO = cVar;
    }

    public c aYf() {
        return this.ecP;
    }

    public void b(c cVar) {
        this.ecP = cVar;
    }

    public synchronized boolean isCompleted() {
        return this.ecR == this.ecS;
    }

    public synchronized void aYg() {
        while (!isCompleted()) {
            try {
                wait();
            } catch (InterruptedException e) {
                throw new cht("Interrupted while waiting for all operations to complete", e);
            }
        }
    }

    public synchronized boolean sT(int i) {
        if (!isCompleted()) {
            try {
                wait(i);
            } catch (InterruptedException e) {
                throw new cht("Interrupted while waiting for all operations to complete", e);
            }
        }
        return isCompleted();
    }

    @Override // java.lang.Runnable
    public void run() {
        AsyncOperation poll;
        while (true) {
            try {
                AsyncOperation poll2 = this.ecL.poll(1L, TimeUnit.SECONDS);
                if (poll2 == null) {
                    synchronized (this) {
                        poll2 = this.ecL.poll();
                        if (poll2 == null) {
                            return;
                        }
                    }
                }
                if (poll2.aXU() && (poll = this.ecL.poll(this.ecQ, TimeUnit.MILLISECONDS)) != null) {
                    if (poll2.a(poll)) {
                        a(poll2, poll);
                    } else {
                        d(poll2);
                        d(poll);
                    }
                } else {
                    d(poll2);
                }
            } catch (InterruptedException e) {
                chu.w(Thread.currentThread().getName() + " was interruppted", e);
                return;
            } finally {
                this.ecM = false;
            }
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:47:0x0061, code lost:
    
        r3 = false;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void a(AsyncOperation asyncOperation, AsyncOperation asyncOperation2) {
        boolean z;
        ArrayList arrayList = new ArrayList();
        arrayList.add(asyncOperation);
        arrayList.add(asyncOperation2);
        cid aXB = asyncOperation.aXB();
        aXB.beginTransaction();
        boolean z2 = false;
        int i = 0;
        while (true) {
            try {
                z = true;
                if (i >= arrayList.size()) {
                    break;
                }
                AsyncOperation asyncOperation3 = (AsyncOperation) arrayList.get(i);
                e(asyncOperation3);
                if (asyncOperation3.isFailed()) {
                    break;
                }
                if (i == arrayList.size() - 1) {
                    AsyncOperation peek = this.ecL.peek();
                    if (i >= this.ecN || !asyncOperation3.a(peek)) {
                        break;
                    }
                    AsyncOperation remove = this.ecL.remove();
                    if (remove != peek) {
                        throw new cht("Internal error: peeked op did not match removed op");
                    }
                    arrayList.add(remove);
                }
                i++;
            } catch (Throwable th) {
                try {
                    aXB.endTransaction();
                } catch (RuntimeException e) {
                    chu.j("Async transaction could not be ended, success so far was: false", e);
                }
                throw th;
            }
        }
        aXB.setTransactionSuccessful();
        try {
            aXB.endTransaction();
            z2 = z;
        } catch (RuntimeException e2) {
            chu.j("Async transaction could not be ended, success so far was: " + z, e2);
        }
        if (z2) {
            int size = arrayList.size();
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                AsyncOperation asyncOperation4 = (AsyncOperation) it.next();
                asyncOperation4.ecI = size;
                c(asyncOperation4);
            }
            return;
        }
        chu.pu("Reverted merged transaction because one of the operations failed. Executing operations one by one instead...");
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            AsyncOperation asyncOperation5 = (AsyncOperation) it2.next();
            asyncOperation5.reset();
            d(asyncOperation5);
        }
    }

    private void c(AsyncOperation asyncOperation) {
        asyncOperation.aXY();
        c cVar = this.ecO;
        if (cVar != null) {
            cVar.h(asyncOperation);
        }
        if (this.ecP != null) {
            if (this.ecT == null) {
                this.ecT = new Handler(Looper.getMainLooper(), this);
            }
            this.ecT.sendMessage(this.ecT.obtainMessage(1, asyncOperation));
        }
        synchronized (this) {
            this.ecS++;
            if (this.ecS == this.ecR) {
                notifyAll();
            }
        }
    }

    private void d(AsyncOperation asyncOperation) {
        e(asyncOperation);
        c(asyncOperation);
    }

    private void e(AsyncOperation asyncOperation) {
        asyncOperation.ecF = System.currentTimeMillis();
        try {
            switch (asyncOperation.ecC) {
                case Delete:
                    asyncOperation.ecv.dY(asyncOperation.ecE);
                    break;
                case DeleteInTxIterable:
                    asyncOperation.ecv.aP((Iterable) asyncOperation.ecE);
                    break;
                case DeleteInTxArray:
                    asyncOperation.ecv.an((Object[]) asyncOperation.ecE);
                    break;
                case Insert:
                    asyncOperation.ecv.dU(asyncOperation.ecE);
                    break;
                case InsertInTxIterable:
                    asyncOperation.ecv.aM((Iterable) asyncOperation.ecE);
                    break;
                case InsertInTxArray:
                    asyncOperation.ecv.ak((Object[]) asyncOperation.ecE);
                    break;
                case InsertOrReplace:
                    asyncOperation.ecv.dW(asyncOperation.ecE);
                    break;
                case InsertOrReplaceInTxIterable:
                    asyncOperation.ecv.aN((Iterable) asyncOperation.ecE);
                    break;
                case InsertOrReplaceInTxArray:
                    asyncOperation.ecv.al((Object[]) asyncOperation.ecE);
                    break;
                case Update:
                    asyncOperation.ecv.eb(asyncOperation.ecE);
                    break;
                case UpdateInTxIterable:
                    asyncOperation.ecv.aR((Iterable) asyncOperation.ecE);
                    break;
                case UpdateInTxArray:
                    asyncOperation.ecv.ap((Object[]) asyncOperation.ecE);
                    break;
                case TransactionRunnable:
                    f(asyncOperation);
                    break;
                case TransactionCallable:
                    g(asyncOperation);
                    break;
                case QueryList:
                    asyncOperation.result = ((ciy) asyncOperation.ecE).aYU().list();
                    break;
                case QueryUnique:
                    asyncOperation.result = ((ciy) asyncOperation.ecE).aYU().aYX();
                    break;
                case DeleteByKey:
                    asyncOperation.ecv.dZ(asyncOperation.ecE);
                    break;
                case DeleteAll:
                    asyncOperation.ecv.aXw();
                    break;
                case Load:
                    asyncOperation.result = asyncOperation.ecv.y(asyncOperation.ecE);
                    break;
                case LoadAll:
                    asyncOperation.result = asyncOperation.ecv.aXu();
                    break;
                case Count:
                    asyncOperation.result = Long.valueOf(asyncOperation.ecv.count());
                    break;
                case Refresh:
                    asyncOperation.ecv.ea(asyncOperation.ecE);
                    break;
                default:
                    throw new cht("Unsupported operation: " + asyncOperation.ecC);
            }
        } catch (Throwable th) {
            asyncOperation.throwable = th;
        }
        asyncOperation.ecG = System.currentTimeMillis();
    }

    private void f(AsyncOperation asyncOperation) {
        cid aXB = asyncOperation.aXB();
        aXB.beginTransaction();
        try {
            ((Runnable) asyncOperation.ecE).run();
            aXB.setTransactionSuccessful();
        } finally {
            aXB.endTransaction();
        }
    }

    private void g(AsyncOperation asyncOperation) throws Exception {
        cid aXB = asyncOperation.aXB();
        aXB.beginTransaction();
        try {
            asyncOperation.result = ((Callable) asyncOperation.ecE).call();
            aXB.setTransactionSuccessful();
        } finally {
            aXB.endTransaction();
        }
    }

    @Override // android.os.Handler.Callback
    public boolean handleMessage(Message message) {
        c cVar = this.ecP;
        if (cVar == null) {
            return false;
        }
        cVar.h((AsyncOperation) message.obj);
        return false;
    }
}
