package io.requery.sql;

import java.util.Iterator;

/* compiled from: CompositeEntityListener.java */
/* loaded from: classes2.dex */
class j<T> extends io.requery.proxy.k<T> {
    private boolean dHM;

    j() {
    }

    void go(boolean z) {
        this.dHM = z;
    }

    void a(T t, io.requery.proxy.i<? extends T> iVar) {
        if (this.dHM) {
            Iterator<io.requery.proxy.x<T>> it = this.dFD.iterator();
            while (it.hasNext()) {
                it.next().bB(t);
            }
        }
        if (iVar != null) {
            iVar.aHr();
        }
    }

    void b(T t, io.requery.proxy.i<? extends T> iVar) {
        if (this.dHM) {
            Iterator<io.requery.proxy.u<T>> it = this.dFG.iterator();
            while (it.hasNext()) {
                it.next().by(t);
            }
        }
        if (iVar != null) {
            iVar.aHs();
        }
    }

    void c(T t, io.requery.proxy.i<? extends T> iVar) {
        if (this.dHM) {
            Iterator<io.requery.proxy.w<T>> it = this.dFB.iterator();
            while (it.hasNext()) {
                it.next().bz(t);
            }
        }
        if (iVar != null) {
            iVar.aHt();
        }
    }

    void d(T t, io.requery.proxy.i<? extends T> iVar) {
        if (this.dHM) {
            Iterator<io.requery.proxy.s<T>> it = this.dFE.iterator();
            while (it.hasNext()) {
                it.next().bw(t);
            }
        }
        if (iVar != null) {
            iVar.aHu();
        }
    }

    void e(T t, io.requery.proxy.i<? extends T> iVar) {
        if (this.dHM) {
            Iterator<io.requery.proxy.v<T>> it = this.dFC.iterator();
            while (it.hasNext()) {
                it.next().bA(t);
            }
        }
        if (iVar != null) {
            iVar.aHv();
        }
    }

    void f(T t, io.requery.proxy.i<? extends T> iVar) {
        if (this.dHM) {
            Iterator<io.requery.proxy.r<T>> it = this.dFF.iterator();
            while (it.hasNext()) {
                it.next().bx(t);
            }
        }
        if (iVar != null) {
            iVar.aHw();
        }
    }

    void g(T t, io.requery.proxy.i<? extends T> iVar) {
        if (this.dHM) {
            Iterator<io.requery.proxy.t<T>> it = this.dFH.iterator();
            while (it.hasNext()) {
                it.next().bv(t);
            }
        }
        if (iVar != null) {
            iVar.aHx();
        }
    }
}
