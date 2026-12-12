package io.reactivex.internal.subscribers;

import def.ckh;
import io.reactivex.FlowableSubscriber;
import io.reactivex.internal.subscriptions.FullArbiter;
import io.reactivex.internal.subscriptions.SubscriptionHelper;

/* loaded from: classes2.dex */
public final class FullArbiterSubscriber<T> implements FlowableSubscriber<T> {
    final FullArbiter<T> arbiter;
    ckh s;

    public FullArbiterSubscriber(FullArbiter<T> fullArbiter) {
        this.arbiter = fullArbiter;
    }

    @Override // io.reactivex.FlowableSubscriber, def.ckg
    public void onSubscribe(ckh ckhVar) {
        if (SubscriptionHelper.validate(this.s, ckhVar)) {
            this.s = ckhVar;
            this.arbiter.setSubscription(ckhVar);
        }
    }

    @Override // def.ckg
    public void onNext(T t) {
        this.arbiter.onNext(t, this.s);
    }

    @Override // def.ckg
    public void onError(Throwable th) {
        this.arbiter.onError(th, this.s);
    }

    @Override // def.ckg
    public void onComplete() {
        this.arbiter.onComplete(this.s);
    }
}
