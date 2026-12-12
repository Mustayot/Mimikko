package io.reactivex.internal.subscribers;

import def.bzw;
import def.ckh;
import io.reactivex.FlowableSubscriber;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import io.reactivex.internal.util.BlockingHelper;
import io.reactivex.internal.util.ExceptionHelper;
import java.util.concurrent.CountDownLatch;

/* loaded from: classes2.dex */
public abstract class BlockingBaseSubscriber<T> extends CountDownLatch implements FlowableSubscriber<T> {
    volatile boolean cancelled;
    Throwable error;
    ckh s;
    T value;

    public BlockingBaseSubscriber() {
        super(1);
    }

    @Override // io.reactivex.FlowableSubscriber, def.ckg
    public final void onSubscribe(ckh ckhVar) {
        if (SubscriptionHelper.validate(this.s, ckhVar)) {
            this.s = ckhVar;
            if (this.cancelled) {
                return;
            }
            ckhVar.request(bzw.MAX_VALUE);
            if (this.cancelled) {
                this.s = SubscriptionHelper.CANCELLED;
                ckhVar.cancel();
            }
        }
    }

    @Override // def.ckg
    public final void onComplete() {
        countDown();
    }

    public final T blockingGet() {
        if (getCount() != 0) {
            try {
                BlockingHelper.verifyNonBlocking();
                await();
            } catch (InterruptedException e) {
                ckh ckhVar = this.s;
                this.s = SubscriptionHelper.CANCELLED;
                if (ckhVar != null) {
                    ckhVar.cancel();
                }
                throw ExceptionHelper.wrapOrThrow(e);
            }
        }
        Throwable th = this.error;
        if (th != null) {
            throw ExceptionHelper.wrapOrThrow(th);
        }
        return this.value;
    }
}
