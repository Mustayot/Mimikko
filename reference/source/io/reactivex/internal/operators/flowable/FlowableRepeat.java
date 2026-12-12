package io.reactivex.internal.operators.flowable;

import def.bzw;
import def.ckf;
import def.ckg;
import def.ckh;
import io.reactivex.Flowable;
import io.reactivex.FlowableSubscriber;
import io.reactivex.internal.subscriptions.SubscriptionArbiter;
import java.util.concurrent.atomic.AtomicInteger;

/* loaded from: classes2.dex */
public final class FlowableRepeat<T> extends AbstractFlowableWithUpstream<T, T> {
    final long count;

    public FlowableRepeat(Flowable<T> flowable, long j) {
        super(flowable);
        this.count = j;
    }

    @Override // io.reactivex.Flowable
    public void subscribeActual(ckg<? super T> ckgVar) {
        SubscriptionArbiter subscriptionArbiter = new SubscriptionArbiter();
        ckgVar.onSubscribe(subscriptionArbiter);
        long j = this.count;
        long j2 = bzw.MAX_VALUE;
        if (j != bzw.MAX_VALUE) {
            j2 = this.count - 1;
        }
        new RepeatSubscriber(ckgVar, j2, subscriptionArbiter, this.source).subscribeNext();
    }

    static final class RepeatSubscriber<T> extends AtomicInteger implements FlowableSubscriber<T> {
        private static final long serialVersionUID = -7098360935104053232L;
        final ckg<? super T> actual;
        long remaining;
        final SubscriptionArbiter sa;
        final ckf<? extends T> source;

        RepeatSubscriber(ckg<? super T> ckgVar, long j, SubscriptionArbiter subscriptionArbiter, ckf<? extends T> ckfVar) {
            this.actual = ckgVar;
            this.sa = subscriptionArbiter;
            this.source = ckfVar;
            this.remaining = j;
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public void onSubscribe(ckh ckhVar) {
            this.sa.setSubscription(ckhVar);
        }

        @Override // def.ckg
        public void onNext(T t) {
            this.actual.onNext(t);
            this.sa.produced(1L);
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            this.actual.onError(th);
        }

        @Override // def.ckg
        public void onComplete() {
            long j = this.remaining;
            if (j != bzw.MAX_VALUE) {
                this.remaining = j - 1;
            }
            if (j != 0) {
                subscribeNext();
            } else {
                this.actual.onComplete();
            }
        }

        void subscribeNext() {
            if (getAndIncrement() == 0) {
                int i = 1;
                while (!this.sa.isCancelled()) {
                    this.source.subscribe(this);
                    i = addAndGet(-i);
                    if (i == 0) {
                        return;
                    }
                }
            }
        }
    }
}
