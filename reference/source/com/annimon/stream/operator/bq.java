package com.annimon.stream.operator;

import def.jr;
import def.ku;
import java.util.Iterator;

/* compiled from: ObjDropWhile.java */
/* loaded from: classes.dex */
public class bq<T> extends ku<T> {
    private final jr<? super T> atK;
    private final Iterator<? extends T> iterator;

    public bq(Iterator<? extends T> it, jr<? super T> jrVar) {
        this.iterator = it;
        this.atK = jrVar;
    }

    @Override // def.ku
    protected void vw() {
        if (!this.isInit) {
            do {
                boolean hasNext = this.iterator.hasNext();
                this.hasNext = hasNext;
                if (hasNext) {
                    this.next = this.iterator.next();
                }
            } while (this.atK.test(this.next));
            return;
        }
        this.hasNext = this.hasNext && this.iterator.hasNext();
        if (this.hasNext) {
            this.next = this.iterator.next();
        }
    }
}
