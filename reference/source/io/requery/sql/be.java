package io.requery.sql;

/* compiled from: SelectOperation.java */
/* loaded from: classes2.dex */
class be<E> implements io.requery.query.element.l<io.requery.query.aj<E>> {
    private final bb dJE;
    private final ay<E> dJh;

    be(bb bbVar, ay<E> ayVar) {
        this.dJE = bbVar;
        this.dJh = ayVar;
    }

    @Override // io.requery.query.element.l
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public io.requery.query.aj<E> a(io.requery.query.element.k<io.requery.query.aj<E>> kVar) {
        return new bf(this.dJE, kVar, this.dJh);
    }
}
