package com.bumptech.glide.load.engine;

import android.support.annotation.NonNull;
import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.engine.e;
import def.lr;
import def.od;
import java.io.File;
import java.util.List;

/* compiled from: ResourceCacheGenerator.java */
/* loaded from: classes.dex */
class u implements e, lr.a<Object> {
    private int aAI = -1;
    private v aAJ;
    private final f<?> ayE;
    private final e.a ayF;
    private int ayG;
    private com.bumptech.glide.load.d ayH;
    private List<od<File, ?>> ayI;
    private int ayJ;
    private volatile od.a<?> ayK;
    private File ayL;

    u(f<?> fVar, e.a aVar) {
        this.ayE = fVar;
        this.ayF = aVar;
    }

    @Override // com.bumptech.glide.load.engine.e
    public boolean xf() {
        List<com.bumptech.glide.load.d> xt = this.ayE.xt();
        boolean z = false;
        if (xt.isEmpty()) {
            return false;
        }
        List<Class<?>> xq = this.ayE.xq();
        if (xq.isEmpty() && File.class.equals(this.ayE.xo())) {
            return false;
        }
        while (true) {
            if (this.ayI == null || !xg()) {
                this.aAI++;
                if (this.aAI >= xq.size()) {
                    this.ayG++;
                    if (this.ayG >= xt.size()) {
                        return false;
                    }
                    this.aAI = 0;
                }
                com.bumptech.glide.load.d dVar = xt.get(this.ayG);
                Class<?> cls = xq.get(this.aAI);
                this.aAJ = new v(this.ayE.vI(), dVar, this.ayE.xn(), this.ayE.getWidth(), this.ayE.getHeight(), this.ayE.u(cls), cls, this.ayE.xm());
                this.ayL = this.ayE.xj().e(this.aAJ);
                if (this.ayL != null) {
                    this.ayH = dVar;
                    this.ayI = this.ayE.m(this.ayL);
                    this.ayJ = 0;
                }
            } else {
                this.ayK = null;
                while (!z && xg()) {
                    List<od<File, ?>> list = this.ayI;
                    int i = this.ayJ;
                    this.ayJ = i + 1;
                    this.ayK = list.get(i).b(this.ayL, this.ayE.getWidth(), this.ayE.getHeight(), this.ayE.xm());
                    if (this.ayK != null && this.ayE.s(this.ayK.aDP.wW())) {
                        this.ayK.aDP.a(this.ayE.xl(), this);
                        z = true;
                    }
                }
                return z;
            }
        }
    }

    private boolean xg() {
        return this.ayJ < this.ayI.size();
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
        this.ayF.a(this.ayH, obj, this.ayK.aDP, DataSource.RESOURCE_DISK_CACHE, this.aAJ);
    }

    @Override // def.lr.a
    public void d(@NonNull Exception exc) {
        this.ayF.a(this.aAJ, exc, this.ayK.aDP, DataSource.RESOURCE_DISK_CACHE);
    }
}
