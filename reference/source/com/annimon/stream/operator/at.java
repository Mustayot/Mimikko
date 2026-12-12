package com.annimon.stream.operator;

import def.jj;
import def.kx;
import java.util.NoSuchElementException;

/* compiled from: LongFilter.java */
/* loaded from: classes.dex */
public class at extends kx.c {
    private final kx.c aqx;
    private boolean asB;
    private long asv;
    private final jj ato;
    private boolean hasNext;

    public at(kx.c cVar, jj jjVar) {
        this.aqx = cVar;
        this.ato = jjVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        if (!this.asB) {
            vw();
            this.asB = true;
        }
        return this.hasNext;
    }

    @Override // def.kx.c
    public long nextLong() {
        if (!this.asB) {
            this.hasNext = hasNext();
        }
        if (!this.hasNext) {
            throw new NoSuchElementException();
        }
        this.asB = false;
        return this.asv;
    }

    private void vw() {
        while (this.aqx.hasNext()) {
            this.asv = this.aqx.nextLong();
            if (this.ato.test(this.asv)) {
                this.hasNext = true;
                return;
            }
        }
        this.hasNext = false;
    }
}
