package com.airbnb.lottie;

import android.os.Handler;
import android.os.Looper;
import android.support.annotation.Nullable;
import android.support.annotation.RestrictTo;
import android.util.Log;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;
import java.util.concurrent.FutureTask;

/* compiled from: LottieTask.java */
/* loaded from: classes.dex */
public class n<T> {
    public static Executor gc = Executors.newCachedThreadPool();

    @Nullable
    private Thread gd;
    private final Set<j<T>> ge;
    private final Set<j<Throwable>> gf;
    private final FutureTask<m<T>> gg;

    @Nullable
    private volatile m<T> gh;
    private final Handler handler;

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public n(Callable<m<T>> callable) {
        this(callable, false);
    }

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    n(Callable<m<T>> callable, boolean z) {
        this.ge = new LinkedHashSet(1);
        this.gf = new LinkedHashSet(1);
        this.handler = new Handler(Looper.getMainLooper());
        this.gh = null;
        this.gg = new FutureTask<>(callable);
        if (z) {
            try {
                a(callable.call());
                return;
            } catch (Throwable th) {
                a(new m<>(th));
                return;
            }
        }
        gc.execute(this.gg);
        bI();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(@Nullable m<T> mVar) {
        if (this.gh != null) {
            throw new IllegalStateException("A task may only be set once.");
        }
        this.gh = mVar;
        bH();
    }

    public synchronized n<T> a(j<T> jVar) {
        if (this.gh != null && this.gh.getValue() != null) {
            jVar.onResult(this.gh.getValue());
        }
        this.ge.add(jVar);
        bI();
        return this;
    }

    public synchronized n<T> b(j<T> jVar) {
        this.ge.remove(jVar);
        bJ();
        return this;
    }

    public synchronized n<T> c(j<Throwable> jVar) {
        if (this.gh != null && this.gh.getException() != null) {
            jVar.onResult(this.gh.getException());
        }
        this.gf.add(jVar);
        bI();
        return this;
    }

    public synchronized n<T> d(j<Throwable> jVar) {
        this.gf.remove(jVar);
        bJ();
        return this;
    }

    private void bH() {
        this.handler.post(new Runnable() { // from class: com.airbnb.lottie.n.1
            @Override // java.lang.Runnable
            public void run() {
                if (n.this.gh == null || n.this.gg.isCancelled()) {
                    return;
                }
                m mVar = n.this.gh;
                if (mVar.getValue() != null) {
                    n.this.k(mVar.getValue());
                } else {
                    n.this.h(mVar.getException());
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k(T t) {
        Iterator it = new ArrayList(this.ge).iterator();
        while (it.hasNext()) {
            ((j) it.next()).onResult(t);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void h(Throwable th) {
        ArrayList arrayList = new ArrayList(this.gf);
        if (arrayList.isEmpty()) {
            Log.w(e.TAG, "Lottie encountered an error but no failure listener was added.", th);
            return;
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((j) it.next()).onResult(th);
        }
    }

    private synchronized void bI() {
        if (!bK() && this.gh == null) {
            this.gd = new Thread("LottieTaskObserver") { // from class: com.airbnb.lottie.n.2
                private boolean gj = false;

                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    while (!isInterrupted() && !this.gj) {
                        if (n.this.gg.isDone()) {
                            try {
                                n.this.a((m) n.this.gg.get());
                            } catch (InterruptedException | ExecutionException e) {
                                n.this.a(new m(e));
                            }
                            this.gj = true;
                            n.this.bJ();
                        }
                    }
                }
            };
            this.gd.start();
            e.debug("Starting TaskObserver thread");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void bJ() {
        if (bK()) {
            if (this.ge.isEmpty() || this.gh != null) {
                this.gd.interrupt();
                this.gd = null;
                e.debug("Stopping TaskObserver thread");
            }
        }
    }

    private boolean bK() {
        return this.gd != null && this.gd.isAlive();
    }
}
