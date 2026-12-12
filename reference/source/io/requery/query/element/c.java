package io.requery.query.element;

import def.bts;

/* compiled from: ExtendQueryOperation.java */
/* loaded from: classes2.dex */
class c<T extends S, S> implements l<S> {
    private final bts<S, T> dGr;
    private final l<S> dGs;

    c(bts<S, T> btsVar, l<S> lVar) {
        this.dGr = btsVar;
        this.dGs = lVar;
    }

    @Override // io.requery.query.element.l
    public S a(k<S> kVar) {
        return (S) this.dGr.apply(this.dGs.a(kVar));
    }
}
