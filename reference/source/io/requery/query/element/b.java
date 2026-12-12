package io.requery.query.element;

import io.requery.query.al;

/* compiled from: ExistsElement.java */
/* loaded from: classes2.dex */
public class b<E> implements io.requery.query.k<E> {
    private final E dGo;
    private al<?> dGp;
    private boolean dGq;

    b(E e) {
        this.dGo = e;
    }

    @Override // io.requery.query.k
    public E c(al<?> alVar) {
        this.dGp = (al) io.requery.util.i.cO(alVar);
        return this.dGo;
    }

    @Override // io.requery.query.k
    public E d(al<?> alVar) {
        this.dGq = true;
        this.dGp = (al) io.requery.util.i.cO(alVar);
        return this.dGo;
    }

    public al<?> aIv() {
        return this.dGp;
    }

    public boolean aIw() {
        return this.dGq;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return this.dGo == bVar.dGo && this.dGq == bVar.dGq;
    }

    public int hashCode() {
        return io.requery.util.i.hash(this.dGo, Boolean.valueOf(this.dGq));
    }
}
