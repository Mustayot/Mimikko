package io.reactivex.internal.operators.parallel;

import def.ckf;
import def.ckg;
import io.reactivex.functions.Function;
import io.reactivex.internal.functions.ObjectHelper;
import io.reactivex.internal.operators.flowable.FlowableConcatMap;
import io.reactivex.internal.util.ErrorMode;
import io.reactivex.parallel.ParallelFlowable;

/* loaded from: classes2.dex */
public final class ParallelConcatMap<T, R> extends ParallelFlowable<R> {
    final ErrorMode errorMode;
    final Function<? super T, ? extends ckf<? extends R>> mapper;
    final int prefetch;
    final ParallelFlowable<T> source;

    public ParallelConcatMap(ParallelFlowable<T> parallelFlowable, Function<? super T, ? extends ckf<? extends R>> function, int i, ErrorMode errorMode) {
        this.source = parallelFlowable;
        this.mapper = (Function) ObjectHelper.requireNonNull(function, "mapper");
        this.prefetch = i;
        this.errorMode = (ErrorMode) ObjectHelper.requireNonNull(errorMode, "errorMode");
    }

    @Override // io.reactivex.parallel.ParallelFlowable
    public int parallelism() {
        return this.source.parallelism();
    }

    @Override // io.reactivex.parallel.ParallelFlowable
    public void subscribe(ckg<? super R>[] ckgVarArr) {
        if (validate(ckgVarArr)) {
            int length = ckgVarArr.length;
            ckg<? super T>[] ckgVarArr2 = new ckg[length];
            for (int i = 0; i < length; i++) {
                ckgVarArr2[i] = FlowableConcatMap.subscribe(ckgVarArr[i], this.mapper, this.prefetch, this.errorMode);
            }
            this.source.subscribe(ckgVarArr2);
        }
    }
}
