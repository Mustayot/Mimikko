package io.reactivex.internal.operators.flowable;

import def.ckf;
import def.ckg;
import io.reactivex.Flowable;
import io.reactivex.functions.Function;
import io.reactivex.internal.operators.flowable.FlowableConcatMapEager;
import io.reactivex.internal.util.ErrorMode;

/* loaded from: classes2.dex */
public final class FlowableConcatMapEagerPublisher<T, R> extends Flowable<R> {
    final ErrorMode errorMode;
    final Function<? super T, ? extends ckf<? extends R>> mapper;
    final int maxConcurrency;
    final int prefetch;
    final ckf<T> source;

    public FlowableConcatMapEagerPublisher(ckf<T> ckfVar, Function<? super T, ? extends ckf<? extends R>> function, int i, int i2, ErrorMode errorMode) {
        this.source = ckfVar;
        this.mapper = function;
        this.maxConcurrency = i;
        this.prefetch = i2;
        this.errorMode = errorMode;
    }

    @Override // io.reactivex.Flowable
    protected void subscribeActual(ckg<? super R> ckgVar) {
        this.source.subscribe(new FlowableConcatMapEager.ConcatMapEagerDelayErrorSubscriber(ckgVar, this.mapper, this.maxConcurrency, this.prefetch, this.errorMode));
    }
}
