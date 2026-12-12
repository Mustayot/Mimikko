package com.annimon.stream.operator;

import def.ix;
import def.ks;
import def.ku;

/* compiled from: ObjTakeUntilIndexed.java */
/* loaded from: classes.dex */
public class cn<T> extends ku<T> {
    private final ks<? extends T> atL;
    private final ix<? super T> auh;

    public cn(ks<? extends T> ksVar, ix<? super T> ixVar) {
        this.atL = ksVar;
        this.auh = ixVar;
    }

    @Override // def.ku
    protected void vw() {
        this.hasNext = this.atL.hasNext() && !(this.isInit && this.auh.e(this.atL.getIndex(), this.next));
        if (this.hasNext) {
            this.next = this.atL.next();
        }
    }
}
