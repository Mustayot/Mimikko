package com.annimon.stream.operator;

import def.jj;
import def.kw;
import def.kx;

/* compiled from: LongTakeUntil.java */
/* loaded from: classes.dex */
public class bj extends kw.c {
    private final kx.c aqx;
    private final jj atD;

    public bj(kx.c cVar, jj jjVar) {
        this.aqx = cVar;
        this.atD = jjVar;
    }

    @Override // def.kw.c
    protected void vw() {
        this.hasNext = this.aqx.hasNext() && !(this.isInit && this.atD.test(this.asv));
        if (this.hasNext) {
            this.asv = this.aqx.next().longValue();
        }
    }
}
