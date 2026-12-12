package io.reactivex.internal.subscriptions;

import def.ckh;
import java.util.concurrent.atomic.AtomicBoolean;

/* loaded from: classes2.dex */
public final class BooleanSubscription extends AtomicBoolean implements ckh {
    private static final long serialVersionUID = -8127758972444290902L;

    @Override // def.ckh
    public void request(long j) {
        SubscriptionHelper.validate(j);
    }

    @Override // def.ckh
    public void cancel() {
        lazySet(true);
    }

    public boolean isCancelled() {
        return get();
    }

    @Override // java.util.concurrent.atomic.AtomicBoolean
    public String toString() {
        return "BooleanSubscription(cancelled=" + get() + ")";
    }
}
