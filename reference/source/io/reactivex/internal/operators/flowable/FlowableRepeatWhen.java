package io.reactivex.internal.operators.flowable;

import def.ckf;
import def.ckg;
import def.ckh;
import io.reactivex.Flowable;
import io.reactivex.FlowableSubscriber;
import io.reactivex.exceptions.Exceptions;
import io.reactivex.functions.Function;
import io.reactivex.internal.functions.ObjectHelper;
import io.reactivex.internal.subscriptions.EmptySubscription;
import io.reactivex.internal.subscriptions.SubscriptionArbiter;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import io.reactivex.processors.FlowableProcessor;
import io.reactivex.processors.UnicastProcessor;
import io.reactivex.subscribers.SerializedSubscriber;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.atomic.AtomicReference;

/* loaded from: classes2.dex */
public final class FlowableRepeatWhen<T> extends AbstractFlowableWithUpstream<T, T> {
    final Function<? super Flowable<Object>, ? extends ckf<?>> handler;

    public FlowableRepeatWhen(Flowable<T> flowable, Function<? super Flowable<Object>, ? extends ckf<?>> function) {
        super(flowable);
        this.handler = function;
    }

    @Override // io.reactivex.Flowable
    public void subscribeActual(ckg<? super T> ckgVar) {
        SerializedSubscriber serializedSubscriber = new SerializedSubscriber(ckgVar);
        FlowableProcessor<T> serialized = UnicastProcessor.create(8).toSerialized();
        try {
            ckf ckfVar = (ckf) ObjectHelper.requireNonNull(this.handler.apply(serialized), "handler returned a null Publisher");
            WhenReceiver whenReceiver = new WhenReceiver(this.source);
            RepeatWhenSubscriber repeatWhenSubscriber = new RepeatWhenSubscriber(serializedSubscriber, serialized, whenReceiver);
            whenReceiver.subscriber = repeatWhenSubscriber;
            ckgVar.onSubscribe(repeatWhenSubscriber);
            ckfVar.subscribe(whenReceiver);
            whenReceiver.onNext(0);
        } catch (Throwable th) {
            Exceptions.throwIfFatal(th);
            EmptySubscription.error(th, ckgVar);
        }
    }

    static final class WhenReceiver<T, U> extends AtomicInteger implements ckh, FlowableSubscriber<Object> {
        private static final long serialVersionUID = 2827772011130406689L;
        final ckf<T> source;
        WhenSourceSubscriber<T, U> subscriber;
        final AtomicReference<ckh> subscription = new AtomicReference<>();
        final AtomicLong requested = new AtomicLong();

        WhenReceiver(ckf<T> ckfVar) {
            this.source = ckfVar;
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public void onSubscribe(ckh ckhVar) {
            SubscriptionHelper.deferredSetOnce(this.subscription, this.requested, ckhVar);
        }

        @Override // def.ckg
        public void onNext(Object obj) {
            if (getAndIncrement() == 0) {
                while (!SubscriptionHelper.isCancelled(this.subscription.get())) {
                    this.source.subscribe(this.subscriber);
                    if (decrementAndGet() == 0) {
                        return;
                    }
                }
            }
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            this.subscriber.cancel();
            this.subscriber.actual.onError(th);
        }

        @Override // def.ckg
        public void onComplete() {
            this.subscriber.cancel();
            this.subscriber.actual.onComplete();
        }

        @Override // def.ckh
        public void request(long j) {
            SubscriptionHelper.deferredRequest(this.subscription, this.requested, j);
        }

        @Override // def.ckh
        public void cancel() {
            SubscriptionHelper.cancel(this.subscription);
        }
    }

    static abstract class WhenSourceSubscriber<T, U> extends SubscriptionArbiter implements FlowableSubscriber<T> {
        private static final long serialVersionUID = -5604623027276966720L;
        protected final ckg<? super T> actual;
        protected final FlowableProcessor<U> processor;
        private long produced;
        protected final ckh receiver;

        WhenSourceSubscriber(ckg<? super T> ckgVar, FlowableProcessor<U> flowableProcessor, ckh ckhVar) {
            this.actual = ckgVar;
            this.processor = flowableProcessor;
            this.receiver = ckhVar;
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public final void onSubscribe(ckh ckhVar) {
            setSubscription(ckhVar);
        }

        @Override // def.ckg
        public final void onNext(T t) {
            this.produced++;
            this.actual.onNext(t);
        }

        protected final void again(U u) {
            long j = this.produced;
            if (j != 0) {
                this.produced = 0L;
                produced(j);
            }
            this.receiver.request(1L);
            this.processor.onNext(u);
        }

        @Override // io.reactivex.internal.subscriptions.SubscriptionArbiter, def.ckh
        public final void cancel() {
            super.cancel();
            this.receiver.cancel();
        }
    }

    static final class RepeatWhenSubscriber<T> extends WhenSourceSubscriber<T, Object> {
        private static final long serialVersionUID = -2680129890138081029L;

        RepeatWhenSubscriber(ckg<? super T> ckgVar, FlowableProcessor<Object> flowableProcessor, ckh ckhVar) {
            super(ckgVar, flowableProcessor, ckhVar);
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            this.receiver.cancel();
            this.actual.onError(th);
        }

        @Override // def.ckg
        public void onComplete() {
            again(0);
        }
    }
}
