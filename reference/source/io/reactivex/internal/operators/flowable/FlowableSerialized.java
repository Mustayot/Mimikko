package io.reactivex.internal.operators.flowable;

import def.ckg;
import io.reactivex.Flowable;
import io.reactivex.FlowableSubscriber;
import io.reactivex.subscribers.SerializedSubscriber;

/* loaded from: classes2.dex */
public final class FlowableSerialized<T> extends AbstractFlowableWithUpstream<T, T> {
    public FlowableSerialized(Flowable<T> flowable) {
        super(flowable);
    }

    @Override // io.reactivex.Flowable
    protected void subscribeActual(ckg<? super T> ckgVar) {
        this.source.subscribe((FlowableSubscriber) new SerializedSubscriber(ckgVar));
    }
}
