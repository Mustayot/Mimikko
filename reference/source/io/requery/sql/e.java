package io.requery.sql;

import def.brt;
import java.sql.BatchUpdateException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

/* compiled from: BatchUpdateOperation.java */
/* loaded from: classes2.dex */
class e<E> extends as implements io.requery.query.element.l<int[]> {
    private final E[] atE;
    private final ao<E> dHE;
    private final boolean dHF;
    private final int length;

    e(bb bbVar, E[] eArr, int i, ao<E> aoVar, ad adVar, boolean z) {
        super(bbVar, adVar);
        this.atE = eArr;
        this.length = i;
        this.dHE = aoVar;
        this.dHF = z;
    }

    /* JADX WARN: Removed duplicated region for block: B:37:0x0076  */
    /* JADX WARN: Removed duplicated region for block: B:47:? A[Catch: all -> 0x0085, Throwable -> 0x0087, SYNTHETIC, TRY_LEAVE, TryCatch #8 {, blocks: (B:7:0x0011, B:25:0x0062, B:38:0x0081, B:45:0x007d, B:39:0x0084), top: B:6:0x0011, outer: #4 }] */
    @Override // io.requery.query.element.l
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public int[] a(io.requery.query.element.k<int[]> kVar) {
        Throwable th;
        int[] iArr = this.dHF ? null : new int[this.length];
        try {
            Connection connection = this.dJE.getConnection();
            try {
                String aKZ = new brt(this.dJE, kVar).aKZ();
                bj aKi = this.dJE.aKi();
                PreparedStatement a = a(aKZ, connection);
                for (int i = 0; i < this.length; i++) {
                    try {
                        this.dHE.a(a, this.atE[i], null);
                        if (this.dHF) {
                            a.addBatch();
                        } else {
                            aKi.a(a, aKZ);
                            iArr[i] = a.executeUpdate();
                            aKi.a(a, iArr);
                            a(i, a);
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        th = null;
                        if (a != null) {
                        }
                    }
                }
                if (this.dHF) {
                    aKi.a(a, aKZ);
                    iArr = a.executeBatch();
                    aKi.a(a, iArr);
                    a(0, a);
                }
                if (a != null) {
                    a.close();
                }
                if (connection != null) {
                    connection.close();
                }
            } finally {
            }
        } catch (BatchUpdateException e) {
            iArr = e.getUpdateCounts();
            if (iArr == null) {
                throw new io.requery.w(e);
            }
        } catch (SQLException e2) {
            throw new io.requery.w(e2);
        }
        return iArr;
    }
}
