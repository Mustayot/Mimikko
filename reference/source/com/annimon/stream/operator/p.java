package com.annimon.stream.operator;

import def.ik;
import def.kw;
import def.kx;

/* compiled from: DoubleScanIdentity.java */
/* loaded from: classes.dex */
public class p extends kw.a {
    private final kx.a aqn;
    private final ik asN;
    private final double asO;

    public p(kx.a aVar, double d, ik ikVar) {
        this.aqn = aVar;
        this.asO = d;
        this.asN = ikVar;
    }

    @Override // def.kw.a
    protected void vw() {
        if (!this.isInit) {
            this.hasNext = true;
            this.ast = this.asO;
            return;
        }
        this.hasNext = this.aqn.hasNext();
        if (this.hasNext) {
            this.ast = this.asN.applyAsDouble(this.ast, this.aqn.next().doubleValue());
        }
    }
}
