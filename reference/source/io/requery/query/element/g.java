package io.requery.query.element;

import io.requery.query.al;
import io.requery.query.v;
import io.requery.query.w;
import java.util.LinkedHashSet;
import java.util.Set;

/* compiled from: JoinOnElement.java */
/* loaded from: classes2.dex */
public class g<E> implements w<E> {
    private final String Dx;
    private final al<?> dGp;
    private final k<E> dGt;
    private final JoinType dGv;
    private final Set<f<E>> dGw;

    g(k<E> kVar, String str, JoinType joinType) {
        this.dGt = kVar;
        this.Dx = str;
        this.dGp = null;
        this.dGv = joinType;
        this.dGw = new LinkedHashSet();
    }

    g(k<E> kVar, al alVar, JoinType joinType) {
        this.dGt = kVar;
        this.dGp = alVar;
        this.dGv = joinType;
        this.Dx = null;
        this.dGw = new LinkedHashSet();
    }

    public String aIE() {
        return this.Dx;
    }

    public al<?> aIF() {
        return this.dGp;
    }

    public JoinType aIG() {
        return this.dGv;
    }

    public Set<f<E>> aIH() {
        return this.dGw;
    }

    @Override // io.requery.query.w
    public <V> v<E> f(io.requery.query.f<V, ?> fVar) {
        f<E> fVar2 = new f<>(this.dGt, this.dGw, fVar, null);
        this.dGw.add(fVar2);
        return fVar2;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof g)) {
            return false;
        }
        g gVar = (g) obj;
        return io.requery.util.i.equals(this.Dx, gVar.Dx) && io.requery.util.i.equals(this.dGv, gVar.dGv) && io.requery.util.i.equals(this.dGw, gVar.dGw);
    }

    public int hashCode() {
        return io.requery.util.i.hash(this.Dx, this.dGv, this.dGw);
    }
}
