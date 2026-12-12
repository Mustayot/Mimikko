package com.annimon.stream.operator;

import def.iy;
import def.kw;
import def.kx;

/* compiled from: IntScan.java */
/* loaded from: classes.dex */
public class ak extends kw.b {
    private final kx.b aqt;
    private final iy ati;

    public ak(kx.b bVar, iy iyVar) {
        this.aqt = bVar;
        this.ati = iyVar;
    }

    @Override // def.kw.b
    protected void vw() {
        this.hasNext = this.aqt.hasNext();
        if (this.hasNext) {
            int intValue = this.aqt.next().intValue();
            if (this.isInit) {
                this.asu = this.ati.applyAsInt(this.asu, intValue);
            } else {
                this.asu = intValue;
            }
        }
    }
}
