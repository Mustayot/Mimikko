package io.reactivex.internal.operators.flowable;

import def.ckg;
import def.ckh;
import io.reactivex.Flowable;
import io.reactivex.FlowableSubscriber;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import java.util.ArrayDeque;

/* loaded from: classes2.dex */
public final class FlowableSkipLast<T> extends AbstractFlowableWithUpstream<T, T> {
    final int skip;

    public FlowableSkipLast(Flowable<T> flowable, int i) {
        super(flowable);
        this.skip = i;
    }

    @Override // io.reactivex.Flowable
    protected void subscribeActual(ckg<? super T> ckgVar) {
        this.source.subscribe((FlowableSubscriber) new SkipLastSubscriber(ckgVar, this.skip));
    }

    static final class SkipLastSubscriber<T> extends ArrayDeque<T> implements ckh, FlowableSubscriber<T> {
        private static final long serialVersionUID = -3807491841935125653L;
        final ckg<? super T> actual;
        ckh s;
        final int skip;

        SkipLastSubscriber(ckg<? super T> ckgVar, int i) {
            super(i);
            this.actual = ckgVar;
            this.skip = i;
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
            if (this.skip == size()) {
                this.actual.onNext(poll());
            } else {
                this.s.request(1L);
            }
            offer(t);
        }

        @Override // def.ckg
        public void onError(Throwable th) {
            this.actual.onError(th);
        }

        @Override // def.ckg
        public void onComplete() {
            this.actual.onComplete();
        }

        @Override // def.ckh
        public void request(long j) {
            this.s.request(j);
        }

        @Override // def.ckh
        public void cancel() {
            this.s.cancel();
        }
    }
}
