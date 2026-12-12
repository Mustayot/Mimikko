package com.annimon.stream.operator;

import def.jg;
import def.kw;
import def.kx;

/* compiled from: LongScan.java */
/* loaded from: classes.dex */
public class bf extends kw.c {
    private final kx.c aqx;
    private final jg atA;

    public bf(kx.c cVar, jg jgVar) {
        this.aqx = cVar;
        this.atA = jgVar;
    }

    @Override // def.kw.c
    protected void vw() {
        this.hasNext = this.aqx.hasNext();
        if (this.hasNext) {
            long nextLong = this.aqx.nextLong();
            if (this.isInit) {
                this.asv = this.atA.applyAsLong(this.asv, nextLong);
            } else {
                this.asv = nextLong;
            }
        }
    }
}
