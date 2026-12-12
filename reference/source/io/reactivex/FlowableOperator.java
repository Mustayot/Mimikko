package io.reactivex;

import def.ckg;
import io.reactivex.annotations.NonNull;

/* loaded from: classes2.dex */
public interface FlowableOperator<Downstream, Upstream> {
    @NonNull
    ckg<? super Upstream> apply(@NonNull ckg<? super Downstream> ckgVar) throws Exception;
}
