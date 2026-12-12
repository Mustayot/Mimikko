package io.reactivex.internal.subscribers;

import def.ckh;
import io.reactivex.FlowableSubscriber;
import io.reactivex.internal.subscriptions.SubscriptionHelper;
import io.reactivex.internal.util.NotificationLite;
import java.util.Queue;
import java.util.concurrent.atomic.AtomicReference;

/* loaded from: classes2.dex */
public final class BlockingSubscriber<T> extends AtomicReference<ckh> implements ckh, FlowableSubscriber<T> {
    public static final Object TERMINATED = new Object();
    private static final long serialVersionUID = -4875965440900746268L;
    final Queue<Object> queue;

    public BlockingSubscriber(Queue<Object> queue) {
        this.queue = queue;
    }

    @Override // io.reactivex.FlowableSubscriber, def.ckg
    public void onSubscribe(ckh ckhVar) {
        if (SubscriptionHelper.setOnce(this, ckhVar)) {
            this.queue.offer(NotificationLite.subscription(this));
        }
    }

    @Override // def.ckg
    public void onNext(T t) {
        this.queue.offer(NotificationLite.next(t));
    }

    @Override // def.ckg
    public void onError(Throwable th) {
        this.queue.offer(NotificationLite.error(th));
    }

    @Override // def.ckg
    public void onComplete() {
        this.queue.offer(NotificationLite.complete());
    }

    @Override // def.ckh
    public void request(long j) {
        get().request(j);
    }

    @Override // def.ckh
    public void cancel() {
        if (SubscriptionHelper.cancel(this)) {
            this.queue.offer(TERMINATED);
        }
    }

    public boolean isCancelled() {
        return get() == SubscriptionHelper.CANCELLED;
    }
}
