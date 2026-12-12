package com.annimon.stream.operator;

import def.in;
import def.kw;
import def.kx;

/* compiled from: DoubleDropWhile.java */
/* loaded from: classes.dex */
public class c extends kw.a {
    private final kx.a aqn;
    private final in asA;

    public c(kx.a aVar, in inVar) {
        this.aqn = aVar;
        this.asA = inVar;
    }

    @Override // def.kw.a
    protected void vw() {
        if (!this.isInit) {
            do {
                boolean hasNext = this.aqn.hasNext();
                this.hasNext = hasNext;
                if (hasNext) {
                    this.ast = this.aqn.next().doubleValue();
                }
            } while (this.asA.test(this.ast));
            return;
        }
        this.hasNext = this.hasNext && this.aqn.hasNext();
        if (this.hasNext) {
            this.ast = this.aqn.next().doubleValue();
        }
    }
}
