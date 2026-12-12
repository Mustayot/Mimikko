package io.reactivex.internal.subscriptions;

import def.ckg;
import def.ckh;
import io.reactivex.disposables.Disposable;
import io.reactivex.internal.functions.ObjectHelper;
import io.reactivex.internal.queue.SpscLinkedArrayQueue;
import io.reactivex.internal.util.BackpressureHelper;
import io.reactivex.internal.util.NotificationLite;
import io.reactivex.plugins.RxJavaPlugins;

/* loaded from: classes2.dex */
public final class FullArbiter<T> extends FullArbiterPad2 implements ckh {
    static final ckh INITIAL = new InitialSubscription();
    static final Object REQUEST = new Object();
    final ckg<? super T> actual;
    volatile boolean cancelled;
    final SpscLinkedArrayQueue<Object> queue;
    long requested;
    Disposable resource;
    volatile ckh s = INITIAL;

    public FullArbiter(ckg<? super T> ckgVar, Disposable disposable, int i) {
        this.actual = ckgVar;
        this.resource = disposable;
        this.queue = new SpscLinkedArrayQueue<>(i);
    }

    @Override // def.ckh
    public void request(long j) {
        if (SubscriptionHelper.validate(j)) {
            BackpressureHelper.add(this.missedRequested, j);
            this.queue.offer(REQUEST, REQUEST);
            drain();
        }
    }

    @Override // def.ckh
    public void cancel() {
        if (this.cancelled) {
            return;
        }
        this.cancelled = true;
        dispose();
    }

    void dispose() {
        Disposable disposable = this.resource;
        this.resource = null;
        if (disposable != null) {
            disposable.dispose();
        }
    }

    public boolean setSubscription(ckh ckhVar) {
        if (this.cancelled) {
            if (ckhVar == null) {
                return false;
            }
            ckhVar.cancel();
            return false;
        }
        ObjectHelper.requireNonNull(ckhVar, "s is null");
        this.queue.offer(this.s, NotificationLite.subscription(ckhVar));
        drain();
        return true;
    }

    public boolean onNext(T t, ckh ckhVar) {
        if (this.cancelled) {
            return false;
        }
        this.queue.offer(ckhVar, NotificationLite.next(t));
        drain();
        return true;
    }

    public void onError(Throwable th, ckh ckhVar) {
        if (this.cancelled) {
            RxJavaPlugins.onError(th);
        } else {
            this.queue.offer(ckhVar, NotificationLite.error(th));
            drain();
        }
    }

    public void onComplete(ckh ckhVar) {
        this.queue.offer(ckhVar, NotificationLite.complete());
        drain();
    }

    void drain() {
        if (this.wip.getAndIncrement() != 0) {
            return;
        }
        SpscLinkedArrayQueue<Object> spscLinkedArrayQueue = this.queue;
        ckg<? super T> ckgVar = this.actual;
        int i = 1;
        while (true) {
            Object poll = spscLinkedArrayQueue.poll();
            if (poll != null) {
                Object poll2 = spscLinkedArrayQueue.poll();
                if (poll == REQUEST) {
                    long andSet = this.missedRequested.getAndSet(0L);
                    if (andSet != 0) {
                        this.requested = BackpressureHelper.addCap(this.requested, andSet);
                        this.s.request(andSet);
                    }
                } else if (poll == this.s) {
                    if (NotificationLite.isSubscription(poll2)) {
                        ckh subscription = NotificationLite.getSubscription(poll2);
                        if (!this.cancelled) {
                            this.s = subscription;
                            long j = this.requested;
                            if (j != 0) {
                                subscription.request(j);
                            }
                        } else {
                            subscription.cancel();
                        }
                    } else if (NotificationLite.isError(poll2)) {
                        spscLinkedArrayQueue.clear();
                        dispose();
                        Throwable error = NotificationLite.getError(poll2);
                        if (!this.cancelled) {
                            this.cancelled = true;
                            ckgVar.onError(error);
                        } else {
                            RxJavaPlugins.onError(error);
                        }
                    } else if (NotificationLite.isComplete(poll2)) {
                        spscLinkedArrayQueue.clear();
                        dispose();
                        if (!this.cancelled) {
                            this.cancelled = true;
                            ckgVar.onComplete();
                        }
                    } else {
                        long j2 = this.requested;
                        if (j2 != 0) {
                            ckgVar.onNext((Object) NotificationLite.getValue(poll2));
                            this.requested = j2 - 1;
                        }
                    }
                }
            } else {
                i = this.wip.addAndGet(-i);
                if (i == 0) {
                    return;
                }
            }
        }
    }

    static final class InitialSubscription implements ckh {
        @Override // def.ckh
        public void cancel() {
        }

        @Override // def.ckh
        public void request(long j) {
        }

        InitialSubscription() {
        }
    }
}
