package com.annimon.stream.operator;

import def.jr;
import def.ku;
import java.util.Iterator;

/* compiled from: ObjTakeUntil.java */
/* loaded from: classes.dex */
public class cm<T> extends ku<T> {
    private final jr<? super T> aug;
    private final Iterator<? extends T> iterator;

    public cm(Iterator<? extends T> it, jr<? super T> jrVar) {
        this.iterator = it;
        this.aug = jrVar;
    }

    @Override // def.ku
    protected void vw() {
        this.hasNext = this.iterator.hasNext() && !(this.isInit && this.aug.test(this.next));
        if (this.hasNext) {
            this.next = this.iterator.next();
        }
    }
}
