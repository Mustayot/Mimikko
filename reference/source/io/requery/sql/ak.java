package io.requery.sql;

import def.bqo;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/* compiled from: Mapping.java */
/* loaded from: classes2.dex */
public interface ak {
    bqo.b a(bqo<?> bqoVar);

    <T> ak a(int i, z<T> zVar);

    ak a(bqo.b bVar, Class<? extends bqo> cls);

    <T> ak a(Class<? super T> cls, z<T> zVar);

    <A> A a(io.requery.query.l<A> lVar, ResultSet resultSet, int i) throws SQLException;

    <A> void a(io.requery.query.l<A> lVar, PreparedStatement preparedStatement, int i, A a) throws SQLException;

    void a(PreparedStatement preparedStatement, int i, byte b) throws SQLException;

    void a(PreparedStatement preparedStatement, int i, double d) throws SQLException;

    void a(PreparedStatement preparedStatement, int i, float f) throws SQLException;

    void a(PreparedStatement preparedStatement, int i, int i2) throws SQLException;

    void a(PreparedStatement preparedStatement, int i, long j) throws SQLException;

    void a(PreparedStatement preparedStatement, int i, short s) throws SQLException;

    void a(PreparedStatement preparedStatement, int i, boolean z) throws SQLException;

    boolean c(ResultSet resultSet, int i) throws SQLException;

    byte d(ResultSet resultSet, int i) throws SQLException;

    short e(ResultSet resultSet, int i) throws SQLException;

    int f(ResultSet resultSet, int i) throws SQLException;

    long g(ResultSet resultSet, int i) throws SQLException;

    float h(ResultSet resultSet, int i) throws SQLException;

    double i(ResultSet resultSet, int i) throws SQLException;

    z q(io.requery.meta.a<?, ?> aVar);

    Class<?> qN(int i);
}
