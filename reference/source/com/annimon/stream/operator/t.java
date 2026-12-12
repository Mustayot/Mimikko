package com.annimon.stream.operator;

import def.in;
import def.kw;
import def.kx;

/* compiled from: DoubleTakeWhile.java */
/* loaded from: classes.dex */
public class t extends kw.a {
    private final kx.a aqn;
    private final in asA;

    public t(kx.a aVar, in inVar) {
        this.aqn = aVar;
        this.asA = inVar;
    }

    @Override // def.kw.a
    protected void vw() {
        boolean z;
        if (this.aqn.hasNext()) {
            in inVar = this.asA;
            double doubleValue = this.aqn.next().doubleValue();
            this.ast = doubleValue;
            if (inVar.test(doubleValue)) {
                z = true;
                this.hasNext = z;
            }
        }
        z = false;
        this.hasNext = z;
    }
}
