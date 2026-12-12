package io.reactivex;

import def.ckf;
import io.reactivex.annotations.NonNull;

/* loaded from: classes.dex */
public interface FlowableTransformer<Upstream, Downstream> {
    @NonNull
    ckf<Downstream> apply(@NonNull Flowable<Upstream> flowable);
}
