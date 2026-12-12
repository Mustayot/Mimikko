package com.bumptech.glide.load.engine;

import android.support.annotation.NonNull;
import android.support.v4.util.Pools;
import def.rx;
import def.sb;
import def.sd;

/* compiled from: LockedResource.java */
/* loaded from: classes.dex */
final class s<Z> implements t<Z>, sb.c {
    private static final Pools.Pool<s<?>> aAF = sb.b(20, new sb.a<s<?>>() { // from class: com.bumptech.glide.load.engine.s.1
        @Override // def.sb.a
        /* renamed from: xW, reason: merged with bridge method [inline-methods] */
        public s<?> xL() {
            return new s<>();
        }
    });
    private t<Z> aAG;
    private boolean aAH;
    private boolean aAx;
    private final sd azb = sd.BM();

    @NonNull
    static <Z> s<Z> f(t<Z> tVar) {
        s<Z> sVar = (s) rx.checkNotNull(aAF.acquire());
        sVar.g(tVar);
        return sVar;
    }

    s() {
    }

    private void g(t<Z> tVar) {
        this.aAx = false;
        this.aAH = true;
        this.aAG = tVar;
    }

    private void release() {
        this.aAG = null;
        aAF.release(this);
    }

    synchronized void unlock() {
        this.azb.BN();
        if (!this.aAH) {
            throw new IllegalStateException("Already unlocked");
        }
        this.aAH = false;
        if (this.aAx) {
            recycle();
        }
    }

    @Override // com.bumptech.glide.load.engine.t
    @NonNull
    public Class<Z> xV() {
        return this.aAG.xV();
    }

    @Override // com.bumptech.glide.load.engine.t
    @NonNull
    public Z get() {
        return this.aAG.get();
    }

    @Override // com.bumptech.glide.load.engine.t
    public int getSize() {
        return this.aAG.getSize();
    }

    @Override // com.bumptech.glide.load.engine.t
    public synchronized void recycle() {
        this.azb.BN();
        this.aAx = true;
        if (!this.aAH) {
            this.aAG.recycle();
            release();
        }
    }

    @Override // def.sb.c
    @NonNull
    public sd xE() {
        return this.azb;
    }
}
