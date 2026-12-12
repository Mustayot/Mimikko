package io.requery.sql;

import java.sql.Connection;
import java.sql.SQLException;

/* compiled from: UncloseableConnection.java */
/* loaded from: classes2.dex */
class bq extends o {
    @Override // io.requery.sql.o, java.sql.Connection, java.lang.AutoCloseable
    public void close() throws SQLException {
    }

    bq(Connection connection) {
        super(connection);
    }
}
