package io.reactivex.internal.operators.flowable;

import def.bzw;
import def.ckg;
import def.ckh;
import io.reactivex.Flowable;
import io.reactivex.FlowableSubscriber;
import io.reactivex.internal.subscriptions.EmptySubscription;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import java.util.concurrent.atomic.AtomicBoolean;

/* loaded from: classes2.dex */
public final class FlowableTake<T> extends AbstractFlowableWithUpstream<T, T> {
    final long limit;

    public FlowableTake(Flowable<T> flowable, long j) {
        super(flowable);
        this.limit = j;
    }

    @Override // io.reactivex.Flowable
    protected void subscribeActual(ckg<? super T> ckgVar) {
        this.source.subscribe((FlowableSubscriber) new TakeSubscriber(ckgVar, this.limit));
    }

    static final class TakeSubscriber<T> extends AtomicBoolean implements ckh, FlowableSubscriber<T> {
        private static final long serialVersionUID = -5636543848937116287L;
        final ckg<? super T> actual;
        boolean done;
        final long limit;
        long remaining;
        ckh subscription;

        TakeSubscriber(ckg<? super T> ckgVar, long j) {
            this.actual = ckgVar;
            this.limit = j;
            this.remaining = j;
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public void onSubscribe(ckh ckhVar) {
            if (SubscriptionHelper.validate(this.subscription, ckhVar)) {
                this.subscription = ckhVar;
                if (this.limit == 0) {
                    ckhVar.cancel();
                    this.done = true;
                    EmptySubscription.complete(this.actual);
                    return;
                }
                this.actual.onSubscribe(this);
            }
        }

        @Override // def.ckg
        public void onNext(T t) {
            if (this.done) {
                return;
            }
            long j = this.remaining;
            this.remaining = j - 1;
            if (j > 0) {
                boolean z = this.remaining == 0;
                this.actual.onNext(t);
                if (z) {
                    this.subscription.cancel();
                    onComplete();
                }
            }
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            if (this.done) {
                return;
            }
            this.done = true;
            this.subscription.cancel();
            this.actual.onError(th);
        }

        @Override // def.ckg
        public void onComplete() {
            if (this.done) {
                return;
            }
            this.done = true;
            this.actual.onComplete();
        }

        @Override // def.ckh
        public void request(long j) {
            if (SubscriptionHelper.validate(j)) {
                if (!get() && compareAndSet(false, true) && j >= this.limit) {
                    this.subscription.request(bzw.MAX_VALUE);
                } else {
                    this.subscription.request(j);
                }
            }
        }

        @Override // def.ckh
        public void cancel() {
            this.subscription.cancel();
        }
    }
}
