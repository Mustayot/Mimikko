package com.annimon.stream.operator;

import def.jj;
import def.kw;
import def.kx;

/* compiled from: LongDropWhile.java */
/* loaded from: classes.dex */
public class as extends kw.c {
    private final kx.c aqx;
    private final jj ato;

    public as(kx.c cVar, jj jjVar) {
        this.aqx = cVar;
        this.ato = jjVar;
    }

    @Override // def.kw.c
    protected void vw() {
        if (!this.isInit) {
            do {
                boolean hasNext = this.aqx.hasNext();
                this.hasNext = hasNext;
                if (hasNext) {
                    this.asv = this.aqx.next().longValue();
                }
            } while (this.ato.test(this.asv));
            return;
        }
        this.hasNext = this.hasNext && this.aqx.hasNext();
        if (this.hasNext) {
            this.asv = this.aqx.next().longValue();
        }
    }
}
