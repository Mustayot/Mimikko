package io.requery.sql;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Set;

/* compiled from: BuildableEntityResultReader.java */
/* loaded from: classes2.dex */
class g<E extends S, S> implements ay<E> {
    private final u<E, S> dHI;
    private io.requery.meta.a<?, ?>[] dHb;

    g(u<E, S> uVar, io.requery.meta.a<?, ?>[] aVarArr) {
        this.dHI = uVar;
        this.dHb = aVarArr;
    }

    @Override // io.requery.sql.ay
    public E a(ResultSet resultSet, Set<? extends io.requery.query.l<?>> set) throws SQLException {
        return this.dHI.a(resultSet, this.dHb);
    }
}
