package io.requery.sql;

import def.brt;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

/* compiled from: EntityUpdateOperation.java */
/* loaded from: classes2.dex */
abstract class y extends br {
    public abstract int a(PreparedStatement preparedStatement) throws SQLException;

    y(bb bbVar, ad adVar) {
        super(bbVar, adVar);
    }

    @Override // io.requery.sql.br, io.requery.query.element.l
    /* renamed from: c */
    public io.requery.query.an<Integer> a(final io.requery.query.element.k<io.requery.query.an<Integer>> kVar) {
        return new io.requery.query.e<Integer>(this.dJE.aJW()) { // from class: io.requery.sql.y.1
            /* JADX WARN: Removed duplicated region for block: B:24:0x0065  */
            /* JADX WARN: Removed duplicated region for block: B:34:? A[Catch: all -> 0x0074, Throwable -> 0x0076, SYNTHETIC, TRY_LEAVE, TryCatch #5 {, blocks: (B:6:0x0028, B:10:0x004d, B:25:0x0070, B:32:0x006c, B:26:0x0073), top: B:5:0x0028, outer: #2 }] */
            @Override // io.requery.query.e
            /* renamed from: aKn, reason: merged with bridge method [inline-methods] */
            /*
                Code decompiled incorrectly, please refer to instructions dump.
            */
            public Integer aHK() {
                Throwable th;
                String aKZ = new brt(y.this.dJE, kVar, new av(y.this.dJE.aKg()), null, false).aKZ();
                try {
                    Connection connection = y.this.dJE.getConnection();
                    try {
                        bj aKi = y.this.dJE.aKi();
                        PreparedStatement a = y.this.a(aKZ, connection);
                        try {
                            y.this.a(a);
                            aKi.a(a, aKZ, null);
                            int executeUpdate = a.executeUpdate();
                            aKi.a(a, executeUpdate);
                            y.this.a(0, a);
                            if (a != null) {
                                a.close();
                            }
                            if (connection != null) {
                                connection.close();
                            }
                            return Integer.valueOf(executeUpdate);
                        } catch (Throwable th2) {
                            th = th2;
                            th = null;
                            if (a != null) {
                            }
                        }
                    } finally {
                    }
                } catch (SQLException e) {
                    throw new bi(e, aKZ);
                }
            }
        };
    }
}
