package io.requery.query.element;

import java.util.Set;

/* compiled from: BaseLogicalElement.java */
/* loaded from: classes2.dex */
abstract class a<E extends S, S> implements io.requery.query.c<S>, i {
    private final Set<E> dGl;
    private final LogicalOperator dGm;
    private final io.requery.query.f<?, ?> dGn;

    abstract E a(Set<E> set, io.requery.query.f<?, ?> fVar, LogicalOperator logicalOperator);

    a(Set<E> set, io.requery.query.f<?, ?> fVar, LogicalOperator logicalOperator) {
        this.dGl = set;
        this.dGn = fVar;
        this.dGm = logicalOperator;
    }

    @Override // io.requery.query.c
    public <V> S a(io.requery.query.f<V, ?> fVar) {
        E a = a(this.dGl, fVar, LogicalOperator.AND);
        this.dGl.add(a);
        return a;
    }

    @Override // io.requery.query.c
    public <V> S b(io.requery.query.f<V, ?> fVar) {
        E a = a(this.dGl, fVar, LogicalOperator.OR);
        this.dGl.add(a);
        return a;
    }

    @Override // io.requery.query.ae
    public S aIh() {
        E a = a(this.dGl, this.dGn, LogicalOperator.NOT);
        this.dGl.add(a);
        return a;
    }

    @Override // io.requery.query.element.i
    public io.requery.query.f<?, ?> aIt() {
        return this.dGn;
    }

    @Override // io.requery.query.element.i
    public LogicalOperator aIu() {
        return this.dGm;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return io.requery.util.i.equals(this.dGm, aVar.dGm) && io.requery.util.i.equals(this.dGn, aVar.dGn);
    }

    public int hashCode() {
        return io.requery.util.i.hash(this.dGm, this.dGn);
    }
}
