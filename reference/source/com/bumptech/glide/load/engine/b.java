package com.bumptech.glide.load.engine;

import android.support.annotation.NonNull;
import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.engine.e;
import def.lr;
import def.od;
import java.io.File;
import java.util.List;

/* compiled from: DataCacheGenerator.java */
/* loaded from: classes.dex */
class b implements e, lr.a<Object> {
    private final List<com.bumptech.glide.load.d> ayD;
    private final f<?> ayE;
    private final e.a ayF;
    private int ayG;
    private com.bumptech.glide.load.d ayH;
    private List<od<File, ?>> ayI;
    private int ayJ;
    private volatile od.a<?> ayK;
    private File ayL;

    b(f<?> fVar, e.a aVar) {
        this(fVar.xt(), fVar, aVar);
    }

    b(List<com.bumptech.glide.load.d> list, f<?> fVar, e.a aVar) {
        this.ayG = -1;
        this.ayD = list;
        this.ayE = fVar;
        this.ayF = aVar;
    }

    @Override // com.bumptech.glide.load.engine.e
    public boolean xf() {
        while (true) {
            boolean z = false;
            if (this.ayI == null || !xg()) {
                this.ayG++;
                if (this.ayG >= this.ayD.size()) {
                    return false;
                }
                com.bumptech.glide.load.d dVar = this.ayD.get(this.ayG);
                this.ayL = this.ayE.xj().e(new c(dVar, this.ayE.xn()));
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
        this.ayF.a(this.ayH, obj, this.ayK.aDP, DataSource.DATA_DISK_CACHE, this.ayH);
    }

    @Override // def.lr.a
    public void d(@NonNull Exception exc) {
        this.ayF.a(this.ayH, exc, this.ayK.aDP, DataSource.DATA_DISK_CACHE);
    }
}
