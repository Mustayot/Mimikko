package com.annimon.stream.operator;

import def.iy;
import def.kw;
import def.kx;

/* compiled from: IntScanIdentity.java */
/* loaded from: classes.dex */
public class al extends kw.b {
    private final kx.b aqt;
    private final iy ati;
    private final int identity;

    public al(kx.b bVar, int i, iy iyVar) {
        this.aqt = bVar;
        this.identity = i;
        this.ati = iyVar;
    }

    @Override // def.kw.b
    protected void vw() {
        if (!this.isInit) {
            this.hasNext = true;
            this.asu = this.identity;
            return;
        }
        this.hasNext = this.aqt.hasNext();
        if (this.hasNext) {
            this.asu = this.ati.applyAsInt(this.asu, this.aqt.next().intValue());
        }
    }
}
