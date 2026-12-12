package com.annimon.stream.operator;

import def.ix;
import def.ks;
import def.ku;

/* compiled from: ObjDropWhileIndexed.java */
/* loaded from: classes.dex */
public class br<T> extends ku<T> {
    private final ks<? extends T> atL;
    private final ix<? super T> atM;

    public br(ks<? extends T> ksVar, ix<? super T> ixVar) {
        this.atL = ksVar;
        this.atM = ixVar;
    }

    @Override // def.ku
    protected void vw() {
        int index;
        if (!this.isInit) {
            do {
                boolean hasNext = this.atL.hasNext();
                this.hasNext = hasNext;
                if (hasNext) {
                    index = this.atL.getIndex();
                    this.next = this.atL.next();
                }
            } while (this.atM.e(index, this.next));
            return;
        }
        this.hasNext = this.hasNext && this.atL.hasNext();
        if (this.hasNext) {
            this.next = this.atL.next();
        }
    }
}
