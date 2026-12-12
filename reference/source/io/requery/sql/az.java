package io.requery.sql;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.SQLFeatureNotSupportedException;
import java.sql.Statement;
import java.sql.Wrapper;
import java.util.NoSuchElementException;
import java.util.Set;

/* compiled from: ResultSetIterator.java */
/* loaded from: classes2.dex */
public class az<E> implements io.requery.util.d<E>, io.requery.util.h<E>, Wrapper {
    private boolean closed;
    private final Set<? extends io.requery.query.l<?>> dGK;
    private final boolean dJT;
    private final boolean dJU;
    private boolean dJV;
    private final ay<E> dJh;
    private final ResultSet dJi;
    private int position;

    az(ay<E> ayVar, ResultSet resultSet, Set<? extends io.requery.query.l<?>> set, boolean z, boolean z2) {
        this.dJh = (ay) io.requery.util.i.cO(ayVar);
        this.dJi = (ResultSet) io.requery.util.i.cO(resultSet);
        this.dGK = set;
        this.dJT = z;
        this.dJU = z2;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        if (this.closed) {
            return false;
        }
        if (this.dJV) {
            return true;
        }
        try {
            if (this.dJi.next()) {
                this.dJV = true;
                return true;
            }
            close();
            return false;
        } catch (SQLException unused) {
            return false;
        }
    }

    @Override // java.util.Iterator
    public E next() {
        if (this.closed) {
            throw new IllegalStateException();
        }
        try {
            if (!this.dJV && !this.dJi.next()) {
                this.dJV = false;
                close();
                throw new NoSuchElementException();
            }
            E a = this.dJh.a(this.dJi, this.dGK);
            this.position++;
            this.dJV = false;
            return a;
        } catch (SQLException e) {
            NoSuchElementException noSuchElementException = new NoSuchElementException();
            noSuchElementException.initCause(e);
            throw noSuchElementException;
        }
    }

    @Override // io.requery.util.h
    public E get(int i) {
        if (i < 0) {
            throw new IndexOutOfBoundsException();
        }
        try {
            if (this.dJi.absolute(i + 1)) {
                this.position = i;
                if (this.dJi.rowDeleted()) {
                    return null;
                }
                return this.dJh.a(this.dJi, this.dGK);
            }
            throw new UnsupportedOperationException();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    @Override // io.requery.util.h
    public int position() {
        return this.position;
    }

    @Override // java.util.Iterator
    public void remove() {
        try {
            if (this.dJi.isBeforeFirst()) {
                throw new IllegalStateException();
            }
            if (this.dJi.getConcurrency() == 1008) {
                this.dJi.deleteRow();
                return;
            }
            throw new UnsupportedOperationException();
        } catch (SQLFeatureNotSupportedException e) {
            throw new UnsupportedOperationException(e);
        } catch (SQLException e2) {
            throw new RuntimeException(e2);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x001b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // io.requery.util.d, java.lang.AutoCloseable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void close() {
        Statement statement;
        synchronized (this.dJi) {
            if (!this.closed) {
                Connection connection = null;
                if (this.dJT) {
                    try {
                        statement = this.dJi.getStatement();
                    } catch (SQLException unused) {
                    }
                    a(this.dJi);
                    if (statement != null) {
                        try {
                            connection = statement.getConnection();
                        } catch (SQLException unused2) {
                        }
                        a(statement);
                        if (this.dJU) {
                            a(connection);
                        }
                    }
                    this.closed = true;
                }
                statement = null;
                a(this.dJi);
                if (statement != null) {
                }
                this.closed = true;
            }
        }
    }

    private static void a(AutoCloseable autoCloseable) {
        if (autoCloseable != null) {
            try {
                autoCloseable.close();
            } catch (Exception unused) {
            }
        }
    }

    @Override // java.sql.Wrapper
    public <T> T unwrap(Class<T> cls) throws SQLException {
        return (T) this.dJi.unwrap(cls);
    }

    @Override // java.sql.Wrapper
    public boolean isWrapperFor(Class<?> cls) throws SQLException {
        return this.dJi.isWrapperFor(cls);
    }

    public boolean equals(Object obj) {
        return (obj instanceof az) && ((az) obj).dJi == this.dJi;
    }

    public int hashCode() {
        return io.requery.util.i.hash(this.dJi);
    }
}
