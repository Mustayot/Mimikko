package io.reactivex.internal.operators.flowable;

import def.ckf;
import def.ckg;
import io.reactivex.Flowable;
import io.reactivex.functions.Function;
import io.reactivex.internal.operators.flowable.FlowableMap;

/* loaded from: classes2.dex */
public final class FlowableMapPublisher<T, U> extends Flowable<U> {
    final Function<? super T, ? extends U> mapper;
    final ckf<T> source;

    public FlowableMapPublisher(ckf<T> ckfVar, Function<? super T, ? extends U> function) {
        this.source = ckfVar;
        this.mapper = function;
    }

    @Override // io.reactivex.Flowable
    protected void subscribeActual(ckg<? super U> ckgVar) {
        this.source.subscribe(new FlowableMap.MapSubscriber(ckgVar, this.mapper));
    }
}
