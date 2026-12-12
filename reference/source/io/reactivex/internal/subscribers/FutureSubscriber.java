package io.reactivex.internal.subscribers;

import def.bzw;
import def.ckh;
import io.reactivex.FlowableSubscriber;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import io.reactivex.internal.util.BlockingHelper;
import io.reactivex.plugins.RxJavaPlugins;
import java.util.NoSuchElementException;
import java.util.concurrent.CancellationException;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import java.util.concurrent.atomic.AtomicReference;

/* loaded from: classes2.dex */
public final class FutureSubscriber<T> extends CountDownLatch implements ckh, FlowableSubscriber<T>, Future<T> {
    Throwable error;
    final AtomicReference<ckh> s;
    T value;

    @Override // def.ckh
    public void cancel() {
    }

    @Override // def.ckh
    public void request(long j) {
    }

    public FutureSubscriber() {
        super(1);
        this.s = new AtomicReference<>();
    }

    @Override // java.util.concurrent.Future
    public boolean cancel(boolean z) {
        ckh ckhVar;
        do {
            ckhVar = this.s.get();
            if (ckhVar == this || ckhVar == SubscriptionHelper.CANCELLED) {
                return false;
            }
        } while (!this.s.compareAndSet(ckhVar, SubscriptionHelper.CANCELLED));
        if (ckhVar != null) {
            ckhVar.cancel();
        }
        countDown();
        return true;
    }

    @Override // java.util.concurrent.Future
    public boolean isCancelled() {
        return SubscriptionHelper.isCancelled(this.s.get());
    }

    @Override // java.util.concurrent.Future
    public boolean isDone() {
        return getCount() == 0;
    }

    @Override // java.util.concurrent.Future
    public T get() throws InterruptedException, ExecutionException {
        if (getCount() != 0) {
            BlockingHelper.verifyNonBlocking();
            await();
        }
        if (isCancelled()) {
            throw new CancellationException();
        }
        Throwable th = this.error;
        if (th != null) {
            throw new ExecutionException(th);
        }
        return this.value;
    }

    @Override // java.util.concurrent.Future
    public T get(long j, TimeUnit timeUnit) throws InterruptedException, ExecutionException, TimeoutException {
        if (getCount() != 0) {
            BlockingHelper.verifyNonBlocking();
            if (!await(j, timeUnit)) {
                throw new TimeoutException();
            }
        }
        if (isCancelled()) {
            throw new CancellationException();
        }
        Throwable th = this.error;
        if (th != null) {
            throw new ExecutionException(th);
        }
        return this.value;
    }

    @Override // io.reactivex.FlowableSubscriber, def.ckg
    public void onSubscribe(ckh ckhVar) {
        if (SubscriptionHelper.setOnce(this.s, ckhVar)) {
            ckhVar.request(bzw.MAX_VALUE);
        }
    }

    @Override // def.ckg
    public void onNext(T t) {
        if (this.value != null) {
            this.s.get().cancel();
            onError(new IndexOutOfBoundsException("More than one element received"));
        } else {
            this.value = t;
        }
    }

    @Override // def.ckg
    public void onError(Throwable th) {
        ckh ckhVar;
        do {
            ckhVar = this.s.get();
            if (ckhVar == this || ckhVar == SubscriptionHelper.CANCELLED) {
                RxJavaPlugins.onError(th);
                return;
            }
            this.error = th;
        } while (!this.s.compareAndSet(ckhVar, this));
        countDown();
    }

    @Override // def.ckg
    public void onComplete() {
        ckh ckhVar;
        if (this.value == null) {
            onError(new NoSuchElementException("The source is empty"));
            return;
        }
        do {
            ckhVar = this.s.get();
            if (ckhVar == this || ckhVar == SubscriptionHelper.CANCELLED) {
                return;
            }
        } while (!this.s.compareAndSet(ckhVar, this));
        countDown();
    }
}
