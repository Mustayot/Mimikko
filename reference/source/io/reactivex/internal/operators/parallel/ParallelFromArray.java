package io.reactivex.internal.operators.parallel;

import def.ckf;
import def.ckg;
import io.reactivex.parallel.ParallelFlowable;

/* loaded from: classes2.dex */
public final class ParallelFromArray<T> extends ParallelFlowable<T> {
    final ckf<T>[] sources;

    public ParallelFromArray(ckf<T>[] ckfVarArr) {
        this.sources = ckfVarArr;
    }

    @Override // io.reactivex.parallel.ParallelFlowable
    public int parallelism() {
        return this.sources.length;
    }

    @Override // io.reactivex.parallel.ParallelFlowable
    public void subscribe(ckg<? super T>[] ckgVarArr) {
        if (validate(ckgVarArr)) {
            int length = ckgVarArr.length;
            for (int i = 0; i < length; i++) {
                this.sources[i].subscribe(ckgVarArr[i]);
            }
        }
    }
}
