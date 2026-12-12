package io.requery.sql;

import java.sql.ResultSet;
import java.sql.SQLException;

/* compiled from: BasicType.java */
/* loaded from: classes2.dex */
public abstract class d<T> extends c<T> {
    private final boolean dHD;

    @Override // io.requery.sql.c, io.requery.sql.z
    /* renamed from: aJE, reason: merged with bridge method [inline-methods] */
    public abstract Keyword aJC();

    public abstract T b(ResultSet resultSet, int i) throws SQLException;

    protected d(Class<T> cls, int i) {
        super(cls, i);
        this.dHD = !cls.isPrimitive();
    }

    @Override // io.requery.sql.c, io.requery.sql.z
    public T a(ResultSet resultSet, int i) throws SQLException {
        T b = b(resultSet, i);
        if (this.dHD && resultSet.wasNull()) {
            return null;
        }
        return b;
    }
}
