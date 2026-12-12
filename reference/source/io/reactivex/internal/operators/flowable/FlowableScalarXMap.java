package io.reactivex.internal.operators.flowable;

import android.R;
import def.ckf;
import def.ckg;
import io.reactivex.Flowable;
import io.reactivex.exceptions.Exceptions;
import io.reactivex.functions.Function;
import io.reactivex.internal.functions.ObjectHelper;
import io.reactivex.internal.subscriptions.EmptySubscription;
import io.reactivex.internal.subscriptions.ScalarSubscription;
import io.reactivex.plugins.RxJavaPlugins;
import java.util.concurrent.Callable;

/* loaded from: classes2.dex */
public final class FlowableScalarXMap {
    private FlowableScalarXMap() {
        throw new IllegalStateException("No instances!");
    }

    public static <T, R> boolean tryScalarXMapSubscribe(ckf<T> ckfVar, ckg<? super R> ckgVar, Function<? super T, ? extends ckf<? extends R>> function) {
        if (!(ckfVar instanceof Callable)) {
            return false;
        }
        try {
            R.bool boolVar = (Object) ((Callable) ckfVar).call();
            if (boolVar == null) {
                EmptySubscription.complete(ckgVar);
                return true;
            }
            try {
                ckf ckfVar2 = (ckf) ObjectHelper.requireNonNull(function.apply(boolVar), "The mapper returned a null Publisher");
                if (ckfVar2 instanceof Callable) {
                    try {
                        Object call = ((Callable) ckfVar2).call();
                        if (call == null) {
                            EmptySubscription.complete(ckgVar);
                            return true;
                        }
                        ckgVar.onSubscribe(new ScalarSubscription(ckgVar, call));
                    } catch (Throwable th) {
                        Exceptions.throwIfFatal(th);
                        EmptySubscription.error(th, ckgVar);
                        return true;
                    }
                } else {
                    ckfVar2.subscribe(ckgVar);
                }
                return true;
            } catch (Throwable th2) {
                Exceptions.throwIfFatal(th2);
                EmptySubscription.error(th2, ckgVar);
                return true;
            }
        } catch (Throwable th3) {
            Exceptions.throwIfFatal(th3);
            EmptySubscription.error(th3, ckgVar);
            return true;
        }
    }

    public static <T, U> Flowable<U> scalarXMap(T t, Function<? super T, ? extends ckf<? extends U>> function) {
        return RxJavaPlugins.onAssembly(new ScalarXMapFlowable(t, function));
    }

    static final class ScalarXMapFlowable<T, R> extends Flowable<R> {
        final Function<? super T, ? extends ckf<? extends R>> mapper;
        final T value;

        ScalarXMapFlowable(T t, Function<? super T, ? extends ckf<? extends R>> function) {
            this.value = t;
            this.mapper = function;
        }

        @Override // io.reactivex.Flowable
        public void subscribeActual(ckg<? super R> ckgVar) {
            try {
                ckf ckfVar = (ckf) ObjectHelper.requireNonNull(this.mapper.apply(this.value), "The mapper returned a null Publisher");
                if (ckfVar instanceof Callable) {
                    try {
                        Object call = ((Callable) ckfVar).call();
                        if (call == null) {
                            EmptySubscription.complete(ckgVar);
                            return;
                        } else {
                            ckgVar.onSubscribe(new ScalarSubscription(ckgVar, call));
                            return;
                        }
                    } catch (Throwable th) {
                        Exceptions.throwIfFatal(th);
                        EmptySubscription.error(th, ckgVar);
                        return;
                    }
                }
                ckfVar.subscribe(ckgVar);
            } catch (Throwable th2) {
                EmptySubscription.error(th2, ckgVar);
            }
        }
    }
}
