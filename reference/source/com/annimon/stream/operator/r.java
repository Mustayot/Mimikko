package com.annimon.stream.operator;

import def.kp;
import def.kw;
import def.kx;
import java.util.Arrays;

/* compiled from: DoubleSorted.java */
/* loaded from: classes.dex */
public class r extends kw.a {
    private final kx.a aqn;
    private double[] asQ;
    private int index = 0;

    public r(kx.a aVar) {
        this.aqn = aVar;
    }

    @Override // def.kw.a
    protected void vw() {
        if (!this.isInit) {
            this.asQ = kp.b(this.aqn);
            Arrays.sort(this.asQ);
        }
        this.hasNext = this.index < this.asQ.length;
        if (this.hasNext) {
            double[] dArr = this.asQ;
            int i = this.index;
            this.index = i + 1;
            this.ast = dArr[i];
        }
    }
}
