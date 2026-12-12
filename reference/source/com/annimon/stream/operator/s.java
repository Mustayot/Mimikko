package com.annimon.stream.operator;

import def.in;
import def.kw;
import def.kx;

/* compiled from: DoubleTakeUntil.java */
/* loaded from: classes.dex */
public class s extends kw.a {
    private final kx.a aqn;
    private final in asR;

    public s(kx.a aVar, in inVar) {
        this.aqn = aVar;
        this.asR = inVar;
    }

    @Override // def.kw.a
    protected void vw() {
        this.hasNext = this.aqn.hasNext() && !(this.isInit && this.asR.test(this.ast));
        if (this.hasNext) {
            this.ast = this.aqn.next().doubleValue();
        }
    }
}
