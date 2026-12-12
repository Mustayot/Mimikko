package io.requery.sql;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Set;

/* compiled from: EntityResultReader.java */
/* loaded from: classes2.dex */
class v<E extends S, S> implements ay<E> {
    private final u<E, S> dHI;
    private final io.requery.meta.a[] dHb;

    v(u<E, S> uVar, io.requery.meta.a[] aVarArr) {
        this.dHI = uVar;
        this.dHb = aVarArr;
    }

    @Override // io.requery.sql.ay
    public E a(ResultSet resultSet, Set<? extends io.requery.query.l<?>> set) throws SQLException {
        return this.dHI.a((u<E, S>) null, resultSet, this.dHb);
    }
}
