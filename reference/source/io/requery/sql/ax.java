package io.requery.sql;

import def.btu;
import io.requery.query.element.QueryType;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.Locale;
import java.util.Set;

/* compiled from: RawTupleQuery.java */
/* loaded from: classes2.dex */
class ax extends as implements btu<io.requery.query.aj<io.requery.query.au>> {
    private final QueryType dGz;
    private final f dJP;
    private final String sql;

    ax(bb bbVar, String str, Object[] objArr) {
        super(bbVar, null);
        ap aKw = new ap(str, objArr).aKw();
        this.sql = aKw.aKv();
        this.dGz = mE(str);
        this.dJP = new f(aKw.aKu());
    }

    private static QueryType mE(String str) {
        int indexOf = str.indexOf(" ");
        if (indexOf < 0) {
            throw new IllegalArgumentException("Invalid query " + str);
        }
        try {
            return QueryType.valueOf(str.substring(0, indexOf).trim().toUpperCase(Locale.ROOT));
        } catch (IllegalArgumentException unused) {
            return QueryType.SELECT;
        }
    }

    @Override // def.btu
    /* renamed from: aKO, reason: merged with bridge method [inline-methods] */
    public io.requery.query.aj<io.requery.query.au> get() {
        PreparedStatement preparedStatement;
        Exception e;
        try {
            Connection connection = this.dJE.getConnection();
            preparedStatement = a(this.sql, connection);
            try {
                a(preparedStatement, this.dJP);
                switch (this.dGz) {
                    case INSERT:
                    case UPDATE:
                    case UPSERT:
                    case DELETE:
                    case TRUNCATE:
                    case MERGE:
                        bj aKi = this.dJE.aKi();
                        aKi.a(preparedStatement, this.sql, this.dJP);
                        int executeUpdate = preparedStatement.executeUpdate();
                        aKi.a(preparedStatement, executeUpdate);
                        io.requery.query.ac acVar = new io.requery.query.ac(1);
                        acVar.set(0, io.requery.query.ad.mx("count"), Integer.valueOf(executeUpdate));
                        try {
                            preparedStatement.close();
                            return new i(acVar);
                        } finally {
                            try {
                                connection.close();
                            } catch (Exception unused) {
                            }
                        }
                    default:
                        return new a(preparedStatement);
                }
            } catch (Exception e2) {
                e = e2;
            }
            e = e2;
        } catch (Exception e3) {
            preparedStatement = null;
            e = e3;
        }
        throw bi.closing(preparedStatement, e, this.sql);
    }

    /* compiled from: RawTupleQuery.java */
    private class a extends io.requery.query.d<io.requery.query.au> implements ay<io.requery.query.au> {
        private io.requery.query.l[] dHa;
        private final PreparedStatement dJI;

        private a(PreparedStatement preparedStatement) {
            this.dJI = preparedStatement;
        }

        @Override // io.requery.sql.ay
        /* renamed from: b, reason: merged with bridge method [inline-methods] */
        public io.requery.query.au a(ResultSet resultSet, Set<? extends io.requery.query.l<?>> set) throws SQLException {
            ak aJJ = ax.this.dJE.aJJ();
            io.requery.query.ac acVar = new io.requery.query.ac(this.dHa.length);
            int i = 0;
            while (i < acVar.count()) {
                int i2 = i + 1;
                acVar.set(i, this.dHa[i], aJJ.a(this.dHa[i], resultSet, i2));
                i = i2;
            }
            return acVar;
        }

        @Override // io.requery.query.d, io.requery.query.aj
        public io.requery.util.d<io.requery.query.au> cl(int i, int i2) {
            try {
                bj aKi = ax.this.dJE.aKi();
                aKi.b(this.dJI, ax.this.sql, ax.this.dJP);
                ResultSet executeQuery = this.dJI.executeQuery();
                aKi.a(this.dJI);
                ResultSetMetaData metaData = executeQuery.getMetaData();
                int columnCount = metaData.getColumnCount();
                this.dHa = new io.requery.query.l[columnCount];
                ak aJJ = ax.this.dJE.aJJ();
                az azVar = new az(this, executeQuery, null, true, true);
                if (azVar.hasNext()) {
                    int i3 = 0;
                    while (i3 < columnCount) {
                        int i4 = i3 + 1;
                        String columnName = metaData.getColumnName(i4);
                        int columnType = metaData.getColumnType(i4);
                        if (columnType == 2) {
                            columnType = 4;
                        }
                        this.dHa[i3] = io.requery.query.ad.l(columnName, (Class) aJJ.qN(columnType));
                        i3 = i4;
                    }
                }
                return azVar;
            } catch (SQLException e) {
                throw new io.requery.w(e);
            }
        }
    }
}
