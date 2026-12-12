package io.reactivex.internal.operators.flowable;

import def.bzw;
import def.ckf;
import def.ckg;
import def.ckh;
import io.reactivex.Flowable;
import io.reactivex.FlowableSubscriber;
import io.reactivex.exceptions.Exceptions;
import io.reactivex.functions.BiFunction;
import io.reactivex.internal.functions.ObjectHelper;
import io.reactivex.internal.fuseable.ConditionalSubscriber;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import io.reactivex.subscribers.SerializedSubscriber;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.atomic.AtomicReference;

/* loaded from: classes2.dex */
public final class FlowableWithLatestFrom<T, U, R> extends AbstractFlowableWithUpstream<T, R> {
    final BiFunction<? super T, ? super U, ? extends R> combiner;
    final ckf<? extends U> other;

    public FlowableWithLatestFrom(Flowable<T> flowable, BiFunction<? super T, ? super U, ? extends R> biFunction, ckf<? extends U> ckfVar) {
        super(flowable);
        this.combiner = biFunction;
        this.other = ckfVar;
    }

    @Override // io.reactivex.Flowable
    protected void subscribeActual(ckg<? super R> ckgVar) {
        SerializedSubscriber serializedSubscriber = new SerializedSubscriber(ckgVar);
        WithLatestFromSubscriber withLatestFromSubscriber = new WithLatestFromSubscriber(serializedSubscriber, this.combiner);
        serializedSubscriber.onSubscribe(withLatestFromSubscriber);
        this.other.subscribe(new FlowableWithLatestSubscriber(withLatestFromSubscriber));
        this.source.subscribe((FlowableSubscriber) withLatestFromSubscriber);
    }

    static final class WithLatestFromSubscriber<T, U, R> extends AtomicReference<U> implements ckh, ConditionalSubscriber<T> {
        private static final long serialVersionUID = -312246233408980075L;
        final ckg<? super R> actual;
        final BiFunction<? super T, ? super U, ? extends R> combiner;
        final AtomicReference<ckh> s = new AtomicReference<>();
        final AtomicLong requested = new AtomicLong();
        final AtomicReference<ckh> other = new AtomicReference<>();

        WithLatestFromSubscriber(ckg<? super R> ckgVar, BiFunction<? super T, ? super U, ? extends R> biFunction) {
            this.actual = ckgVar;
            this.combiner = biFunction;
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public void onSubscribe(ckh ckhVar) {
            SubscriptionHelper.deferredSetOnce(this.s, this.requested, ckhVar);
        }

        @Override // def.ckg
        public void onNext(T t) {
            if (tryOnNext(t)) {
                return;
            }
            this.s.get().request(1L);
        }

        @Override // io.reactivex.internal.fuseable.ConditionalSubscriber
        public boolean tryOnNext(T t) {
            U u = get();
            if (u == null) {
                return false;
            }
            try {
                this.actual.onNext(ObjectHelper.requireNonNull(this.combiner.apply(t, u), "The combiner returned a null value"));
                return true;
            } catch (Throwable th) {
                Exceptions.throwIfFatal(th);
                cancel();
                this.actual.onError(th);
                return false;
            }
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            SubscriptionHelper.cancel(this.other);
            this.actual.onError(th);
        }

        @Override // def.ckg
        public void onComplete() {
            SubscriptionHelper.cancel(this.other);
            this.actual.onComplete();
        }

        @Override // def.ckh
        public void request(long j) {
            SubscriptionHelper.deferredRequest(this.s, this.requested, j);
        }

        @Override // def.ckh
        public void cancel() {
            SubscriptionHelper.cancel(this.s);
            SubscriptionHelper.cancel(this.other);
        }

        public boolean setOther(ckh ckhVar) {
            return SubscriptionHelper.setOnce(this.other, ckhVar);
        }

        public void otherError(Throwable th) {
            SubscriptionHelper.cancel(this.s);
            this.actual.onError(th);
        }
    }

    final class FlowableWithLatestSubscriber implements FlowableSubscriber<U> {
        private final WithLatestFromSubscriber<T, U, R> wlf;

        @Override // def.ckg
        public void onComplete() {
        }

        FlowableWithLatestSubscriber(WithLatestFromSubscriber<T, U, R> withLatestFromSubscriber) {
            this.wlf = withLatestFromSubscriber;
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public void onSubscribe(ckh ckhVar) {
            if (this.wlf.setOther(ckhVar)) {
                ckhVar.request(bzw.MAX_VALUE);
            }
        }

        @Override // def.ckg
        public void onNext(U u) {
            this.wlf.lazySet(u);
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            this.wlf.otherError(th);
        }
    }
}
