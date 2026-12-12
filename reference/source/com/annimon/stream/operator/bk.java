package com.annimon.stream.operator;

import def.jj;
import def.kw;
import def.kx;

/* compiled from: LongTakeWhile.java */
/* loaded from: classes.dex */
public class bk extends kw.c {
    private final kx.c aqx;
    private final jj ato;

    public bk(kx.c cVar, jj jjVar) {
        this.aqx = cVar;
        this.ato = jjVar;
    }

    @Override // def.kw.c
    protected void vw() {
        boolean z;
        if (this.aqx.hasNext()) {
            jj jjVar = this.ato;
            long longValue = this.aqx.next().longValue();
            this.asv = longValue;
            if (jjVar.test(longValue)) {
                z = true;
                this.hasNext = z;
            }
        }
        z = false;
        this.hasNext = z;
    }
}
