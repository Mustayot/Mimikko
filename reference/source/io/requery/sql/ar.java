package io.requery.sql;

import java.sql.Connection;
import java.sql.SQLException;
import javax.sql.ConnectionPoolDataSource;

/* compiled from: PooledConnectionProvider.java */
/* loaded from: classes2.dex */
class ar implements p {
    private final ConnectionPoolDataSource dJD;

    ar(ConnectionPoolDataSource connectionPoolDataSource) {
        this.dJD = (ConnectionPoolDataSource) io.requery.util.i.cO(connectionPoolDataSource);
    }

    @Override // io.requery.sql.p
    public Connection getConnection() throws SQLException {
        return this.dJD.getPooledConnection().getConnection();
    }
}
