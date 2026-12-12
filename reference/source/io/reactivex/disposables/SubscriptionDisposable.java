package io.reactivex.disposables;

import def.ckh;
import io.reactivex.annotations.NonNull;

/* loaded from: classes2.dex */
final class SubscriptionDisposable extends ReferenceDisposable<ckh> {
    private static final long serialVersionUID = -707001650852963139L;

    SubscriptionDisposable(ckh ckhVar) {
        super(ckhVar);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // io.reactivex.disposables.ReferenceDisposable
    public void onDisposed(@NonNull ckh ckhVar) {
        ckhVar.cancel();
    }
}
