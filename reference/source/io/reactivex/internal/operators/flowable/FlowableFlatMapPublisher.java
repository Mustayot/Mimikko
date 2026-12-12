package io.reactivex.internal.operators.flowable;

import def.ckf;
import def.ckg;
import io.reactivex.Flowable;
import io.reactivex.functions.Function;

/* loaded from: classes2.dex */
public final class FlowableFlatMapPublisher<T, U> extends Flowable<U> {
    final int bufferSize;
    final boolean delayErrors;
    final Function<? super T, ? extends ckf<? extends U>> mapper;
    final int maxConcurrency;
    final ckf<T> source;

    public FlowableFlatMapPublisher(ckf<T> ckfVar, Function<? super T, ? extends ckf<? extends U>> function, boolean z, int i, int i2) {
        this.source = ckfVar;
        this.mapper = function;
        this.delayErrors = z;
        this.maxConcurrency = i;
        this.bufferSize = i2;
    }

    @Override // io.reactivex.Flowable
    protected void subscribeActual(ckg<? super U> ckgVar) {
        if (FlowableScalarXMap.tryScalarXMapSubscribe(this.source, ckgVar, this.mapper)) {
            return;
        }
        this.source.subscribe(FlowableFlatMap.subscribe(ckgVar, this.mapper, this.delayErrors, this.maxConcurrency, this.bufferSize));
    }
}
