package com.annimon.stream.operator;

import def.jr;
import def.ku;
import java.util.Iterator;

/* compiled from: ObjTakeWhile.java */
/* loaded from: classes.dex */
public class co<T> extends ku<T> {
    private final jr<? super T> atK;
    private final Iterator<? extends T> iterator;

    public co(Iterator<? extends T> it, jr<? super T> jrVar) {
        this.iterator = it;
        this.atK = jrVar;
    }

    /* JADX WARN: Type inference failed for: r1v1, types: [T, java.lang.Object] */
    @Override // def.ku
    protected void vw() {
        boolean z;
        if (this.iterator.hasNext()) {
            jr<? super T> jrVar = this.atK;
            T next = this.iterator.next();
            this.next = next;
            if (jrVar.test(next)) {
                z = true;
                this.hasNext = z;
            }
        }
        z = false;
        this.hasNext = z;
    }
}
