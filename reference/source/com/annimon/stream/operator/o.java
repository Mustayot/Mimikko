package com.annimon.stream.operator;

import def.ik;
import def.kw;
import def.kx;

/* compiled from: DoubleScan.java */
/* loaded from: classes.dex */
public class o extends kw.a {
    private final kx.a aqn;
    private final ik asN;

    public o(kx.a aVar, ik ikVar) {
        this.aqn = aVar;
        this.asN = ikVar;
    }

    @Override // def.kw.a
    protected void vw() {
        this.hasNext = this.aqn.hasNext();
        if (this.hasNext) {
            double nextDouble = this.aqn.nextDouble();
            if (this.isInit) {
                this.ast = this.asN.applyAsDouble(this.ast, nextDouble);
            } else {
                this.ast = nextDouble;
            }
        }
    }
}
