package io.reactivex.internal.subscribers;

import def.ckg;
import def.ckh;
import io.reactivex.FlowableSubscriber;
import io.reactivex.disposables.Disposable;
import io.reactivex.internal.disposables.DisposableHelper;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import java.util.concurrent.atomic.AtomicReference;

/* loaded from: classes2.dex */
public final class SubscriberResourceWrapper<T> extends AtomicReference<Disposable> implements ckh, FlowableSubscriber<T>, Disposable {
    private static final long serialVersionUID = -8612022020200669122L;
    final ckg<? super T> actual;
    final AtomicReference<ckh> subscription = new AtomicReference<>();

    public SubscriberResourceWrapper(ckg<? super T> ckgVar) {
        this.actual = ckgVar;
    }

    @Override // io.reactivex.FlowableSubscriber, def.ckg
    public void onSubscribe(ckh ckhVar) {
        if (SubscriptionHelper.setOnce(this.subscription, ckhVar)) {
            this.actual.onSubscribe(this);
        }
    }

    @Override // def.ckg
    public void onNext(T t) {
        this.actual.onNext(t);
    }

    @Override // def.ckg
    public void onError(Throwable th) {
        DisposableHelper.dispose(this);
        this.actual.onError(th);
    }

    @Override // def.ckg
    public void onComplete() {
        DisposableHelper.dispose(this);
        this.actual.onComplete();
    }

    @Override // def.ckh
    public void request(long j) {
        if (SubscriptionHelper.validate(j)) {
            this.subscription.get().request(j);
        }
    }

    @Override // io.reactivex.disposables.Disposable
    public void dispose() {
        SubscriptionHelper.cancel(this.subscription);
        DisposableHelper.dispose(this);
    }

    @Override // io.reactivex.disposables.Disposable
    public boolean isDisposed() {
        return this.subscription.get() == SubscriptionHelper.CANCELLED;
    }

    @Override // def.ckh
    public void cancel() {
        dispose();
    }

    public void setResource(Disposable disposable) {
        DisposableHelper.set(this, disposable);
    }
}
