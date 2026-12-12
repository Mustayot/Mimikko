package io.reactivex.internal.operators.flowable;

import def.ckf;
import def.ckg;
import def.ckh;
import io.reactivex.Flowable;
import io.reactivex.FlowableSubscriber;
import io.reactivex.disposables.Disposable;
import io.reactivex.exceptions.Exceptions;
import io.reactivex.functions.Function;
import io.reactivex.internal.disposables.DisposableHelper;
import io.reactivex.internal.functions.ObjectHelper;
import io.reactivex.internal.subscribers.FullArbiterSubscriber;
import io.reactivex.internal.subscriptions.FullArbiter;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import io.reactivex.plugins.RxJavaPlugins;
import io.reactivex.subscribers.DisposableSubscriber;
import io.reactivex.subscribers.SerializedSubscriber;
import java.util.concurrent.TimeoutException;
import java.util.concurrent.atomic.AtomicReference;

/* loaded from: classes2.dex */
public final class FlowableTimeout<T, U, V> extends AbstractFlowableWithUpstream<T, T> {
    final ckf<U> firstTimeoutIndicator;
    final Function<? super T, ? extends ckf<V>> itemTimeoutIndicator;
    final ckf<? extends T> other;

    interface OnTimeout {
        void onError(Throwable th);

        void timeout(long j);
    }

    public FlowableTimeout(Flowable<T> flowable, ckf<U> ckfVar, Function<? super T, ? extends ckf<V>> function, ckf<? extends T> ckfVar2) {
        super(flowable);
        this.firstTimeoutIndicator = ckfVar;
        this.itemTimeoutIndicator = function;
        this.other = ckfVar2;
    }

    @Override // io.reactivex.Flowable
    protected void subscribeActual(ckg<? super T> ckgVar) {
        if (this.other == null) {
            this.source.subscribe((FlowableSubscriber) new TimeoutSubscriber(new SerializedSubscriber(ckgVar), this.firstTimeoutIndicator, this.itemTimeoutIndicator));
        } else {
            this.source.subscribe((FlowableSubscriber) new TimeoutOtherSubscriber(ckgVar, this.firstTimeoutIndicator, this.itemTimeoutIndicator, this.other));
        }
    }

    static final class TimeoutSubscriber<T, U, V> implements ckh, FlowableSubscriber<T>, OnTimeout {
        final ckg<? super T> actual;
        volatile boolean cancelled;
        final ckf<U> firstTimeoutIndicator;
        volatile long index;
        final Function<? super T, ? extends ckf<V>> itemTimeoutIndicator;
        ckh s;
        final AtomicReference<Disposable> timeout = new AtomicReference<>();

        TimeoutSubscriber(ckg<? super T> ckgVar, ckf<U> ckfVar, Function<? super T, ? extends ckf<V>> function) {
            this.actual = ckgVar;
            this.firstTimeoutIndicator = ckfVar;
            this.itemTimeoutIndicator = function;
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public void onSubscribe(ckh ckhVar) {
            if (SubscriptionHelper.validate(this.s, ckhVar)) {
                this.s = ckhVar;
                if (this.cancelled) {
                    return;
                }
                ckg<? super T> ckgVar = this.actual;
                ckf<U> ckfVar = this.firstTimeoutIndicator;
                if (ckfVar != null) {
                    TimeoutInnerSubscriber timeoutInnerSubscriber = new TimeoutInnerSubscriber(this, 0L);
                    if (this.timeout.compareAndSet(null, timeoutInnerSubscriber)) {
                        ckgVar.onSubscribe(this);
                        ckfVar.subscribe(timeoutInnerSubscriber);
                        return;
                    }
                    return;
                }
                ckgVar.onSubscribe(this);
            }
        }

        @Override // def.ckg
        public void onNext(T t) {
            long j = this.index + 1;
            this.index = j;
            this.actual.onNext(t);
            Disposable disposable = this.timeout.get();
            if (disposable != null) {
                disposable.dispose();
            }
            try {
                ckf ckfVar = (ckf) ObjectHelper.requireNonNull(this.itemTimeoutIndicator.apply(t), "The publisher returned is null");
                TimeoutInnerSubscriber timeoutInnerSubscriber = new TimeoutInnerSubscriber(this, j);
                if (this.timeout.compareAndSet(disposable, timeoutInnerSubscriber)) {
                    ckfVar.subscribe(timeoutInnerSubscriber);
                }
            } catch (Throwable th) {
                Exceptions.throwIfFatal(th);
                cancel();
                this.actual.onError(th);
            }
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            cancel();
            this.actual.onError(th);
        }

        @Override // def.ckg
        public void onComplete() {
            cancel();
            this.actual.onComplete();
        }

        @Override // def.ckh
        public void request(long j) {
            this.s.request(j);
        }

        @Override // def.ckh
        public void cancel() {
            this.cancelled = true;
            this.s.cancel();
            DisposableHelper.dispose(this.timeout);
        }

        @Override // io.reactivex.internal.operators.flowable.FlowableTimeout.OnTimeout
        public void timeout(long j) {
            if (j == this.index) {
                cancel();
                this.actual.onError(new TimeoutException());
            }
        }
    }

