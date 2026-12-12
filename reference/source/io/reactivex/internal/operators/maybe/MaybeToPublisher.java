package io.reactivex.internal.operators.maybe;

import def.ckf;
import io.reactivex.MaybeSource;
import io.reactivex.functions.Function;

/* loaded from: classes2.dex */
public enum MaybeToPublisher implements Function<MaybeSource<Object>, ckf<Object>> {
    INSTANCE;

    public static <T> Function<MaybeSource<T>, ckf<T>> instance() {
        return INSTANCE;
    }

    @Override // io.reactivex.functions.Function
    public ckf<Object> apply(MaybeSource<Object> maybeSource) throws Exception {
        return new MaybeToFlowable(maybeSource);
    }
}
