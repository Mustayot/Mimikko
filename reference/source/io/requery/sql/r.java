package io.requery.sql;

import java.sql.Connection;
import java.sql.SQLException;
import javax.sql.DataSource;

/* compiled from: DataSourceConnectionProvider.java */
/* loaded from: classes2.dex */
class r implements p {
    private final DataSource dIj;

    r(DataSource dataSource) {
        this.dIj = (DataSource) io.requery.util.i.cO(dataSource);
    }

    @Override // io.requery.sql.p
    public Connection getConnection() throws SQLException {
        return this.dIj.getConnection();
    }
}
