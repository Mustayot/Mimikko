package com.annimon.stream.operator;

import def.jb;
import def.kw;
import def.kx;

/* compiled from: IntDropWhile.java */
/* loaded from: classes.dex */
public class x extends kw.b {
    private final kx.b aqt;
    private final jb asX;

    public x(kx.b bVar, jb jbVar) {
        this.aqt = bVar;
        this.asX = jbVar;
    }

    @Override // def.kw.b
    protected void vw() {
        if (!this.isInit) {
            do {
                boolean hasNext = this.aqt.hasNext();
                this.hasNext = hasNext;
                if (hasNext) {
                    this.asu = this.aqt.next().intValue();
                }
            } while (this.asX.test(this.asu));
            return;
        }
        this.hasNext = this.hasNext && this.aqt.hasNext();
        if (this.hasNext) {
            this.asu = this.aqt.next().intValue();
        }
    }
}