    static final class TimeoutInnerSubscriber<T, U, V> extends DisposableSubscriber<Object> {
        boolean done;
        final long index;
        final OnTimeout parent;

        TimeoutInnerSubscriber(OnTimeout onTimeout, long j) {
            this.parent = onTimeout;
            this.index = j;
        }

        @Override // def.ckg
        public void onNext(Object obj) {
            if (this.done) {
                return;
            }
            this.done = true;
            cancel();
            this.parent.timeout(this.index);
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            if (this.done) {
                RxJavaPlugins.onError(th);
            } else {
                this.done = true;
                this.parent.onError(th);
            }
        }

        @Override // def.ckg
        public void onComplete() {
            if (this.done) {
                return;
            }
            this.done = true;
            this.parent.timeout(this.index);
        }
    }

    static final class TimeoutOtherSubscriber<T, U, V> implements FlowableSubscriber<T>, Disposable, OnTimeout {
        final ckg<? super T> actual;
        final FullArbiter<T> arbiter;
        volatile boolean cancelled;
        boolean done;
        final ckf<U> firstTimeoutIndicator;
        volatile long index;
        final Function<? super T, ? extends ckf<V>> itemTimeoutIndicator;
        final ckf<? extends T> other;
        ckh s;
        final AtomicReference<Disposable> timeout = new AtomicReference<>();

        TimeoutOtherSubscriber(ckg<? super T> ckgVar, ckf<U> ckfVar, Function<? super T, ? extends ckf<V>> function, ckf<? extends T> ckfVar2) {
            this.actual = ckgVar;
            this.firstTimeoutIndicator = ckfVar;
            this.itemTimeoutIndicator = function;
            this.other = ckfVar2;
            this.arbiter = new FullArbiter<>(ckgVar, this, 8);
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public void onSubscribe(ckh ckhVar) {
            if (SubscriptionHelper.validate(this.s, ckhVar)) {
                this.s = ckhVar;
                if (this.arbiter.setSubscription(ckhVar)) {
                    ckg<? super T> ckgVar = this.actual;
                    ckf<U> ckfVar = this.firstTimeoutIndicator;
                    if (ckfVar != null) {
                        TimeoutInnerSubscriber timeoutInnerSubscriber = new TimeoutInnerSubscriber(this, 0L);
                        if (this.timeout.compareAndSet(null, timeoutInnerSubscriber)) {
                            ckgVar.onSubscribe(this.arbiter);
                            ckfVar.subscribe(timeoutInnerSubscriber);
                            return;
                        }
                        return;
                    }
                    ckgVar.onSubscribe(this.arbiter);
                }
            }
        }

        @Override // def.ckg
        public void onNext(T t) {
            if (this.done) {
                return;
            }
            long j = this.index + 1;
            this.index = j;
            if (this.arbiter.onNext(t, this.s)) {
                Disposable disposable = this.timeout.get();
                if (disposable != null) {
                    disposable.dispose();
                }
                try {
                    ckf ckfVar = (ckf) ObjectHelper.requireNonNull(this.itemTimeoutIndicator.apply(t), "The publisher returned is null");
                    TimeoutInnerSubscriber timeoutInnerSubscriber = new TimeoutInnerSubscriber(this, j);
                    if (this.timeout.compareAndSet(disposable, timeoutInnerSubscriber)) {
                        ckfVar.subscribe(timeoutInnerSubscriber);
                    }
                } catch (Throwable th) {
                    Exceptions.throwIfFatal(th);
                    this.actual.onError(th);
                }
            }
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            if (this.done) {
                RxJavaPlugins.onError(th);
                return;
            }
            this.done = true;
            dispose();
            this.arbiter.onError(th, this.s);
        }

        @Override // def.ckg
        public void onComplete() {
            if (this.done) {
                return;
            }
            this.done = true;
            dispose();
            this.arbiter.onComplete(this.s);
        }

        @Override // io.reactivex.disposables.Disposable
        public void dispose() {
            this.cancelled = true;
            this.s.cancel();
            DisposableHelper.dispose(this.timeout);
        }

        @Override // io.reactivex.disposables.Disposable
        public boolean isDisposed() {
            return this.cancelled;
        }

        @Override // io.reactivex.internal.operators.flowable.FlowableTimeout.OnTimeout
        public void timeout(long j) {
            if (j == this.index) {
                dispose();
                this.other.subscribe(new FullArbiterSubscriber(this.arbiter));
            }
        }
    }
}
