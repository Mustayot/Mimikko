package io.reactivex.internal.observers;

import def.ckg;
import def.ckh;
import io.reactivex.CompletableObserver;
import io.reactivex.disposables.Disposable;
import io.reactivex.internal.disposables.DisposableHelper;

/* loaded from: classes2.dex */
public final class SubscriberCompletableObserver<T> implements ckh, CompletableObserver {
    Disposable d;
    final ckg<? super T> subscriber;

    @Override // def.ckh
    public void request(long j) {
    }

    public SubscriberCompletableObserver(ckg<? super T> ckgVar) {
        this.subscriber = ckgVar;
    }

    @Override // io.reactivex.CompletableObserver, io.reactivex.MaybeObserver
    public void onComplete() {
        this.subscriber.onComplete();
    }

    @Override // io.reactivex.CompletableObserver, io.reactivex.MaybeObserver, io.reactivex.SingleObserver
    public void onError(Throwable th) {
        this.subscriber.onError(th);
    }

    @Override // io.reactivex.CompletableObserver, io.reactivex.MaybeObserver, io.reactivex.SingleObserver
    public void onSubscribe(Disposable disposable) {
        if (DisposableHelper.validate(this.d, disposable)) {
            this.d = disposable;
            this.subscriber.onSubscribe(this);
        }
    }

    @Override // def.ckh
    public void cancel() {
        this.d.dispose();
    }
}
