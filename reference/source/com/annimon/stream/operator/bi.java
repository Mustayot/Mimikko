package com.annimon.stream.operator;

import def.kp;
import def.kw;
import def.kx;
import java.util.Arrays;

/* compiled from: LongSorted.java */
/* loaded from: classes.dex */
public class bi extends kw.c {
    private final kx.c aqx;
    private long[] atC;
    private int index = 0;

    public bi(kx.c cVar) {
        this.aqx = cVar;
    }

    @Override // def.kw.c
    protected void vw() {
        if (!this.isInit) {
            this.atC = kp.b(this.aqx);
            Arrays.sort(this.atC);
        }
        this.hasNext = this.index < this.atC.length;
        if (this.hasNext) {
            long[] jArr = this.atC;
            int i = this.index;
            this.index = i + 1;
            this.asv = jArr[i];
        }
    }
}
