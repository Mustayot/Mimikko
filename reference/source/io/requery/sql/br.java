package io.requery.sql;

import def.brt;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

/* compiled from: UpdateOperation.java */
/* loaded from: classes2.dex */
class br extends as implements io.requery.query.element.l<io.requery.query.an<Integer>> {
    br(bb bbVar) {
        super(bbVar, null);
    }

    br(bb bbVar, ad adVar) {
        super(bbVar, adVar);
    }

    @Override // io.requery.query.element.l
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public io.requery.query.an<Integer> a(final io.requery.query.element.k<io.requery.query.an<Integer>> kVar) {
        return new io.requery.query.e<Integer>(this.dJE.aJW()) { // from class: io.requery.sql.br.1
            /* JADX WARN: Removed duplicated region for block: B:29:0x0072  */
            /* JADX WARN: Removed duplicated region for block: B:39:? A[Catch: all -> 0x0081, Throwable -> 0x0084, SYNTHETIC, TRY_LEAVE, TryCatch #1 {all -> 0x0081, blocks: (B:9:0x002b, B:13:0x0054, B:14:0x0057, B:33:0x0074, B:30:0x007d, B:37:0x0079, B:31:0x0080), top: B:8:0x002b }] */
            /* JADX WARN: Removed duplicated region for block: B:45:0x008c  */
            /* JADX WARN: Removed duplicated region for block: B:55:? A[Catch: all -> 0x009b, Throwable -> 0x009d, Merged into TryCatch #8 {all -> 0x009b, blocks: (B:7:0x0023, B:16:0x005c, B:49:0x008e, B:46:0x0097, B:53:0x0093, B:47:0x009a, B:64:0x009f), top: B:5:0x0023, outer: #3 }, SYNTHETIC, TRY_LEAVE] */
            @Override // io.requery.query.e
            /* renamed from: aKn, reason: merged with bridge method [inline-methods] */
            /*
                Code decompiled incorrectly, please refer to instructions dump.
            */
            public Integer aHK() {
                Throwable th;
                Throwable th2;
                Throwable th3;
                brt brtVar = new brt(br.this.dJE, kVar);
                String aKZ = brtVar.aKZ();
                try {
                    bo boVar = new bo(br.this.dJE.aKj(), kVar.aIW());
                    try {
                        Connection connection = br.this.dJE.getConnection();
                        try {
                            try {
                                bj aKi = br.this.dJE.aKi();
                                PreparedStatement a = br.this.a(aKZ, connection);
                                try {
                                    f aKY = brtVar.aKY();
                                    br.this.a(a, aKY);
                                    aKi.a(a, aKZ, aKY);
                                    int executeUpdate = a.executeUpdate();
                                    aKi.a(a, executeUpdate);
                                    br.this.a(0, a);
                                    if (a != null) {
                                        a.close();
                                    }
                                    boVar.commit();
                                    if (connection != null) {
                                        connection.close();
                                    }
                                    boVar.close();
                                    return Integer.valueOf(executeUpdate);
                                } catch (Throwable th4) {
                                    th = th4;
                                    th3 = null;
                                    if (a != null) {
                                    }
                                }
                            } catch (Throwable th5) {
                                th2 = th5;
                                th = null;
                                if (connection != null) {
                                    throw th2;
                                }
                                if (th == null) {
                                    connection.close();
                                    throw th2;
                                }
                                try {
                                    connection.close();
                                    throw th2;
                                } catch (Throwable th6) {
                                    th.addSuppressed(th6);
                                    throw th2;
                                }
                            }
                        } catch (Throwable th7) {
                            try {
                                throw th7;
                            } catch (Throwable th8) {
                                th = th7;
                                th2 = th8;
                                if (connection != null) {
                                }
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
