package io.reactivex.internal.operators.flowable;

import def.ckf;
import def.ckg;
import def.ckh;
import io.reactivex.Flowable;
import io.reactivex.FlowableSubscriber;
import io.reactivex.exceptions.Exceptions;
import io.reactivex.functions.BooleanSupplier;
import io.reactivex.internal.subscriptions.SubscriptionArbiter;
import java.util.concurrent.atomic.AtomicInteger;

/* loaded from: classes2.dex */
public final class FlowableRepeatUntil<T> extends AbstractFlowableWithUpstream<T, T> {
    final BooleanSupplier until;

    public FlowableRepeatUntil(Flowable<T> flowable, BooleanSupplier booleanSupplier) {
        super(flowable);
        this.until = booleanSupplier;
    }

    @Override // io.reactivex.Flowable
    public void subscribeActual(ckg<? super T> ckgVar) {
        SubscriptionArbiter subscriptionArbiter = new SubscriptionArbiter();
        ckgVar.onSubscribe(subscriptionArbiter);
        new RepeatSubscriber(ckgVar, this.until, subscriptionArbiter, this.source).subscribeNext();
    }

    static final class RepeatSubscriber<T> extends AtomicInteger implements FlowableSubscriber<T> {
        private static final long serialVersionUID = -7098360935104053232L;
        final ckg<? super T> actual;
        final SubscriptionArbiter sa;
        final ckf<? extends T> source;
        final BooleanSupplier stop;

        RepeatSubscriber(ckg<? super T> ckgVar, BooleanSupplier booleanSupplier, SubscriptionArbiter subscriptionArbiter, ckf<? extends T> ckfVar) {
            this.actual = ckgVar;
            this.sa = subscriptionArbiter;
            this.source = ckfVar;
            this.stop = booleanSupplier;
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
            try {
                if (this.stop.getAsBoolean()) {
                    this.actual.onComplete();
                } else {
                    subscribeNext();
                }
            } catch (Throwable th) {
                Exceptions.throwIfFatal(th);
                this.actual.onError(th);
            }
        }

        void subscribeNext() {
            if (getAndIncrement() == 0) {
                int i = 1;
                do {
                    this.source.subscribe(this);
                    i = addAndGet(-i);
                } while (i != 0);
            }
        }
    }
}
