package io.reactivex.internal.subscribers;

/* loaded from: classes2.dex */
public final class BlockingLastSubscriber<T> extends BlockingBaseSubscriber<T> {
    @Override // def.ckg
    public void onNext(T t) {
        this.value = t;
    }

    @Override // def.ckg
    public void onError(Throwable th) {
        this.value = null;
        this.error = th;
        countDown();
    }
}
