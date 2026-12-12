package io.requery.sql;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

/* compiled from: StatementCachingConnection.java */
/* loaded from: classes2.dex */
class bg extends o {
    private final at dIt;

    bg(at atVar, Connection connection) {
        super(connection);
        this.dIt = atVar;
    }

    @Override // io.requery.sql.o, java.sql.Connection
    public PreparedStatement prepareStatement(String str, int i, int i2) throws SQLException {
        return prepareStatement(str, i, i2, getHoldability());
    }

    @Override // io.requery.sql.o, java.sql.Connection
    public PreparedStatement prepareStatement(String str, int i, int i2, int i3) throws SQLException {
        PreparedStatement mC = this.dIt.mC(str);
        if (mC != null && mC.getResultSetType() == i && mC.getResultSetConcurrency() == i2 && mC.getResultSetHoldability() == i3) {
            return mC;
        }
        return this.dIt.a(str, super.prepareStatement(str, i, i2, i3));
    }
}
