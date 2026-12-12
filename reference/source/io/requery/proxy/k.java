package io.requery.proxy;

import java.util.LinkedHashSet;
import java.util.Set;

/* compiled from: EntityStateEventListeners.java */
/* loaded from: classes2.dex */
public class k<T> implements j<T> {
    protected final Set<w<T>> dFB = new LinkedHashSet();
    protected final Set<v<T>> dFC = new LinkedHashSet();
    protected final Set<x<T>> dFD = new LinkedHashSet();
    protected final Set<s<T>> dFE = new LinkedHashSet();
    protected final Set<r<T>> dFF = new LinkedHashSet();
    protected final Set<u<T>> dFG = new LinkedHashSet();
    protected final Set<t<T>> dFH = new LinkedHashSet();

    protected k() {
    }

    @Override // io.requery.proxy.j
    public void a(w<T> wVar) {
        this.dFB.add(wVar);
    }

    @Override // io.requery.proxy.j
    public void a(v<T> vVar) {
        this.dFC.add(vVar);
    }

    @Override // io.requery.proxy.j
    public void a(x<T> xVar) {
        this.dFD.add(xVar);
    }

    @Override // io.requery.proxy.j
    public void a(s<T> sVar) {
        this.dFE.add(sVar);
    }

    @Override // io.requery.proxy.j
    public void a(r<T> rVar) {
        this.dFF.add(rVar);
    }

    @Override // io.requery.proxy.j
    public void a(u<T> uVar) {
        this.dFG.add(uVar);
    }

    @Override // io.requery.proxy.j
    public void a(t<T> tVar) {
        this.dFH.add(tVar);
    }

    @Override // io.requery.proxy.j
    public void b(w<T> wVar) {
        this.dFB.remove(wVar);
    }

    @Override // io.requery.proxy.j
    public void b(v<T> vVar) {
        this.dFC.remove(vVar);
    }

    @Override // io.requery.proxy.j
    public void b(x<T> xVar) {
        this.dFD.remove(xVar);
    }

    @Override // io.requery.proxy.j
    public void b(s<T> sVar) {
        this.dFE.remove(sVar);
    }

    @Override // io.requery.proxy.j
    public void b(r<T> rVar) {
        this.dFF.remove(rVar);
    }

    @Override // io.requery.proxy.j
    public void b(u<T> uVar) {
        this.dFG.remove(uVar);
    }

    @Override // io.requery.proxy.j
    public void b(t<T> tVar) {
        this.dFH.remove(tVar);
    }
}
