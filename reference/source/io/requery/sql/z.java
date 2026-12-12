package io.requery.sql;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.annotation.Nullable;

/* compiled from: FieldType.java */
/* loaded from: classes.dex */
public interface z<T> {
    @Nullable
    T a(ResultSet resultSet, int i) throws SQLException;

    void a(PreparedStatement preparedStatement, int i, @Nullable T t) throws SQLException;

    boolean aJA();

    @Nullable
    Integer aJB();

    Object aJC();

    @Nullable
    String aJD();

    int aJz();
}
