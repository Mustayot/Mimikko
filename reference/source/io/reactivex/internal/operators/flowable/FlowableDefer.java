package io.reactivex.internal.operators.flowable;

import def.ckf;
import def.ckg;
import io.reactivex.Flowable;
import io.reactivex.exceptions.Exceptions;
import io.reactivex.internal.functions.ObjectHelper;
import io.reactivex.internal.subscriptions.EmptySubscription;
import java.util.concurrent.Callable;

/* loaded from: classes2.dex */
public final class FlowableDefer<T> extends Flowable<T> {
    final Callable<? extends ckf<? extends T>> supplier;

    public FlowableDefer(Callable<? extends ckf<? extends T>> callable) {
        this.supplier = callable;
    }

    @Override // io.reactivex.Flowable
    public void subscribeActual(ckg<? super T> ckgVar) {
        try {
            ((ckf) ObjectHelper.requireNonNull(this.supplier.call(), "The publisher supplied is null")).subscribe(ckgVar);
        } catch (Throwable th) {
            Exceptions.throwIfFatal(th);
            EmptySubscription.error(th, ckgVar);
        }
    }
}
