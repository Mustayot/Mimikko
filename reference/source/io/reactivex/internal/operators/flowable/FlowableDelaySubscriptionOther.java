package io.reactivex.internal.operators.flowable;

import def.bzw;
import def.ckf;
import def.ckg;
import def.ckh;
import io.reactivex.Flowable;
import io.reactivex.FlowableSubscriber;
import io.reactivex.internal.subscriptions.SubscriptionArbiter;
import io.reactivex.plugins.RxJavaPlugins;

/* loaded from: classes2.dex */
public final class FlowableDelaySubscriptionOther<T, U> extends Flowable<T> {
    final ckf<? extends T> main;
    final ckf<U> other;

    public FlowableDelaySubscriptionOther(ckf<? extends T> ckfVar, ckf<U> ckfVar2) {
        this.main = ckfVar;
        this.other = ckfVar2;
    }

    @Override // io.reactivex.Flowable
    public void subscribeActual(ckg<? super T> ckgVar) {
        SubscriptionArbiter subscriptionArbiter = new SubscriptionArbiter();
        ckgVar.onSubscribe(subscriptionArbiter);
        this.other.subscribe(new DelaySubscriber(subscriptionArbiter, ckgVar));
    }

    final class DelaySubscriber implements FlowableSubscriber<U> {
        final ckg<? super T> child;
        boolean done;
        final SubscriptionArbiter serial;

        DelaySubscriber(SubscriptionArbiter subscriptionArbiter, ckg<? super T> ckgVar) {
            this.serial = subscriptionArbiter;
            this.child = ckgVar;
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public void onSubscribe(ckh ckhVar) {
            this.serial.setSubscription(new DelaySubscription(ckhVar));
            ckhVar.request(bzw.MAX_VALUE);
        }

        @Override // def.ckg
        public void onNext(U u) {
            onComplete();
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            if (this.done) {
                RxJavaPlugins.onError(th);
            } else {
                this.done = true;
                this.child.onError(th);
            }
        }

        @Override // def.ckg
        public void onComplete() {
            if (this.done) {
                return;
            }
            this.done = true;
            FlowableDelaySubscriptionOther.this.main.subscribe(new OnCompleteSubscriber());
        }

        final class DelaySubscription implements ckh {
            private final ckh s;

            @Override // def.ckh
            public void request(long j) {
            }

            DelaySubscription(ckh ckhVar) {
                this.s = ckhVar;
            }

            @Override // def.ckh
            public void cancel() {
                this.s.cancel();
            }
        }

        final class OnCompleteSubscriber implements FlowableSubscriber<T> {
            OnCompleteSubscriber() {
            }

            @Override // io.reactivex.FlowableSubscriber, def.ckg
            public void onSubscribe(ckh ckhVar) {
                DelaySubscriber.this.serial.setSubscription(ckhVar);
            }

            @Override // def.ckg
            public void onNext(T t) {
                DelaySubscriber.this.child.onNext(t);
            }

            @Override // def.ckg
            public void onError(Throwable th) {
                DelaySubscriber.this.child.onError(th);
            }

            @Override // def.ckg
            public void onComplete() {
                DelaySubscriber.this.child.onComplete();
            }
        }
    }
}
