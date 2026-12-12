package com.annimon.stream.operator;

import def.jg;
import def.kw;
import def.kx;

/* compiled from: LongScanIdentity.java */
/* loaded from: classes.dex */
public class bg extends kw.c {
    private final kx.c aqx;
    private final jg atA;
    private final long atB;

    public bg(kx.c cVar, long j, jg jgVar) {
        this.aqx = cVar;
        this.atB = j;
        this.atA = jgVar;
    }

    @Override // def.kw.c
    protected void vw() {
        if (!this.isInit) {
            this.hasNext = true;
            this.asv = this.atB;
            return;
        }
        this.hasNext = this.aqx.hasNext();
        if (this.hasNext) {
            this.asv = this.atA.applyAsLong(this.asv, this.aqx.next().longValue());
        }
    }
}
