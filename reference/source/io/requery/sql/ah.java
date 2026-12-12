package io.requery.sql;

import def.brt;
import io.requery.query.element.InsertType;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Iterator;
import java.util.Set;

/* compiled from: InsertReturningOperation.java */
/* loaded from: classes2.dex */
class ah extends as implements io.requery.query.element.l<io.requery.query.aj<io.requery.query.au>> {
    private final Set<? extends io.requery.query.l<?>> dGK;

    ah(bb bbVar, final Set<? extends io.requery.query.l<?>> set) {
        super(bbVar, new ad() { // from class: io.requery.sql.ah.1
            @Override // io.requery.sql.ad
            public void a(int i, ResultSet resultSet) throws SQLException {
            }

            @Override // io.requery.sql.ad
            public String[] aKq() {
                String[] strArr = new String[set.size()];
                Iterator it = set.iterator();
                int i = 0;
                while (it.hasNext()) {
                    strArr[i] = ((io.requery.query.l) it.next()).getName();
                    i++;
                }
                return strArr;
            }
        });
        this.dGK = set;
    }

    @Override // io.requery.query.element.l
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public io.requery.query.aj<io.requery.query.au> a(io.requery.query.element.k<io.requery.query.aj<io.requery.query.au>> kVar) {
        PreparedStatement a;
        brt brtVar = new brt(this.dJE, kVar);
        String aKZ = brtVar.aKZ();
        f aKY = brtVar.aKY();
        Set<io.requery.meta.r<?>> aIW = kVar.aIW();
        l lVar = new l(this.dJE.aJU());
        try {
            Connection connection = this.dJE.getConnection();
            bj aKi = this.dJE.aKi();
            if (kVar.aIM() == InsertType.SELECT) {
                a = connection.prepareStatement(aKZ, 2);
            } else {
                a = a(aKZ, connection);
            }
            PreparedStatement preparedStatement = a;
            a(preparedStatement, aKY);
            aKi.a(preparedStatement, aKZ, aKY);
            lVar.beforeCommit(aIW);
            int executeUpdate = preparedStatement.executeUpdate();
            aKi.a(preparedStatement, executeUpdate);
            lVar.afterCommit(aIW);
            if (this.dGK != null && !this.dGK.isEmpty() && kVar.aIM() != InsertType.SELECT) {
                return new ab(this.dJE, this.dGK, connection, preparedStatement.getGeneratedKeys(), Integer.valueOf(executeUpdate));
            }
            connection.close();
            io.requery.query.ac acVar = new io.requery.query.ac(1);
            acVar.set(0, io.requery.query.ad.mx("count"), Integer.valueOf(executeUpdate));
            return new i(acVar);
        } catch (Exception e) {
            throw bi.closing(null, e, aKZ);
        }
    }
}
