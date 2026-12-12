/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.boy
 * 原始类名 : SqlCipherConnection
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/boy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.sql.DatabaseMetaData;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.SQLFeatureNotSupportedException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.sql.Statement;
import net.sqlcipher.database.SQLiteConstraintException;
import net.sqlcipher.database.SQLiteDatabase;
import net.sqlcipher.database.SQLiteException;

/* compiled from: SqlCipherConnection.java */
/* loaded from: classes3.dex */
class SqlCipherConnection extends BaseConnection {
    private final SQLiteDatabase dDj;
    private final bpa dDk;
    private boolean dDl;

    boy(SQLiteDatabase sQLiteDatabase) {
        if (sQLiteDatabase == null) {
            throw new IllegalArgumentException("null db");
        }
        this.dDj = sQLiteDatabase;
        this.dDt = true;
        this.dDk = new SqlCipherMetaData(this);
    }

    static void a(SQLiteException sQLiteException) throws SQLException {
        if (sQLiteException instanceof SQLiteConstraintException) {
            throw new SQLIntegrityConstraintViolationException((Throwable) sQLiteException);
        }
        throw new SQLException((Throwable) sQLiteException);
    }

    SQLiteDatabase aGf() {
        return this.dDj;
    }

    @Override // def.bpd
    protected void aGg() {
        if (this.dDt || this.dDj.inTransaction()) {
            return;
        }
        this.dDj.beginTransaction();
        this.dDl = true;
    }

    @Override // def.bpd
    protected void execSQL(String str) throws SQLException {
        try {
            this.dDj.execSQL(str);
        } catch (SQLiteException e) {
            a(e);
        }
    }

    @Override // def.bpd, java.sql.Connection
    public void commit() throws SQLException {
        if (this.dDt) {
            throw new SQLException("commit called while in autoCommit mode");
        }
        if (this.dDj.inTransaction() && this.dDl) {
            try {
                try {
                    this.dDj.setTransactionSuccessful();
                } catch (IllegalStateException e) {
                    throw new SQLException(e);
                }
            } finally {
                this.dDj.endTransaction();
                this.dDl = false;
            }
        }
    }

    @Override // java.sql.Connection
    public Statement createStatement() throws SQLException {
        return new SqlCipherStatement(this);
    }

    @Override // def.bpd, java.sql.Connection
    public Statement createStatement(int i, int i2) throws SQLException {
        return createStatement(i, i2, 1);
    }

    @Override // java.sql.Connection
    public Statement createStatement(int i, int i2, int i3) throws SQLException {
        if (i2 == 1008) {
            throw new SQLFeatureNotSupportedException("CONCUR_UPDATABLE not supported");
        }
        return new SqlCipherStatement(this);
    }

    @Override // java.sql.Connection
    public DatabaseMetaData getMetaData() throws SQLException {
        return this.dDk;
    }

    @Override // java.sql.Connection
    public boolean isClosed() throws SQLException {
        return !this.dDj.isOpen();
    }

    @Override // java.sql.Connection
    public boolean isReadOnly() throws SQLException {
        return this.dDj.isReadOnly();
    }

    @Override // java.sql.Connection
    public PreparedStatement prepareStatement(String str, int i) throws SQLException {
        return new SqlCipherPreparedStatement(this, str, i);
    }

    @Override // java.sql.Connection
    public PreparedStatement prepareStatement(String str, int i, int i2, int i3) throws SQLException {
        return new SqlCipherPreparedStatement(this, str, 2);
    }

    @Override // java.sql.Connection
    public PreparedStatement prepareStatement(String str, String[] strArr) throws SQLException {
        return new SqlCipherPreparedStatement(this, str, 1);
    }

    @Override // java.sql.Connection
    public void rollback() throws SQLException {
        if (this.dDt) {
            throw new SQLException("commit called while in autoCommit mode");
        }
        this.dDj.endTransaction();
    }
}
