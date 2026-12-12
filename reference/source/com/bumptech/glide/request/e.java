package com.bumptech.glide.request;

import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.engine.o;
import def.qv;
import def.qw;
import def.re;
import def.rz;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* compiled from: RequestFutureTarget.java */
/* loaded from: classes.dex */
public class e<R> implements b<R>, f<R>, Runnable {
    private static final a aHC = new a();

    @Nullable
    private o aAq;
    private final boolean aHD;
    private final a aHE;

    @Nullable
    private c aHF;
    private boolean aHG;
    private boolean aHH;
    private final int height;
    private boolean isCancelled;
    private final Handler mainHandler;

    @Nullable
    private R resource;
    private final int width;

    @Override // def.qw
    public void b(@NonNull qv qvVar) {
    }

    @Override // def.qw
    public void i(@Nullable Drawable drawable) {
    }

    @Override // def.qw
    public void j(@Nullable Drawable drawable) {
    }

    @Override // com.bumptech.glide.manager.i
    public void onDestroy() {
    }

    @Override // com.bumptech.glide.manager.i
    public void onStart() {
    }

    @Override // com.bumptech.glide.manager.i
    public void onStop() {
    }

    public e(Handler handler, int i, int i2) {
        this(handler, i, i2, true, aHC);
    }

    e(Handler handler, int i, int i2, boolean z, a aVar) {
        this.mainHandler = handler;
        this.width = i;
        this.height = i2;
        this.aHD = z;
        this.aHE = aVar;
    }

    @Override // java.util.concurrent.Future
    public synchronized boolean cancel(boolean z) {
        if (isDone()) {
            return false;
        }
        this.isCancelled = true;
        this.aHE.P(this);
        if (z) {
            Aj();
        }
        return true;
    }

    @Override // java.util.concurrent.Future
    public synchronized boolean isCancelled() {
        return this.isCancelled;
    }

    @Override // java.util.concurrent.Future
    public synchronized boolean isDone() {
        boolean z;
        if (!this.isCancelled && !this.aHG) {
            z = this.aHH;
        }
        return z;
    }

    @Override // java.util.concurrent.Future
    public R get() throws InterruptedException, ExecutionException {
        try {
            return b((Long) null);
        } catch (TimeoutException e) {
            throw new AssertionError(e);
        }
    }

    @Override // java.util.concurrent.Future
    public R get(long j, @NonNull TimeUnit timeUnit) throws InterruptedException, ExecutionException, TimeoutException {
        return b(Long.valueOf(timeUnit.toMillis(j)));
    }

    @Override // def.qw
    public void a(@NonNull qv qvVar) {
        qvVar.av(this.width, this.height);
    }

    @Override // def.qw
    public void k(@Nullable c cVar) {
        this.aHF = cVar;
    }

    @Override // def.qw
    @Nullable
    public c Ai() {
        return this.aHF;
    }

    @Override // def.qw
    public synchronized void k(@Nullable Drawable drawable) {
    }

    @Override // def.qw
    public synchronized void a(@NonNull R r, @Nullable re<? super R> reVar) {
    }

    private synchronized R b(Long l) throws ExecutionException, InterruptedException, TimeoutException {
        if (this.aHD && !isDone()) {
            rz.BG();
        }
        if (this.isCancelled) {
            throw new CancellationException();
        }
        if (this.aHH) {
            throw new ExecutionException(this.aAq);
        }
        if (this.aHG) {
            return this.resource;
        }
        if (l == null) {
            this.aHE.a(this, 0L);
        } else if (l.longValue() > 0) {
            long currentTimeMillis = System.currentTimeMillis();
            long longValue = l.longValue() + currentTimeMillis;
            while (!isDone() && currentTimeMillis < longValue) {
                this.aHE.a(this, longValue - currentTimeMillis);
                currentTimeMillis = System.currentTimeMillis();
            }
        }
        if (Thread.interrupted()) {
            throw new InterruptedException();
        }
        if (this.aHH) {
            throw new ExecutionException(this.aAq);
        }
        if (this.isCancelled) {
            throw new CancellationException();
        }
        if (!this.aHG) {
            throw new TimeoutException();
        }
        return this.resource;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.aHF != null) {
            this.aHF.clear();
            this.aHF = null;
        }
    }

    private void Aj() {
        this.mainHandler.post(this);
    }

    @Override // com.bumptech.glide.request.f
    public synchronized boolean a(@Nullable o oVar, Object obj, qw<R> qwVar, boolean z) {
        this.aHH = true;
        this.aAq = oVar;
        this.aHE.P(this);
        return false;
    }

    @Override // com.bumptech.glide.request.f
    public synchronized boolean a(R r, Object obj, qw<R> qwVar, DataSource dataSource, boolean z) {
        this.aHG = true;
        this.resource = r;
        this.aHE.P(this);
        return false;
    }

    /* compiled from: RequestFutureTarget.java */
    @VisibleForTesting
    static class a {
        a() {
        }

        void a(Object obj, long j) throws InterruptedException {
            obj.wait(j);
        }

        void P(Object obj) {
            obj.notifyAll();
        }
    }
}
