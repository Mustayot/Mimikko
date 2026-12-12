package io.reactivex.internal.operators.flowable;

import def.ckf;
import def.ckg;
import def.ckh;
import io.reactivex.Flowable;
import io.reactivex.FlowableSubscriber;
import io.reactivex.exceptions.Exceptions;
import io.reactivex.internal.subscriptions.EmptySubscription;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import io.reactivex.plugins.RxJavaPlugins;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.atomic.AtomicReference;

/* loaded from: classes2.dex */
public final class FlowableAmb<T> extends Flowable<T> {
    final ckf<? extends T>[] sources;
    final Iterable<? extends ckf<? extends T>> sourcesIterable;

    public FlowableAmb(ckf<? extends T>[] ckfVarArr, Iterable<? extends ckf<? extends T>> iterable) {
        this.sources = ckfVarArr;
        this.sourcesIterable = iterable;
    }

    @Override // io.reactivex.Flowable
    public void subscribeActual(ckg<? super T> ckgVar) {
        int length;
        ckf<? extends T>[] ckfVarArr = this.sources;
        if (ckfVarArr == null) {
            ckfVarArr = new ckf[8];
            try {
                length = 0;
                for (ckf<? extends T> ckfVar : this.sourcesIterable) {
                    if (ckfVar == null) {
                        EmptySubscription.error(new NullPointerException("One of the sources is null"), ckgVar);
                        return;
                    }
                    if (length == ckfVarArr.length) {
                        ckf<? extends T>[] ckfVarArr2 = new ckf[(length >> 2) + length];
                        System.arraycopy(ckfVarArr, 0, ckfVarArr2, 0, length);
                        ckfVarArr = ckfVarArr2;
                    }
                    int i = length + 1;
                    ckfVarArr[length] = ckfVar;
                    length = i;
                }
            } catch (Throwable th) {
                Exceptions.throwIfFatal(th);
                EmptySubscription.error(th, ckgVar);
                return;
            }
        } else {
            length = ckfVarArr.length;
        }
        if (length == 0) {
            EmptySubscription.complete(ckgVar);
        } else if (length == 1) {
            ckfVarArr[0].subscribe(ckgVar);
        } else {
            new AmbCoordinator(ckgVar, length).subscribe(ckfVarArr);
        }
    }

    static final class AmbCoordinator<T> implements ckh {
        final ckg<? super T> actual;
        final AmbInnerSubscriber<T>[] subscribers;
        final AtomicInteger winner = new AtomicInteger();

        AmbCoordinator(ckg<? super T> ckgVar, int i) {
            this.actual = ckgVar;
            this.subscribers = new AmbInnerSubscriber[i];
        }

        public void subscribe(ckf<? extends T>[] ckfVarArr) {
            AmbInnerSubscriber<T>[] ambInnerSubscriberArr = this.subscribers;
            int length = ambInnerSubscriberArr.length;
            int i = 0;
            while (i < length) {
                int i2 = i + 1;
                ambInnerSubscriberArr[i] = new AmbInnerSubscriber<>(this, i2, this.actual);
                i = i2;
            }
            this.winner.lazySet(0);
            this.actual.onSubscribe(this);
            for (int i3 = 0; i3 < length && this.winner.get() == 0; i3++) {
                ckfVarArr[i3].subscribe(ambInnerSubscriberArr[i3]);
            }
        }

        @Override // def.ckh
        public void request(long j) {
            if (SubscriptionHelper.validate(j)) {
                int i = this.winner.get();
                if (i > 0) {
                    this.subscribers[i - 1].request(j);
                    return;
                }
                if (i == 0) {
                    for (AmbInnerSubscriber<T> ambInnerSubscriber : this.subscribers) {
                        ambInnerSubscriber.request(j);
                    }
                }
            }
        }

        public boolean win(int i) {
            int i2 = 0;
            if (this.winner.get() != 0 || !this.winner.compareAndSet(0, i)) {
                return false;
            }
            AmbInnerSubscriber<T>[] ambInnerSubscriberArr = this.subscribers;
            int length = ambInnerSubscriberArr.length;
            while (i2 < length) {
                int i3 = i2 + 1;
                if (i3 != i) {
                    ambInnerSubscriberArr[i2].cancel();
                }
                i2 = i3;
            }
            return true;
        }

        @Override // def.ckh
        public void cancel() {
            if (this.winner.get() != -1) {
                this.winner.lazySet(-1);
                for (AmbInnerSubscriber<T> ambInnerSubscriber : this.subscribers) {
                    ambInnerSubscriber.cancel();
                }
            }
        }
    }

    static final class AmbInnerSubscriber<T> extends AtomicReference<ckh> implements ckh, FlowableSubscriber<T> {
        private static final long serialVersionUID = -1185974347409665484L;
        final ckg<? super T> actual;
        final int index;
        final AtomicLong missedRequested = new AtomicLong();
        final AmbCoordinator<T> parent;
        boolean won;

        AmbInnerSubscriber(AmbCoordinator<T> ambCoordinator, int i, ckg<? super T> ckgVar) {
            this.parent = ambCoordinator;
            this.index = i;
            this.actual = ckgVar;
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public void onSubscribe(ckh ckhVar) {
            SubscriptionHelper.deferredSetOnce(this, this.missedRequested, ckhVar);
        }

        @Override // def.ckh
        public void request(long j) {
            SubscriptionHelper.deferredRequest(this, this.missedRequested, j);
        }

        @Override // def.ckg
        public void onNext(T t) {
            if (this.won) {
                this.actual.onNext(t);
            } else if (this.parent.win(this.index)) {
                this.won = true;
                this.actual.onNext(t);
            } else {
                get().cancel();
            }
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            if (this.won) {
                this.actual.onError(th);
            } else if (this.parent.win(this.index)) {
                this.won = true;
                this.actual.onError(th);
            } else {
                get().cancel();
                RxJavaPlugins.onError(th);
            }
        }

        @Override // def.ckg
        public void onComplete() {
            if (this.won) {
                this.actual.onComplete();
            } else if (this.parent.win(this.index)) {
                this.won = true;
                this.actual.onComplete();
            } else {
                get().cancel();
            }
        }

        @Override // def.ckh
        public void cancel() {
            SubscriptionHelper.cancel(this);
        }
    }
}
