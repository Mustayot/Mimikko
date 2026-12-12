package com.annimon.stream.operator;

import def.ht;
import def.is;
import def.kw;
import def.kx;
import java.util.Iterator;

/* compiled from: ObjFlatMapToLong.java */
/* loaded from: classes.dex */
public class bx<T> extends kw.c {
    private final is<? super T, ? extends ht> atN;
    private kx.c atq;
    private final Iterator<? extends T> iterator;

    public bx(Iterator<? extends T> it, is<? super T, ? extends ht> isVar) {
        this.iterator = it;
        this.atN = isVar;
    }

    @Override // def.kw.c
    protected void vw() {
        if (this.atq != null && this.atq.hasNext()) {
            this.asv = this.atq.next().longValue();
            this.hasNext = true;
            return;
        }
        while (this.iterator.hasNext()) {
            if (this.atq == null || !this.atq.hasNext()) {
                ht apply = this.atN.apply(this.iterator.next());
                if (apply != null) {
                    this.atq = apply.uB();
                }
            }
            if (this.atq != null && this.atq.hasNext()) {
                this.asv = this.atq.next().longValue();
                this.hasNext = true;
                return;
            }
        }
        this.hasNext = false;
    }
}
