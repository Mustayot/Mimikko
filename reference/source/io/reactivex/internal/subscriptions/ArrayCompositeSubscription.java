package io.reactivex.internal.subscriptions;

import def.ckh;
import io.reactivex.disposables.Disposable;
import java.util.concurrent.atomic.AtomicReferenceArray;

/* loaded from: classes2.dex */
public final class ArrayCompositeSubscription extends AtomicReferenceArray<ckh> implements Disposable {
    private static final long serialVersionUID = 2746389416410565408L;

    public ArrayCompositeSubscription(int i) {
        super(i);
    }

    public boolean setResource(int i, ckh ckhVar) {
        ckh ckhVar2;
        do {
            ckhVar2 = get(i);
            if (ckhVar2 == SubscriptionHelper.CANCELLED) {
                if (ckhVar == null) {
                    return false;
                }
                ckhVar.cancel();
                return false;
            }
        } while (!compareAndSet(i, ckhVar2, ckhVar));
        if (ckhVar2 == null) {
            return true;
        }
        ckhVar2.cancel();
        return true;
    }

    public ckh replaceResource(int i, ckh ckhVar) {
        ckh ckhVar2;
        do {
            ckhVar2 = get(i);
            if (ckhVar2 == SubscriptionHelper.CANCELLED) {
                if (ckhVar == null) {
                    return null;
                }
                ckhVar.cancel();
                return null;
            }
        } while (!compareAndSet(i, ckhVar2, ckhVar));
        return ckhVar2;
    }

    @Override // io.reactivex.disposables.Disposable
    public void dispose() {
        ckh andSet;
        if (get(0) != SubscriptionHelper.CANCELLED) {
            int length = length();
            for (int i = 0; i < length; i++) {
                if (get(i) != SubscriptionHelper.CANCELLED && (andSet = getAndSet(i, SubscriptionHelper.CANCELLED)) != SubscriptionHelper.CANCELLED && andSet != null) {
                    andSet.cancel();
                }
            }
        }
    }

    @Override // io.reactivex.disposables.Disposable
    public boolean isDisposed() {
        return get(0) == SubscriptionHelper.CANCELLED;
    }
}
