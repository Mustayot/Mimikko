package io.reactivex.internal.operators.flowable;

import def.ckf;
import def.ckg;
import io.reactivex.Flowable;
import io.reactivex.functions.Function;
import io.reactivex.internal.util.ErrorMode;

/* loaded from: classes2.dex */
public final class FlowableConcatMapPublisher<T, R> extends Flowable<R> {
    final ErrorMode errorMode;
    final Function<? super T, ? extends ckf<? extends R>> mapper;
    final int prefetch;
    final ckf<T> source;

    public FlowableConcatMapPublisher(ckf<T> ckfVar, Function<? super T, ? extends ckf<? extends R>> function, int i, ErrorMode errorMode) {
        this.source = ckfVar;
        this.mapper = function;
        this.prefetch = i;
        this.errorMode = errorMode;
    }

    @Override // io.reactivex.Flowable
    protected void subscribeActual(ckg<? super R> ckgVar) {
        if (FlowableScalarXMap.tryScalarXMapSubscribe(this.source, ckgVar, this.mapper)) {
            return;
        }
        this.source.subscribe(FlowableConcatMap.subscribe(ckgVar, this.mapper, this.prefetch, this.errorMode));
    }
}
