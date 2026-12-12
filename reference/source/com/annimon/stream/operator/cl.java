package com.annimon.stream.operator;

import def.kp;
import def.ku;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;

/* compiled from: ObjSorted.java */
/* loaded from: classes.dex */
public class cl<T> extends ku<T> {
    private Iterator<T> auf;
    private final Comparator<? super T> comparator;
    private final Iterator<? extends T> iterator;

    public cl(Iterator<? extends T> it, Comparator<? super T> comparator) {
        this.iterator = it;
        this.comparator = comparator;
    }

    @Override // def.ku
    protected void vw() {
        if (!this.isInit) {
            List c = kp.c(this.iterator);
            Collections.sort(c, this.comparator);
            this.auf = c.iterator();
        }
        this.hasNext = this.auf.hasNext();
        if (this.hasNext) {
            this.next = this.auf.next();
        }
    }
}
