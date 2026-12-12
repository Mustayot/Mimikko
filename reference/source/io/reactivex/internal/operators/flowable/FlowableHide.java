package io.reactivex.internal.operators.flowable;

import def.ckg;
import def.ckh;
import io.reactivex.Flowable;
import io.reactivex.FlowableSubscriber;
import io.reactivex.internal.subscriptions.SubscriptionHelper;

/* loaded from: classes2.dex */
public final class FlowableHide<T> extends AbstractFlowableWithUpstream<T, T> {
    public FlowableHide(Flowable<T> flowable) {
        super(flowable);
    }

    @Override // io.reactivex.Flowable
    protected void subscribeActual(ckg<? super T> ckgVar) {
        this.source.subscribe((FlowableSubscriber) new HideSubscriber(ckgVar));
    }

    static final class HideSubscriber<T> implements ckh, FlowableSubscriber<T> {
        final ckg<? super T> actual;
        ckh s;

        HideSubscriber(ckg<? super T> ckgVar) {
            this.actual = ckgVar;
        }

        @Override // def.ckh
        public void request(long j) {
            this.s.request(j);
        }

        @Override // def.ckh
        public void cancel() {
            this.s.cancel();
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public void onSubscribe(ckh ckhVar) {
            if (SubscriptionHelper.validate(this.s, ckhVar)) {
                this.s = ckhVar;
                this.actual.onSubscribe(this);
            }
        }

        @Override // def.ckg
        public void onNext(T t) {
            this.actual.onNext(t);
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            this.actual.onError(th);
        }

        @Override // def.ckg
        public void onComplete() {
            this.actual.onComplete();
        }
    }
}
