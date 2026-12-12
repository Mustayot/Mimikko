package com.annimon.stream.operator;

import def.ix;
import def.ks;
import def.ku;

/* compiled from: ObjTakeWhileIndexed.java */
/* loaded from: classes.dex */
public class cp<T> extends ku<T> {
    private final ks<? extends T> atL;
    private final ix<? super T> atM;

    public cp(ks<? extends T> ksVar, ix<? super T> ixVar) {
        this.atL = ksVar;
        this.atM = ixVar;
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [T, java.lang.Object] */
    @Override // def.ku
    protected void vw() {
        boolean z;
        if (this.atL.hasNext()) {
            ix<? super T> ixVar = this.atM;
            int index = this.atL.getIndex();
            T next = this.atL.next();
            this.next = next;
            if (ixVar.e(index, next)) {
                z = true;
                this.hasNext = z;
            }
        }
        z = false;
        this.hasNext = z;
    }
}
