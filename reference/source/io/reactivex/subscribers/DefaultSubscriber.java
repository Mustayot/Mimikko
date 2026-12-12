package io.reactivex.subscribers;

import def.bzw;
import def.ckh;
import io.reactivex.FlowableSubscriber;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import io.reactivex.internal.util.EndConsumerHelper;

/* loaded from: classes2.dex */
public abstract class DefaultSubscriber<T> implements FlowableSubscriber<T> {
    private ckh s;

    @Override // io.reactivex.FlowableSubscriber, def.ckg
    public final void onSubscribe(ckh ckhVar) {
        if (EndConsumerHelper.validate(this.s, ckhVar, getClass())) {
            this.s = ckhVar;
            onStart();
        }
    }

    protected final void request(long j) {
        ckh ckhVar = this.s;
        if (ckhVar != null) {
            ckhVar.request(j);
        }
    }

    protected final void cancel() {
        ckh ckhVar = this.s;
        this.s = SubscriptionHelper.CANCELLED;
        ckhVar.cancel();
    }

    protected void onStart() {
        request(bzw.MAX_VALUE);
    }
}
