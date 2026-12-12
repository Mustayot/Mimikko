package io.requery.sql;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Set;

/* compiled from: GeneratedKeyResult.java */
/* loaded from: classes2.dex */
class ab extends io.requery.query.d<io.requery.query.au> {
    private final Set<? extends io.requery.query.l<?>> dGK;
    private final Connection dIb;
    private final ay<io.requery.query.au> dJh;
    private final ResultSet dJi;

    ab(bb bbVar, Set<? extends io.requery.query.l<?>> set, Connection connection, ResultSet resultSet, Integer num) {
        super(num);
        this.dJi = resultSet;
        this.dIb = connection;
        this.dGK = set;
        this.dJh = new bp(bbVar);
    }

    @Override // io.requery.query.d, io.requery.query.aj
    public io.requery.util.d<io.requery.query.au> cl(int i, int i2) {
        return new az(this.dJh, this.dJi, this.dGK, true, true);
    }

    @Override // io.requery.query.d, io.requery.query.aj, java.lang.AutoCloseable
    public void close() {
        super.close();
        try {
            this.dIb.close();
        } catch (SQLException unused) {
        }
    }
}
