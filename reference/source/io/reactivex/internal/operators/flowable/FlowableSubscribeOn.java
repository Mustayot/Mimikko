package io.reactivex.internal.operators.flowable;

import def.ckf;
import def.ckg;
import def.ckh;
import io.reactivex.Flowable;
import io.reactivex.FlowableSubscriber;
import io.reactivex.Scheduler;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import io.reactivex.internal.util.BackpressureHelper;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.atomic.AtomicReference;

/* loaded from: classes2.dex */
public final class FlowableSubscribeOn<T> extends AbstractFlowableWithUpstream<T, T> {
    final boolean nonScheduledRequests;
    final Scheduler scheduler;

    public FlowableSubscribeOn(Flowable<T> flowable, Scheduler scheduler, boolean z) {
        super(flowable);
        this.scheduler = scheduler;
        this.nonScheduledRequests = z;
    }

    @Override // io.reactivex.Flowable
    public void subscribeActual(ckg<? super T> ckgVar) {
        Scheduler.Worker createWorker = this.scheduler.createWorker();
        SubscribeOnSubscriber subscribeOnSubscriber = new SubscribeOnSubscriber(ckgVar, createWorker, this.source, this.nonScheduledRequests);
        ckgVar.onSubscribe(subscribeOnSubscriber);
        createWorker.schedule(subscribeOnSubscriber);
    }

    static final class SubscribeOnSubscriber<T> extends AtomicReference<Thread> implements ckh, FlowableSubscriber<T>, Runnable {
        private static final long serialVersionUID = 8094547886072529208L;
        final ckg<? super T> actual;
        final boolean nonScheduledRequests;
        ckf<T> source;
        final Scheduler.Worker worker;
        final AtomicReference<ckh> s = new AtomicReference<>();
        final AtomicLong requested = new AtomicLong();

        SubscribeOnSubscriber(ckg<? super T> ckgVar, Scheduler.Worker worker, ckf<T> ckfVar, boolean z) {
            this.actual = ckgVar;
            this.worker = worker;
            this.source = ckfVar;
            this.nonScheduledRequests = !z;
        }

        @Override // java.lang.Runnable
        public void run() {
            lazySet(Thread.currentThread());
            ckf<T> ckfVar = this.source;
            this.source = null;
            ckfVar.subscribe(this);
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public void onSubscribe(ckh ckhVar) {
            if (SubscriptionHelper.setOnce(this.s, ckhVar)) {
                long andSet = this.requested.getAndSet(0L);
                if (andSet != 0) {
                    requestUpstream(andSet, ckhVar);
                }
            }
        }

        @Override // def.ckg
        public void onNext(T t) {
            this.actual.onNext(t);
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            this.actual.onError(th);
            this.worker.dispose();
        }

        @Override // def.ckg
        public void onComplete() {
            this.actual.onComplete();
            this.worker.dispose();
        }

        @Override // def.ckh
        public void request(long j) {
            if (SubscriptionHelper.validate(j)) {
                ckh ckhVar = this.s.get();
                if (ckhVar != null) {
                    requestUpstream(j, ckhVar);
                    return;
                }
                BackpressureHelper.add(this.requested, j);
                ckh ckhVar2 = this.s.get();
                if (ckhVar2 != null) {
                    long andSet = this.requested.getAndSet(0L);
                    if (andSet != 0) {
                        requestUpstream(andSet, ckhVar2);
                    }
                }
            }
        }

        void requestUpstream(long j, ckh ckhVar) {
            if (this.nonScheduledRequests || Thread.currentThread() == get()) {
                ckhVar.request(j);
            } else {
                this.worker.schedule(new Request(ckhVar, j));
            }
        }

        @Override // def.ckh
        public void cancel() {
            SubscriptionHelper.cancel(this.s);
            this.worker.dispose();
        }

        static final class Request implements Runnable {
            private final long n;
            private final ckh s;

            Request(ckh ckhVar, long j) {
                this.s = ckhVar;
                this.n = j;
            }

            @Override // java.lang.Runnable
            public void run() {
                this.s.request(this.n);
            }
        }
    }
}
