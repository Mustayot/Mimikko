package com.bumptech.glide.load.engine;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.Process;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import com.bumptech.glide.load.engine.n;
import def.rx;
import def.rz;
import java.lang.ref.ReferenceQueue;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/* compiled from: ActiveResources.java */
/* loaded from: classes.dex */
final class a {
    private static final int ayt = 1;
    private final boolean auH;
    private n.a ayv;

    @Nullable
    private ReferenceQueue<n<?>> ayw;

    @Nullable
    private Thread ayx;
    private volatile boolean ayy;

    @Nullable
    private volatile InterfaceC0021a ayz;
    private final Handler mainHandler = new Handler(Looper.getMainLooper(), new Handler.Callback() { // from class: com.bumptech.glide.load.engine.a.1
        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            if (message.what != 1) {
                return false;
            }
            a.this.a((b) message.obj);
            return true;
        }
    });

    @VisibleForTesting
    final Map<com.bumptech.glide.load.d, b> ayu = new HashMap();

    /* compiled from: ActiveResources.java */
    @VisibleForTesting
    /* renamed from: com.bumptech.glide.load.engine.a$a, reason: collision with other inner class name */
    interface InterfaceC0021a {
        void xe();
    }

    a(boolean z) {
        this.auH = z;
    }

    void a(n.a aVar) {
        this.ayv = aVar;
    }

    void a(com.bumptech.glide.load.d dVar, n<?> nVar) {
        b put = this.ayu.put(dVar, new b(dVar, nVar, xc(), this.auH));
        if (put != null) {
            put.reset();
        }
    }

    void a(com.bumptech.glide.load.d dVar) {
        b remove = this.ayu.remove(dVar);
        if (remove != null) {
            remove.reset();
        }
    }

    @Nullable
    n<?> b(com.bumptech.glide.load.d dVar) {
        b bVar = this.ayu.get(dVar);
        if (bVar == null) {
            return null;
        }
        n<?> nVar = (n) bVar.get();
        if (nVar == null) {
            a(bVar);
        }
        return nVar;
    }

    void a(@NonNull b bVar) {
        rz.BF();
        this.ayu.remove(bVar.key);
        if (!bVar.ayB || bVar.ayC == null) {
            return;
        }
        n<?> nVar = new n<>(bVar.ayC, true, false);
        nVar.a(bVar.key, this.ayv);
        this.ayv.b(bVar.key, nVar);
    }

    private ReferenceQueue<n<?>> xc() {
        if (this.ayw == null) {
            this.ayw = new ReferenceQueue<>();
            this.ayx = new Thread(new Runnable() { // from class: com.bumptech.glide.load.engine.a.2
                @Override // java.lang.Runnable
                public void run() {
                    Process.setThreadPriority(10);
                    a.this.xd();
                }
            }, "glide-active-resources");
            this.ayx.start();
        }
        return this.ayw;
    }

    void xd() {
        while (!this.ayy) {
            try {
                this.mainHandler.obtainMessage(1, (b) this.ayw.remove()).sendToTarget();
                InterfaceC0021a interfaceC0021a = this.ayz;
                if (interfaceC0021a != null) {
                    interfaceC0021a.xe();
                }
            } catch (InterruptedException unused) {
                Thread.currentThread().interrupt();
            }
        }
    }

    @VisibleForTesting
    void a(InterfaceC0021a interfaceC0021a) {
        this.ayz = interfaceC0021a;
    }

    @VisibleForTesting
    void shutdown() {
        this.ayy = true;
        if (this.ayx == null) {
            return;
        }
        this.ayx.interrupt();
        try {
            this.ayx.join(TimeUnit.SECONDS.toMillis(5L));
            if (this.ayx.isAlive()) {
                throw new RuntimeException("Failed to join in time");
            }
        } catch (InterruptedException unused) {
            Thread.currentThread().interrupt();
        }
    }

    /* compiled from: ActiveResources.java */
    @VisibleForTesting
    static final class b extends WeakReference<n<?>> {
        final boolean ayB;

        @Nullable
        t<?> ayC;
        final com.bumptech.glide.load.d key;

        b(@NonNull com.bumptech.glide.load.d dVar, @NonNull n<?> nVar, @NonNull ReferenceQueue<? super n<?>> referenceQueue, boolean z) {
            super(nVar, referenceQueue);
            this.key = (com.bumptech.glide.load.d) rx.checkNotNull(dVar);
            this.ayC = (nVar.xU() && z) ? (t) rx.checkNotNull(nVar.xT()) : null;
            this.ayB = nVar.xU();
        }

        void reset() {
            this.ayC = null;
            clear();
        }
    }
}
