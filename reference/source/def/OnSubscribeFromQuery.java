/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brl
 * 原始类名 : OnSubscribeFromQuery
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/brl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.concurrent.atomic.AtomicLong;
import Preconditions.Observable;
import Preconditions.Producer;
import Preconditions.Subscriber;
import Preconditions.internal.operators.BackpressureUtils;

/* compiled from: OnSubscribeFromQuery.java */
/* loaded from: classes3.dex */
class OnSubscribeFromQuery<T> implements Observable.OnSubscribe<T> {
    private final io.requery.query.aj<T> dDf;

    brl(io.requery.query.aj<T> ajVar) {
        this.dDf = ajVar;
    }

    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void cD(Subscriber<? super T> subscriber) {
        subscriber.setProducer(new R(subscriber));
    }

    /* compiled from: OnSubscribeFromQuery.java */
    private class R implements Producer {
        private final Subscriber<? super T> dHt;
        private final AtomicLong requested = new AtomicLong();
        private final AtomicLong dHh = new AtomicLong();

        a(Subscriber<? super T> subscriber) {
            this.dHt = subscriber;
        }

        /* JADX WARN: Code restructure failed: missing block: B:13:0x003b, code lost:
        
            r11.dHt.onCompleted();
         */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public void request(long j) {
            Throwable th = null;
            if (j == bzw.MAX_VALUE && this.requested.compareAndSet(0L, bzw.MAX_VALUE)) {
                io.requery.util.d aHJ = brl.this.dDf.aHJ();
                while (true) {
                    try {
                        if (!this.dHt.isUnsubscribed()) {
                            if (!aHJ.hasNext()) {
                                break;
                            }
                            this.dHt.onNext(aHJ.next());
                            this.dHh.incrementAndGet();
                        } else {
                            break;
                        }
                    } catch (Throwable th2) {
                        if (aHJ != null) {
                            if (0 != 0) {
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
                    return;
                }
                return;
            }
            if (j <= 0 || BackpressureUtils.getAndAddRequest(this.requested, j) != 0) {
                return;
            }
            long j2 = j;
            while (j2 > 0) {
                io.requery.util.d cl = brl.this.dDf.cl(this.dHh.intValue(), (int) j);
                long j3 = 0;
                while (true) {
                    try {
                        try {
                            if (this.dHt.isUnsubscribed() || !cl.hasNext()) {
                                break;
                            }
                            long j4 = 1 + j3;
                            if (j3 >= j2) {
                                j3 = j4;
                                break;
                            } else {
                                this.dHt.onNext(cl.next());
                                j3 = j4;
                            }
                        } catch (Throwable th4) {
                            th = th4;
                            throw th;
                        }
                    } catch (Throwable th5) {
                        if (cl != null) {
                            if (th != null) {
                                try {
                                    cl.close();
                                } catch (Throwable th6) {
                                    th.addSuppressed(th6);
                                }
                            } else {
                                cl.close();
                            }
                        }
                        throw th5;
                    }
                }
                this.dHh.addAndGet(j3);
                if (!this.dHt.isUnsubscribed() && j3 < j2) {
                    this.dHt.onCompleted();
                    if (cl != null) {
                        cl.close();
                        return;
                    }
                    return;
                }
                j2 = this.requested.addAndGet(-j2);
                if (cl != null) {
                    cl.close();
                }
            }
        }
    }
}
