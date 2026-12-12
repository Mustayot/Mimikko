package io.requery.sql;

import def.brt;
import def.btu;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Set;

/* compiled from: SelectResult.java */
/* loaded from: classes2.dex */
class bf<E> extends io.requery.query.d<E> implements io.requery.am, io.requery.query.element.m {
    private final Set<? extends io.requery.query.l<?>> dGK;
    private final Integer dGQ;
    private final io.requery.query.element.k<?> dGt;
    private final bb dJE;
    private boolean dJU;
    private final ay<E> dJh;
    private final int dKa;
    private final int dKb;
    private String sql;

    bf(bb bbVar, io.requery.query.element.k<?> kVar, ay<E> ayVar) {
        super(kVar.aII());
        this.dGt = kVar;
        this.dJE = bbVar;
        this.dJh = ayVar;
        this.dGK = kVar.aIO();
        this.dGQ = kVar.aII();
        this.dJU = true;
        this.dKa = 1003;
        this.dKb = 1007;
    }

    private Statement gr(boolean z) throws SQLException {
        Connection connection = this.dJE.getConnection();
        this.dJU = !(connection instanceof bq);
        if (!z) {
            return connection.createStatement(this.dKa, this.dKb);
        }
        return connection.prepareStatement(this.sql, this.dKa, this.dKb);
    }

    private f cn(int i, int i2) {
        if (this.dGQ == null && i2 > 0 && i2 != Integer.MAX_VALUE) {
            this.dGt.qG(i2).qH(i);
        }
        brt brtVar = new brt(this.dJE, this.dGt);
        this.sql = brtVar.aKZ();
        return brtVar.aKY();
    }

    @Override // io.requery.query.d, io.requery.query.aj
    public io.requery.util.d<E> cl(int i, int i2) {
        Statement statement;
        f cn;
        ResultSet executeQuery;
        try {
            cn = cn(i, i2);
            statement = gr(!cn.isEmpty());
        } catch (Exception e) {
            e = e;
            statement = null;
        }
        try {
            int i3 = 0;
            statement.setFetchSize(this.dGQ == null ? 0 : this.dGQ.intValue());
            bj aKi = this.dJE.aKi();
            aKi.b(statement, this.sql, cn);
            if (cn.isEmpty()) {
                executeQuery = statement.executeQuery(this.sql);
            } else {
                PreparedStatement preparedStatement = (PreparedStatement) statement;
                ak aJJ = this.dJE.aJJ();
                while (i3 < cn.count()) {
                    io.requery.query.l<?> qK = cn.qK(i3);
                    Object valueAt = cn.valueAt(i3);
                    if (qK instanceof io.requery.meta.a) {
                        io.requery.meta.a aVar = (io.requery.meta.a) qK;
                        if (aVar.aGO() && ((aVar.aGP() || aVar.aGS()) && valueAt != null && qK.aGr().isAssignableFrom(valueAt.getClass()))) {
                            valueAt = a.a(valueAt, aVar);
                        }
                    }
                    i3++;
                    aJJ.a(qK, preparedStatement, i3, valueAt);
                }
                executeQuery = preparedStatement.executeQuery();
            }
            ResultSet resultSet = executeQuery;
            aKi.a(statement);
            return new az(this.dJh, resultSet, this.dGK, true, this.dJU);
        } catch (Exception e2) {
            e = e2;
            throw bi.closing(statement, e, this.sql);
        }
    }

    @Override // io.requery.am
    public void a(btu<io.requery.an> btuVar) {
        if (btuVar != null) {
            this.dJE.aJU().add(btuVar);
        }
    }

    @Override // io.requery.query.element.m
    public io.requery.query.element.k aIz() {
        return this.dGt;
    }
}
