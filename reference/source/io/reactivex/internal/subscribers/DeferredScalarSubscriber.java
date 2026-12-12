package io.reactivex.internal.subscribers;

import def.bzw;
import def.ckg;
import def.ckh;
import io.reactivex.FlowableSubscriber;
import io.reactivex.internal.subscriptions.DeferredScalarSubscription;
import io.reactivex.internal.subscriptions.SubscriptionHelper;

/* loaded from: classes2.dex */
public abstract class DeferredScalarSubscriber<T, R> extends DeferredScalarSubscription<R> implements FlowableSubscriber<T> {
    private static final long serialVersionUID = 2984505488220891551L;
    protected boolean hasValue;
    protected ckh s;

    public DeferredScalarSubscriber(ckg<? super R> ckgVar) {
        super(ckgVar);
    }

    public void onSubscribe(ckh ckhVar) {
        if (SubscriptionHelper.validate(this.s, ckhVar)) {
            this.s = ckhVar;
            this.actual.onSubscribe(this);
            ckhVar.request(bzw.MAX_VALUE);
        }
    }

    public void onError(Throwable th) {
        this.value = null;
        this.actual.onError(th);
    }

    public void onComplete() {
        if (this.hasValue) {
            complete(this.value);
        } else {
            this.actual.onComplete();
        }
    }

    @Override // io.reactivex.internal.subscriptions.DeferredScalarSubscription, def.ckh
    public void cancel() {
        super.cancel();
        this.s.cancel();
    }
}
