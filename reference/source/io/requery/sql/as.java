package io.requery.sql;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

/* compiled from: PreparedQueryOperation.java */
/* loaded from: classes2.dex */
abstract class as {
    final bb dJE;
    private final ad dJF;
    private final io.requery.meta.f model;

    as(bb bbVar, ad adVar) {
        this.dJE = bbVar;
        this.dJF = adVar;
        this.model = bbVar.aJK();
    }

    PreparedStatement a(String str, Connection connection) throws SQLException {
        if (this.dJF != null) {
            if (this.dJE.aJL().aKA()) {
                return connection.prepareStatement(str, this.dJF.aKq());
            }
            return connection.prepareStatement(str, 1);
        }
        return connection.prepareStatement(str, 2);
    }

    void a(PreparedStatement preparedStatement, f fVar) throws SQLException {
        io.requery.meta.a aHf;
        int i = 0;
        while (i < fVar.count()) {
            io.requery.query.l<?> qK = fVar.qK(i);
            Object valueAt = fVar.valueAt(i);
            if (qK instanceof io.requery.meta.a) {
                io.requery.meta.a aVar = (io.requery.meta.a) qK;
                if (aVar.aGO()) {
                    valueAt = a.a(valueAt, aVar);
                }
            }
            Class<?> cls = valueAt == null ? null : valueAt.getClass();
            if (cls != null && this.model.aq(cls) && (aHf = this.model.ap(cls).aHf()) != null) {
                valueAt = aHf.aGJ().get(valueAt);
                qK = (io.requery.query.l) aHf;
            }
            i++;
            this.dJE.aJJ().a(qK, preparedStatement, i, valueAt);
        }
    }

    void a(int i, Statement statement) throws SQLException {
        if (this.dJF != null) {
            ResultSet generatedKeys = statement.getGeneratedKeys();
            Throwable th = null;
            try {
                this.dJF.a(i, generatedKeys);
                if (generatedKeys != null) {
                    generatedKeys.close();
                }
            } catch (Throwable th2) {
                if (generatedKeys != null) {
                    if (0 != 0) {
                        try {
                            generatedKeys.close();
                        } catch (Throwable th3) {
                            th.addSuppressed(th3);
                        }
                    } else {
                        generatedKeys.close();
                    }
                }
                throw th2;
            }
        }
    }
}
