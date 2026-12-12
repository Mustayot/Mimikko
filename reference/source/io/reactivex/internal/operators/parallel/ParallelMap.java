package io.reactivex.internal.operators.parallel;

import def.ckg;
import def.ckh;
import io.reactivex.FlowableSubscriber;
import io.reactivex.exceptions.Exceptions;
import io.reactivex.functions.Function;
import io.reactivex.internal.functions.ObjectHelper;
import io.reactivex.internal.fuseable.ConditionalSubscriber;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import io.reactivex.parallel.ParallelFlowable;
import io.reactivex.plugins.RxJavaPlugins;

/* loaded from: classes2.dex */
public final class ParallelMap<T, R> extends ParallelFlowable<R> {
    final Function<? super T, ? extends R> mapper;
    final ParallelFlowable<T> source;

    public ParallelMap(ParallelFlowable<T> parallelFlowable, Function<? super T, ? extends R> function) {
        this.source = parallelFlowable;
        this.mapper = function;
    }

    @Override // io.reactivex.parallel.ParallelFlowable
    public void subscribe(ckg<? super R>[] ckgVarArr) {
        if (validate(ckgVarArr)) {
            int length = ckgVarArr.length;
            ckg<? super T>[] ckgVarArr2 = new ckg[length];
            for (int i = 0; i < length; i++) {
                ckg<? super R> ckgVar = ckgVarArr[i];
                if (ckgVar instanceof ConditionalSubscriber) {
                    ckgVarArr2[i] = new ParallelMapConditionalSubscriber((ConditionalSubscriber) ckgVar, this.mapper);
                } else {
                    ckgVarArr2[i] = new ParallelMapSubscriber(ckgVar, this.mapper);
                }
            }
            this.source.subscribe(ckgVarArr2);
        }
    }

    @Override // io.reactivex.parallel.ParallelFlowable
    public int parallelism() {
        return this.source.parallelism();
    }

    static final class ParallelMapSubscriber<T, R> implements ckh, FlowableSubscriber<T> {
        final ckg<? super R> actual;
        boolean done;
        final Function<? super T, ? extends R> mapper;
        ckh s;

        ParallelMapSubscriber(ckg<? super R> ckgVar, Function<? super T, ? extends R> function) {
            this.actual = ckgVar;
            this.mapper = function;
        }

        @Override // def.ckh
        public void request(long j) {
            this.s.request(j);
        }

        @Override // def.ckh
        public void cancel() {
            this.s.cancel();
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public void onSubscribe(ckh ckhVar) {
            if (SubscriptionHelper.validate(this.s, ckhVar)) {
                this.s = ckhVar;
                this.actual.onSubscribe(this);
            }
        }

        @Override // def.ckg
        public void onNext(T t) {
            if (this.done) {
                return;
            }
            try {
                this.actual.onNext(ObjectHelper.requireNonNull(this.mapper.apply(t), "The mapper returned a null value"));
            } catch (Throwable th) {
                Exceptions.throwIfFatal(th);
                cancel();
                onError(th);
            }
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            if (this.done) {
                RxJavaPlugins.onError(th);
            } else {
                this.done = true;
                this.actual.onError(th);
            }
        }

        @Override // def.ckg
        public void onComplete() {
            if (this.done) {
                return;
            }
            this.done = true;
            this.actual.onComplete();
        }
    }

    static final class ParallelMapConditionalSubscriber<T, R> implements ckh, ConditionalSubscriber<T> {
        final ConditionalSubscriber<? super R> actual;
        boolean done;
        final Function<? super T, ? extends R> mapper;
        ckh s;

        ParallelMapConditionalSubscriber(ConditionalSubscriber<? super R> conditionalSubscriber, Function<? super T, ? extends R> function) {
            this.actual = conditionalSubscriber;
            this.mapper = function;
        }

        @Override // def.ckh
        public void request(long j) {
            this.s.request(j);
        }

        @Override // def.ckh
        public void cancel() {
            this.s.cancel();
        }

        @Override // io.reactivex.FlowableSubscriber, def.ckg
        public void onSubscribe(ckh ckhVar) {
            if (SubscriptionHelper.validate(this.s, ckhVar)) {
                this.s = ckhVar;
                this.actual.onSubscribe(this);
            }
        }

        @Override // def.ckg
        public void onNext(T t) {
            if (this.done) {
                return;
            }
            try {
                this.actual.onNext(ObjectHelper.requireNonNull(this.mapper.apply(t), "The mapper returned a null value"));
            } catch (Throwable th) {
                Exceptions.throwIfFatal(th);
                cancel();
                onError(th);
            }
        }

        @Override // io.reactivex.internal.fuseable.ConditionalSubscriber
        public boolean tryOnNext(T t) {
            if (this.done) {
                return false;
            }
            try {
                return this.actual.tryOnNext(ObjectHelper.requireNonNull(this.mapper.apply(t), "The mapper returned a null value"));
            } catch (Throwable th) {
                Exceptions.throwIfFatal(th);
                cancel();
                onError(th);
                return false;
            }
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            if (this.done) {
                RxJavaPlugins.onError(th);
            } else {
                this.done = true;
                this.actual.onError(th);
            }
        }

        @Override // def.ckg
        public void onComplete() {
            if (this.done) {
                return;
            }
            this.done = true;
            this.actual.onComplete();
        }
    }
}
