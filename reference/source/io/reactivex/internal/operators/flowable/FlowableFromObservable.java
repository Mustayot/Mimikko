package io.reactivex.internal.operators.flowable;

import def.ckg;
import def.ckh;
import io.reactivex.Flowable;
import io.reactivex.Observable;
import io.reactivex.Observer;
import io.reactivex.disposables.Disposable;

/* loaded from: classes2.dex */
public final class FlowableFromObservable<T> extends Flowable<T> {
    private final Observable<T> upstream;

    public FlowableFromObservable(Observable<T> observable) {
        this.upstream = observable;
    }

    @Override // io.reactivex.Flowable
    protected void subscribeActual(ckg<? super T> ckgVar) {
        this.upstream.subscribe(new SubscriberObserver(ckgVar));
    }

    static class SubscriberObserver<T> implements ckh, Observer<T> {
        private Disposable d;
        private final ckg<? super T> s;

        @Override // def.ckh
        public void request(long j) {
        }

        SubscriberObserver(ckg<? super T> ckgVar) {
            this.s = ckgVar;
        }

        @Override // io.reactivex.Observer
        public void onComplete() {
            this.s.onComplete();
        }

        @Override // io.reactivex.Observer
        public void onError(Throwable th) {
            this.s.onError(th);
        }

        @Override // io.reactivex.Observer
        public void onNext(T t) {
            this.s.onNext(t);
        }

        @Override // io.reactivex.Observer
        public void onSubscribe(Disposable disposable) {
            this.d = disposable;
            this.s.onSubscribe(this);
        }

        @Override // def.ckh
        public void cancel() {
            this.d.dispose();
        }
    }
}
