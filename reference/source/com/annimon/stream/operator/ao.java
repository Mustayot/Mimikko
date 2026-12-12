package com.annimon.stream.operator;

import def.jb;
import def.kw;
import def.kx;

/* compiled from: IntTakeUntil.java */
/* loaded from: classes.dex */
public class ao extends kw.b {
    private final kx.b aqt;
    private final jb atk;

    public ao(kx.b bVar, jb jbVar) {
        this.aqt = bVar;
        this.atk = jbVar;
    }

    @Override // def.kw.b
    protected void vw() {
        this.hasNext = this.aqt.hasNext() && !(this.isInit && this.atk.test(this.asu));
        if (this.hasNext) {
            this.asu = this.aqt.next().intValue();
        }
    }
}
