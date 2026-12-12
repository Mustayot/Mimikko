package com.annimon.stream.operator;

import def.ib;
import def.is;
import def.ku;
import java.util.Iterator;

/* compiled from: ObjFlatMap.java */
/* loaded from: classes.dex */
public class bu<T, R> extends ku<R> {
    private final is<? super T, ? extends ib<? extends R>> atN;
    private Iterator<? extends R> atO;
    private ib<? extends R> atP;
    private final Iterator<? extends T> iterator;

    public bu(Iterator<? extends T> it, is<? super T, ? extends ib<? extends R>> isVar) {
        this.iterator = it;
        this.atN = isVar;
    }

    @Override // def.ku
    protected void vw() {
        if (this.atO != null && this.atO.hasNext()) {
            this.next = this.atO.next();
            this.hasNext = true;
            return;
        }
        while (this.iterator.hasNext()) {
            if (this.atO == null || !this.atO.hasNext()) {
                if (this.atP != null) {
                    this.atP.close();
                    this.atP = null;
                }
                ib<? extends R> apply = this.atN.apply(this.iterator.next());
                if (apply != null) {
                    this.atO = apply.iterator();
                    this.atP = apply;
                }
            }
            if (this.atO != null && this.atO.hasNext()) {
                this.next = this.atO.next();
                this.hasNext = true;
                return;
            }
        }
        this.hasNext = false;
        if (this.atP != null) {
            this.atP.close();
            this.atP = null;
        }
    }
}
