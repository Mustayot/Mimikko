package com.annimon.stream.operator;

import def.id;
import def.kv;
import java.util.Iterator;

/* compiled from: ObjZip.java */
/* loaded from: classes.dex */
public class cq<F, S, R> extends kv<R> {
    private final Iterator<? extends F> atH;
    private final Iterator<? extends S> atI;
    private final id<? super F, ? super S, ? extends R> aui;

    public cq(Iterator<? extends F> it, Iterator<? extends S> it2, id<? super F, ? super S, ? extends R> idVar) {
        this.atH = it;
        this.atI = it2;
        this.aui = idVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.atH.hasNext() && this.atI.hasNext();
    }

    @Override // def.kv
    public R vx() {
        return this.aui.apply(this.atH.next(), this.atI.next());
    }
}
