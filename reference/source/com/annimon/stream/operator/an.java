package com.annimon.stream.operator;

import def.kp;
import def.kw;
import def.kx;
import java.util.Arrays;

/* compiled from: IntSorted.java */
/* loaded from: classes.dex */
public class an extends kw.b {
    private final kx.b aqt;
    private int[] atj;
    private int index = 0;

    public an(kx.b bVar) {
        this.aqt = bVar;
    }

    @Override // def.kw.b
    protected void vw() {
        if (!this.isInit) {
            this.atj = kp.b(this.aqt);
            Arrays.sort(this.atj);
        }
        this.hasNext = this.index < this.atj.length;
        if (this.hasNext) {
            int[] iArr = this.atj;
            int i = this.index;
            this.index = i + 1;
            this.asu = iArr[i];
        }
    }
}
