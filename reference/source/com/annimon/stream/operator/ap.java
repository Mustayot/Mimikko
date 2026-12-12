package com.annimon.stream.operator;

import def.jb;
import def.kw;
import def.kx;

/* compiled from: IntTakeWhile.java */
/* loaded from: classes.dex */
public class ap extends kw.b {
    private final kx.b aqt;
    private final jb asX;

    public ap(kx.b bVar, jb jbVar) {
        this.aqt = bVar;
        this.asX = jbVar;
    }

    @Override // def.kw.b
    protected void vw() {
        boolean z;
        if (this.aqt.hasNext()) {
            jb jbVar = this.asX;
            int intValue = this.aqt.next().intValue();
            this.asu = intValue;
            if (jbVar.test(intValue)) {
                z = true;
                this.hasNext = z;
            }
        }
        z = false;
        this.hasNext = z;
    }
}
