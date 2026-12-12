package io.requery.sql;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Set;

/* compiled from: TupleResultReader.java */
/* loaded from: classes2.dex */
class bp implements ay<io.requery.query.au> {
    private final bb dJE;

    bp(bb bbVar) {
        this.dJE = (bb) io.requery.util.i.cO(bbVar);
    }

    @Override // io.requery.sql.ay
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public io.requery.query.au a(ResultSet resultSet, Set<? extends io.requery.query.l<?>> set) throws SQLException {
        io.requery.query.ac acVar = new io.requery.query.ac(set.size());
        ak aJJ = this.dJE.aJJ();
        int i = 1;
        for (io.requery.query.l<?> lVar : set) {
            acVar.set(i - 1, lVar, aJJ.a(lVar, resultSet, i));
            i++;
        }
        return acVar;
    }
}
