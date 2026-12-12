package io.requery.proxy;

import java.util.Iterator;

/* compiled from: CompositeEntityStateListener.java */
/* loaded from: classes2.dex */
class e<T> extends k<T> implements l {
    private final T entity;

    e(T t) {
        this.entity = t;
    }

    @Override // io.requery.proxy.l
    public void aHr() {
        Iterator<x<T>> it = this.dFD.iterator();
        while (it.hasNext()) {
            it.next().bB(this.entity);
        }
    }

    @Override // io.requery.proxy.l
    public void aHs() {
        Iterator<u<T>> it = this.dFG.iterator();
        while (it.hasNext()) {
            it.next().by(this.entity);
        }
    }

    @Override // io.requery.proxy.l
    public void aHt() {
        Iterator<w<T>> it = this.dFB.iterator();
        while (it.hasNext()) {
            it.next().bz(this.entity);
        }
    }

    @Override // io.requery.proxy.l
    public void aHu() {
        Iterator<s<T>> it = this.dFE.iterator();
        while (it.hasNext()) {
            it.next().bw(this.entity);
        }
    }

    @Override // io.requery.proxy.l
    public void aHv() {
        Iterator<v<T>> it = this.dFC.iterator();
        while (it.hasNext()) {
            it.next().bA(this.entity);
        }
    }

    @Override // io.requery.proxy.l
    public void aHw() {
        Iterator<r<T>> it = this.dFF.iterator();
        while (it.hasNext()) {
            it.next().bx(this.entity);
        }
    }

    @Override // io.requery.proxy.l
    public void aHx() {
        Iterator<t<T>> it = this.dFH.iterator();
        while (it.hasNext()) {
            it.next().bv(this.entity);
        }
    }
}
