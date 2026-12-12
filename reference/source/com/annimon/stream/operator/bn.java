package com.annimon.stream.operator;

import def.ku;
import java.util.Iterator;

/* compiled from: ObjConcat.java */
/* loaded from: classes.dex */
public class bn<T> extends ku<T> {
    private boolean asz = true;
    private final Iterator<? extends T> atH;
    private final Iterator<? extends T> atI;

    public bn(Iterator<? extends T> it, Iterator<? extends T> it2) {
        this.atH = it;
        this.atI = it2;
    }

    @Override // def.ku
    protected void vw() {
        if (this.asz) {
            if (this.atH.hasNext()) {
                this.next = this.atH.next();
                this.hasNext = true;
                return;
            }
            this.asz = false;
        }
        if (this.atI.hasNext()) {
            this.next = this.atI.next();
            this.hasNext = true;
        } else {
            this.hasNext = false;
        }
    }
}
