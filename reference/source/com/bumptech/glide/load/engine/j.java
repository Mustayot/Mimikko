package com.bumptech.glide.load.engine;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.support.annotation.NonNull;
import android.support.annotation.VisibleForTesting;
import android.support.v4.util.Pools;
import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.engine.DecodeJob;
import def.nk;
import def.rz;
import def.sb;
import def.sd;
import java.util.ArrayList;
import java.util.List;

/* compiled from: EngineJob.java */
/* loaded from: classes.dex */
class j<R> implements DecodeJob.a<R>, sb.c {
    private static final a aAg = new a();
    private static final Handler aAh = new Handler(Looper.getMainLooper(), new b());
    private static final int aAi = 1;
    private static final int aAj = 2;
    private static final int aAk = 3;
    private final k aAa;
    private final List<com.bumptech.glide.request.h> aAl;
    private final a aAm;
    private boolean aAn;
    private boolean aAo;
    private boolean aAp;
    private o aAq;
    private boolean aAr;
    private List<com.bumptech.glide.request.h> aAs;
    private n<?> aAt;
    private DecodeJob<R> aAu;
    private final nk auA;
    private final nk auG;
    private final nk auz;
    private boolean ayB;
    private t<?> ayC;
    private final nk azZ;
    private final sd azb;
    private final Pools.Pool<j<?>> azc;
    private boolean azk;
    private DataSource dataSource;
    private volatile boolean isCancelled;
    private com.bumptech.glide.load.d key;

    j(nk nkVar, nk nkVar2, nk nkVar3, nk nkVar4, k kVar, Pools.Pool<j<?>> pool) {
        this(nkVar, nkVar2, nkVar3, nkVar4, kVar, pool, aAg);
    }

    @VisibleForTesting
    j(nk nkVar, nk nkVar2, nk nkVar3, nk nkVar4, k kVar, Pools.Pool<j<?>> pool, a aVar) {
        this.aAl = new ArrayList(2);
        this.azb = sd.BM();
        this.auA = nkVar;
        this.auz = nkVar2;
        this.azZ = nkVar3;
        this.auG = nkVar4;
        this.aAa = kVar;
        this.azc = pool;
        this.aAm = aVar;
    }

    @VisibleForTesting
    j<R> b(com.bumptech.glide.load.d dVar, boolean z, boolean z2, boolean z3, boolean z4) {
        this.key = dVar;
        this.ayB = z;
        this.aAn = z2;
        this.aAo = z3;
        this.azk = z4;
        return this;
    }

    public void c(DecodeJob<R> decodeJob) {
        nk xP;
        this.aAu = decodeJob;
        if (decodeJob.xu()) {
            xP = this.auA;
        } else {
            xP = xP();
        }
        xP.execute(decodeJob);
    }

    void a(com.bumptech.glide.request.h hVar) {
        rz.BF();
        this.azb.BN();
        if (this.aAp) {
            hVar.c(this.aAt, this.dataSource);
        } else if (this.aAr) {
            hVar.a(this.aAq);
        } else {
            this.aAl.add(hVar);
        }
    }

    void b(com.bumptech.glide.request.h hVar) {
        rz.BF();
        this.azb.BN();
        if (this.aAp || this.aAr) {
            c(hVar);
            return;
        }
        this.aAl.remove(hVar);
        if (this.aAl.isEmpty()) {
            cancel();
        }
    }

    boolean xO() {
        return this.azk;
    }

    private nk xP() {
        if (this.aAn) {
            return this.azZ;
        }
        return this.aAo ? this.auG : this.auz;
    }

    private void c(com.bumptech.glide.request.h hVar) {
        if (this.aAs == null) {
            this.aAs = new ArrayList(2);
        }
        if (this.aAs.contains(hVar)) {
            return;
        }
        this.aAs.add(hVar);
    }

    private boolean d(com.bumptech.glide.request.h hVar) {
        return this.aAs != null && this.aAs.contains(hVar);
    }

    void cancel() {
        if (this.aAr || this.aAp || this.isCancelled) {
            return;
        }
        this.isCancelled = true;
        this.aAu.cancel();
        this.aAa.a(this, this.key);
    }

    boolean isCancelled() {
        return this.isCancelled;
    }

    void xQ() {
        this.azb.BN();
        if (this.isCancelled) {
            this.ayC.recycle();
            be(false);
            return;
        }
        if (this.aAl.isEmpty()) {
            throw new IllegalStateException("Received a resource without any callbacks to notify");
        }
        if (this.aAp) {
            throw new IllegalStateException("Already have resource");
        }
        this.aAt = this.aAm.a(this.ayC, this.ayB);
        this.aAp = true;
        this.aAt.acquire();
        this.aAa.a(this, this.key, this.aAt);
        int size = this.aAl.size();
        for (int i = 0; i < size; i++) {
            com.bumptech.glide.request.h hVar = this.aAl.get(i);
            if (!d(hVar)) {
                this.aAt.acquire();
                hVar.c(this.aAt, this.dataSource);
            }
        }
        this.aAt.release();
        be(false);
    }

    void xR() {
        this.azb.BN();
        if (!this.isCancelled) {
            throw new IllegalStateException("Not cancelled");
        }
        this.aAa.a(this, this.key);
        be(false);
    }

    private void be(boolean z) {
        rz.BF();
        this.aAl.clear();
        this.key = null;
        this.aAt = null;
        this.ayC = null;
        if (this.aAs != null) {
            this.aAs.clear();
        }
        this.aAr = false;
        this.isCancelled = false;
        this.aAp = false;
        this.aAu.be(z);
        this.aAu = null;
        this.aAq = null;
        this.dataSource = null;
        this.azc.release(this);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.bumptech.glide.load.engine.DecodeJob.a
    public void c(t<R> tVar, DataSource dataSource) {
        this.ayC = tVar;
        this.dataSource = dataSource;
        aAh.obtainMessage(1, this).sendToTarget();
    }

    @Override // com.bumptech.glide.load.engine.DecodeJob.a
    public void a(o oVar) {
        this.aAq = oVar;
        aAh.obtainMessage(2, this).sendToTarget();
    }

    @Override // com.bumptech.glide.load.engine.DecodeJob.a
    public void b(DecodeJob<?> decodeJob) {
        xP().execute(decodeJob);
    }

    void xS() {
        this.azb.BN();
        if (this.isCancelled) {
            be(false);
            return;
        }
        if (this.aAl.isEmpty()) {
            throw new IllegalStateException("Received an exception without any callbacks to notify");
        }
        if (this.aAr) {
            throw new IllegalStateException("Already failed once");
        }
        this.aAr = true;
        this.aAa.a(this, this.key, null);
        for (com.bumptech.glide.request.h hVar : this.aAl) {
            if (!d(hVar)) {
                hVar.a(this.aAq);
            }
        }
        be(false);
    }

    @Override // def.sb.c
    @NonNull
    public sd xE() {
        return this.azb;
    }

    /* compiled from: EngineJob.java */
    @VisibleForTesting
    static class a {
        a() {
        }

        public <R> n<R> a(t<R> tVar, boolean z) {
            return new n<>(tVar, z, true);
        }
    }

    /* compiled from: EngineJob.java */
    private static class b implements Handler.Callback {
        b() {
        }

        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            j jVar = (j) message.obj;
            switch (message.what) {
                case 1:
                    jVar.xQ();
                    return true;
                case 2:
                    jVar.xS();
                    return true;
                case 3:
                    jVar.xR();
                    return true;
                default:
                    throw new IllegalStateException("Unrecognized message: " + message.what);
            }
        }
    }
}
