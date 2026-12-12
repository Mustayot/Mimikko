/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bqz
 * 原始类名 : QuerySubscription
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bqz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicLong;

/* compiled from: QuerySubscription.java */
/* loaded from: classes3.dex */
public class QuerySubscription<T> implements Subscription {
    private final io.requery.query.aj<T> dDf;
    private final AtomicBoolean dHg = new AtomicBoolean();
    private final AtomicLong dHh = new AtomicLong();
    private final AtomicLong requested = new AtomicLong();
    private final ckg<? super T> subscriber;

    public bqz(io.requery.query.aj<T> ajVar, ckg<? super T> ckgVar) {
        this.dDf = ajVar;
        this.subscriber = ckgVar;
    }

    @Override // def.ckh
    public void request(long j) {
        if (j == bzw.MAX_VALUE) {
            try {
                if (this.requested.compareAndSet(0L, bzw.MAX_VALUE)) {
                    aJi();
                }
            } catch (Throwable th) {
                this.subscriber.onError(th);
                return;
            }
        }
        if (j > 0 && add(this.requested, j) == 0) {
            df(j);
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:10:0x0024, code lost:
    
        r4.subscriber.onComplete();
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void aJi() {
        io.requery.util.d<T> aHJ = this.dDf.aHJ();
        while (true) {
            Throwable th = null;
            try {
                if (!this.dHg.get()) {
                    if (!aHJ.hasNext()) {
                        break;
                    }
                    this.subscriber.onNext(aHJ.next());
                    this.dHh.incrementAndGet();
                } else {
                    break;
                }
            } catch (Throwable th2) {
                if (aHJ != null) {
                    if (th != null) {
                        try {
                            aHJ.close();
                        } catch (Throwable th3) {
                            th.addSuppressed(th3);
                        }
                    } else {
                        aHJ.close();
                    }
                }
                throw th2;
            }
        }
        if (aHJ != null) {
            aHJ.close();
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:20:0x0047, code lost:
    
        r9.subscriber.onComplete();
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x004c, code lost:
    
        if (r4 == null) goto L37;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x004e, code lost:
    
        r4.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0075, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void df(long j) {
        long j2 = j;
        while (true) {
            long j3 = 0;
            if (j2 <= 0) {
                return;
            }
            io.requery.util.d<T> cl = this.dDf.cl(this.dHh.intValue(), (int) j);
            Throwable th = null;
            while (true) {
                try {
                    try {
                        if (this.dHg.get() || !cl.hasNext()) {
                            break;
                        }
                        long j4 = 1 + j3;
                        if (j3 >= j2) {
                            j3 = j4;
                            break;
                        } else {
                            this.subscriber.onNext(cl.next());
                            j3 = j4;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        throw th;
                    }
                } catch (Throwable th3) {
                    if (cl != null) {
                        if (th != null) {
                            try {
                                cl.close();
                            } catch (Throwable th4) {
                                th.addSuppressed(th4);
                            }
                        } else {
                            cl.close();
                        }
                    }
                    throw th3;
                }
            }
            this.dHh.addAndGet(j3);
            if (!this.dHg.get() && j3 < j2) {
                break;
            }
            j2 = this.requested.addAndGet(-j2);
            if (cl != null) {
                cl.close();
            }
        }
    }

    @Override // def.ckh
    public void cancel() {
        this.dHg.compareAndSet(false, true);
    }

    private static long add(AtomicLong atomicLong, long j) {
        long j2;
        long j3;
        do {
            j2 = atomicLong.get();
            j3 = bzw.MAX_VALUE;
            if (j2 == bzw.MAX_VALUE) {
                return bzw.MAX_VALUE;
            }
            long j4 = j2 + j;
            if (j4 >= 0) {
                j3 = j4;
            }
        } while (!atomicLong.compareAndSet(j2, j3));
        return j2;
    }
}
