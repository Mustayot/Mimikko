package com.bumptech.glide.load.engine;

import android.support.annotation.NonNull;
import android.util.Log;
import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.engine.e;
import def.lr;
import def.od;
import def.rt;
import java.util.Collections;
import java.util.List;

/* compiled from: SourceGenerator.java */
/* loaded from: classes.dex */
class x implements e, e.a, lr.a<Object> {
    private static final String TAG = "SourceGenerator";
    private int aAP;
    private b aAQ;
    private Object aAR;
    private c aAS;
    private final f<?> ayE;
    private final e.a ayF;
    private volatile od.a<?> ayK;

    x(f<?> fVar, e.a aVar) {
        this.ayE = fVar;
        this.ayF = aVar;
    }

    @Override // com.bumptech.glide.load.engine.e
    public boolean xf() {
        if (this.aAR != null) {
            Object obj = this.aAR;
            this.aAR = null;
            I(obj);
        }
        if (this.aAQ != null && this.aAQ.xf()) {
            return true;
        }
        this.aAQ = null;
        this.ayK = null;
        boolean z = false;
        while (!z && xg()) {
            List<od.a<?>> xs = this.ayE.xs();
            int i = this.aAP;
            this.aAP = i + 1;
            this.ayK = xs.get(i);
            if (this.ayK != null && (this.ayE.xk().b(this.ayK.aDP.wX()) || this.ayE.s(this.ayK.aDP.wW()))) {
                this.ayK.aDP.a(this.ayE.xl(), this);
                z = true;
            }
        }
        return z;
    }

    private boolean xg() {
        return this.aAP < this.ayE.xs().size();
    }

    private void I(Object obj) {
        long BE = rt.BE();
        try {
            com.bumptech.glide.load.a<X> z = this.ayE.z(obj);
            d dVar = new d(z, obj, this.ayE.xm());
            this.aAS = new c(this.ayK.ayH, this.ayE.xn());
            this.ayE.xj().a(this.aAS, dVar);
            if (Log.isLoggable(TAG, 2)) {
                Log.v(TAG, "Finished encoding source to cache, key: " + this.aAS + ", data: " + obj + ", encoder: " + z + ", duration: " + rt.ab(BE));
            }
            this.ayK.aDP.cleanup();
            this.aAQ = new b(Collections.singletonList(this.ayK.ayH), this.ayE, this);
        } catch (Throwable th) {
            this.ayK.aDP.cleanup();
            throw th;
        }
    }

    @Override // com.bumptech.glide.load.engine.e
    public void cancel() {
        od.a<?> aVar = this.ayK;
        if (aVar != null) {
            aVar.aDP.cancel();
        }
    }

    @Override // def.lr.a
    public void G(Object obj) {
        h xk = this.ayE.xk();
        if (obj != null && xk.b(this.ayK.aDP.wX())) {
            this.aAR = obj;
            this.ayF.xi();
        } else {
            this.ayF.a(this.ayK.ayH, obj, this.ayK.aDP, this.ayK.aDP.wX(), this.aAS);
        }
    }

    @Override // def.lr.a
    public void d(@NonNull Exception exc) {
        this.ayF.a(this.aAS, exc, this.ayK.aDP, this.ayK.aDP.wX());
    }

    @Override // com.bumptech.glide.load.engine.e.a
    public void xi() {
        throw new UnsupportedOperationException();
    }

    @Override // com.bumptech.glide.load.engine.e.a
    public void a(com.bumptech.glide.load.d dVar, Object obj, lr<?> lrVar, DataSource dataSource, com.bumptech.glide.load.d dVar2) {
        this.ayF.a(dVar, obj, lrVar, this.ayK.aDP.wX(), dVar);
    }

    @Override // com.bumptech.glide.load.engine.e.a
    public void a(com.bumptech.glide.load.d dVar, Exception exc, lr<?> lrVar, DataSource dataSource) {
        this.ayF.a(dVar, exc, lrVar, this.ayK.aDP.wX());
    }
}
