package com.annimon.stream.operator;

import def.hp;
import def.is;
import def.kw;
import def.kx;
import java.util.Iterator;

/* compiled from: ObjFlatMapToDouble.java */
/* loaded from: classes.dex */
public class bv<T> extends kw.a {
    private kx.a asD;
    private final is<? super T, ? extends hp> atN;
    private final Iterator<? extends T> iterator;

    public bv(Iterator<? extends T> it, is<? super T, ? extends hp> isVar) {
        this.iterator = it;
        this.atN = isVar;
    }

    @Override // def.kw.a
    protected void vw() {
        if (this.asD != null && this.asD.hasNext()) {
            this.ast = this.asD.next().doubleValue();
            this.hasNext = true;
            return;
        }
        while (this.iterator.hasNext()) {
            if (this.asD == null || !this.asD.hasNext()) {
                hp apply = this.atN.apply(this.iterator.next());
                if (apply != null) {
                    this.asD = apply.uc();
                }
            }
            if (this.asD != null && this.asD.hasNext()) {
                this.ast = this.asD.next().doubleValue();
                this.hasNext = true;
                return;
            }
        }
        this.hasNext = false;
    }
}
