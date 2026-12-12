package io.requery.sql;

import def.btt;
import def.btu;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.Locale;

/* compiled from: RawEntityQuery.java */
/* loaded from: classes2.dex */
class aw<E extends S, S> extends as implements btu<io.requery.query.aj<E>> {
    private final io.requery.meta.r<E> dCW;
    private final u<E, S> dHI;
    private final f dJP;
    private final String sql;

    /* JADX WARN: Multi-variable type inference failed */
    aw(s<S> sVar, Class<E> cls, String str, Object[] objArr) {
        super(sVar, null);
        ap aKw = new ap(str, objArr).aKw();
        this.dCW = this.dJE.aJK().ap(cls);
        this.sql = aKw.aKv();
        this.dHI = (u<E, S>) sVar.ay(cls);
        this.dJP = new f(aKw.aKu());
    }

    @Override // def.btu
    /* renamed from: aKO, reason: merged with bridge method [inline-methods] */
    public io.requery.query.aj<E> get() {
        PreparedStatement preparedStatement;
        Exception e;
        try {
            preparedStatement = a(this.sql, this.dJE.getConnection());
        } catch (Exception e2) {
            preparedStatement = null;
            e = e2;
        }
        try {
            a(preparedStatement, this.dJP);
            return new a(preparedStatement);
        } catch (Exception e3) {
            e = e3;
            throw bi.closing(preparedStatement, e, this.sql);
        }
    }

    /* compiled from: RawEntityQuery.java */
    private class a extends io.requery.query.d<E> {
        private final PreparedStatement dJI;

        private a(PreparedStatement preparedStatement) {
            this.dJI = preparedStatement;
        }

        @Override // io.requery.query.d, io.requery.query.aj
        public io.requery.util.d<E> cl(int i, int i2) {
            try {
                bj aKi = aw.this.dJE.aKi();
                aKi.b(this.dJI, aw.this.sql, aw.this.dJP);
                ResultSet executeQuery = this.dJI.executeQuery();
                aKi.a(this.dJI);
                ResultSetMetaData metaData = executeQuery.getMetaData();
                HashMap hashMap = new HashMap();
                for (io.requery.meta.a aVar : aw.this.dCW.getAttributes()) {
                    hashMap.put(aVar.getName().toLowerCase(Locale.ROOT), aVar);
                }
                LinkedHashSet linkedHashSet = new LinkedHashSet();
                int i3 = 0;
                while (i3 < metaData.getColumnCount()) {
                    i3++;
                    io.requery.meta.a aVar2 = (io.requery.meta.a) hashMap.get(metaData.getColumnName(i3).toLowerCase(Locale.ROOT));
                    if (aVar2 != null) {
                        linkedHashSet.add(aVar2);
                    }
                }
                return new az(new v(aw.this.dHI, io.requery.sql.a.a(linkedHashSet, new btt<io.requery.meta.a<E, ?>>() { // from class: io.requery.sql.aw.a.1
                    @Override // def.btt
                    /* renamed from: p, reason: merged with bridge method [inline-methods] */
                    public boolean test(io.requery.meta.a<E, ?> aVar3) {
                        return true;
                    }
                })), executeQuery, null, true, true);
            } catch (SQLException e) {
                throw new io.requery.w(e);
            }
        }
    }
}
