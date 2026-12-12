package io.reactivex.subscribers;

import def.bzw;
import def.ckh;
import io.reactivex.FlowableSubscriber;
import io.reactivex.disposables.Disposable;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import io.reactivex.internal.util.EndConsumerHelper;
import java.util.concurrent.atomic.AtomicReference;

/* loaded from: classes2.dex */
public abstract class DisposableSubscriber<T> implements FlowableSubscriber<T>, Disposable {
    final AtomicReference<ckh> s = new AtomicReference<>();

    @Override // io.reactivex.FlowableSubscriber, def.ckg
    public final void onSubscribe(ckh ckhVar) {
        if (EndConsumerHelper.setOnce(this.s, ckhVar, getClass())) {
            onStart();
        }
    }

    protected void onStart() {
        this.s.get().request(bzw.MAX_VALUE);
    }

    protected final void request(long j) {
        this.s.get().request(j);
    }

    protected final void cancel() {
        dispose();
    }

    @Override // io.reactivex.disposables.Disposable
    public final boolean isDisposed() {
        return this.s.get() == SubscriptionHelper.CANCELLED;
    }

    @Override // io.reactivex.disposables.Disposable
    public final void dispose() {
        SubscriptionHelper.cancel(this.s);
    }
}
