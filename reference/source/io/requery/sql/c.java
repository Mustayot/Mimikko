package io.requery.sql;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/* compiled from: BaseType.java */
/* loaded from: classes2.dex */
public abstract class c<T> implements z<T> {
    private final Class<T> dEX;
    private final int dHC;

    @Override // io.requery.sql.z
    public boolean aJA() {
        return false;
    }

    @Override // io.requery.sql.z
    public Integer aJB() {
        return null;
    }

    @Override // io.requery.sql.z
    public abstract Object aJC();

    @Override // io.requery.sql.z
    public String aJD() {
        return null;
    }

    protected c(Class<T> cls, int i) {
        this.dEX = cls;
        this.dHC = i;
    }

    @Override // io.requery.sql.z
    public T a(ResultSet resultSet, int i) throws SQLException {
        T cast = this.dEX.cast(resultSet.getObject(i));
        if (resultSet.wasNull()) {
            return null;
        }
        return cast;
    }

    @Override // io.requery.sql.z
    public void a(PreparedStatement preparedStatement, int i, T t) throws SQLException {
        if (t == null) {
            preparedStatement.setNull(i, this.dHC);
        } else {
            preparedStatement.setObject(i, t, this.dHC);
        }
    }

    @Override // io.requery.sql.z
    public int aJz() {
        return this.dHC;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof z)) {
            return false;
        }
        z zVar = (z) obj;
        return io.requery.util.i.equals(aJC(), zVar.aJC()) && aJz() == zVar.aJz() && aJA() == zVar.aJA() && io.requery.util.i.equals(aJD(), zVar.aJD()) && io.requery.util.i.equals(aJB(), zVar.aJB());
    }

    public int hashCode() {
        return io.requery.util.i.hash(aJC(), Integer.valueOf(aJz()), aJB(), aJD());
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(aJC());
        if (aJA()) {
            sb.append("(");
            sb.append(aJB());
            sb.append(")");
        }
        if (aJD() != null) {
            sb.append(" ");
            sb.append(aJD());
        }
        return sb.toString();
    }
}
