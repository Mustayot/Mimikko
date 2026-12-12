package io.reactivex.internal.subscriptions;

import def.ckh;
import io.reactivex.exceptions.ProtocolViolationException;
import io.reactivex.internal.functions.ObjectHelper;
import io.reactivex.internal.util.BackpressureHelper;
import io.reactivex.plugins.RxJavaPlugins;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.atomic.AtomicReference;

/* loaded from: classes2.dex */
public enum SubscriptionHelper implements ckh {
    CANCELLED;

    @Override // def.ckh
    public void cancel() {
    }

    @Override // def.ckh
    public void request(long j) {
    }

    public static boolean validate(ckh ckhVar, ckh ckhVar2) {
        if (ckhVar2 == null) {
            RxJavaPlugins.onError(new NullPointerException("next is null"));
            return false;
        }
        if (ckhVar == null) {
            return true;
        }
        ckhVar2.cancel();
        reportSubscriptionSet();
        return false;
    }

    public static void reportSubscriptionSet() {
        RxJavaPlugins.onError(new ProtocolViolationException("Subscription already set!"));
    }

    public static boolean validate(long j) {
        if (j > 0) {
            return true;
        }
        RxJavaPlugins.onError(new IllegalArgumentException("n > 0 required but it was " + j));
        return false;
    }

    public static void reportMoreProduced(long j) {
        RxJavaPlugins.onError(new ProtocolViolationException("More produced than requested: " + j));
    }

    public static boolean isCancelled(ckh ckhVar) {
        return ckhVar == CANCELLED;
    }

    public static boolean set(AtomicReference<ckh> atomicReference, ckh ckhVar) {
        ckh ckhVar2;
        do {
            ckhVar2 = atomicReference.get();
            if (ckhVar2 == CANCELLED) {
                if (ckhVar == null) {
                    return false;
                }
                ckhVar.cancel();
                return false;
            }
        } while (!atomicReference.compareAndSet(ckhVar2, ckhVar));
        if (ckhVar2 == null) {
            return true;
        }
        ckhVar2.cancel();
        return true;
    }

    public static boolean setOnce(AtomicReference<ckh> atomicReference, ckh ckhVar) {
        ObjectHelper.requireNonNull(ckhVar, "d is null");
        if (atomicReference.compareAndSet(null, ckhVar)) {
            return true;
        }
        ckhVar.cancel();
        if (atomicReference.get() == CANCELLED) {
            return false;
        }
        reportSubscriptionSet();
        return false;
    }

    public static boolean replace(AtomicReference<ckh> atomicReference, ckh ckhVar) {
        ckh ckhVar2;
        do {
            ckhVar2 = atomicReference.get();
            if (ckhVar2 == CANCELLED) {
                if (ckhVar == null) {
                    return false;
                }
                ckhVar.cancel();
                return false;
            }
        } while (!atomicReference.compareAndSet(ckhVar2, ckhVar));
        return true;
    }

    public static boolean cancel(AtomicReference<ckh> atomicReference) {
        ckh andSet;
        if (atomicReference.get() == CANCELLED || (andSet = atomicReference.getAndSet(CANCELLED)) == CANCELLED) {
            return false;
        }
        if (andSet == null) {
            return true;
        }
        andSet.cancel();
        return true;
    }

    public static boolean deferredSetOnce(AtomicReference<ckh> atomicReference, AtomicLong atomicLong, ckh ckhVar) {
        if (!setOnce(atomicReference, ckhVar)) {
            return false;
        }
        long andSet = atomicLong.getAndSet(0L);
        if (andSet == 0) {
            return true;
        }
        ckhVar.request(andSet);
        return true;
    }

    public static void deferredRequest(AtomicReference<ckh> atomicReference, AtomicLong atomicLong, long j) {
        ckh ckhVar = atomicReference.get();
        if (ckhVar != null) {
            ckhVar.request(j);
            return;
        }
        if (validate(j)) {
            BackpressureHelper.add(atomicLong, j);
            ckh ckhVar2 = atomicReference.get();
            if (ckhVar2 != null) {
                long andSet = atomicLong.getAndSet(0L);
                if (andSet != 0) {
                    ckhVar2.request(andSet);
                }
            }
        }
    }
}
