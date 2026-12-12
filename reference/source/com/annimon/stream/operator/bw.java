package com.annimon.stream.operator;

import def.hs;
import def.is;
import def.kw;
import def.kx;
import java.util.Iterator;

/* compiled from: ObjFlatMapToInt.java */
/* loaded from: classes.dex */
public class bw<T> extends kw.b {
    private kx.b asZ;
    private final is<? super T, ? extends hs> atN;
    private final Iterator<? extends T> iterator;

    public bw(Iterator<? extends T> it, is<? super T, ? extends hs> isVar) {
        this.iterator = it;
        this.atN = isVar;
    }

    @Override // def.kw.b
    protected void vw() {
        if (this.asZ != null && this.asZ.hasNext()) {
            this.asu = this.asZ.next().intValue();
            this.hasNext = true;
            return;
        }
        while (this.iterator.hasNext()) {
            if (this.asZ == null || !this.asZ.hasNext()) {
                hs apply = this.atN.apply(this.iterator.next());
                if (apply != null) {
                    this.asZ = apply.ur();
                }
            }
            if (this.asZ != null && this.asZ.hasNext()) {
                this.asu = this.asZ.next().intValue();
                this.hasNext = true;
                return;
            }
        }
        this.hasNext = false;
    }
}
