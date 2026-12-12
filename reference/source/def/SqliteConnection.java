/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bpm
 * 原始类名 : SqliteConnection
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bpm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.sqlite.SQLiteDatabase;
import java.sql.DatabaseMetaData;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.SQLFeatureNotSupportedException;
import java.sql.Statement;

/* compiled from: SqliteConnection.java */
/* loaded from: classes3.dex */
class SqliteConnection extends BaseConnection {
    private final bpn dDO;
    private boolean dDl;
    private final SQLiteDatabase db;

    bpm(SQLiteDatabase sQLiteDatabase) {
        if (sQLiteDatabase == null) {
            throw new IllegalArgumentException("null db");
        }
        this.db = sQLiteDatabase;
        this.dDt = true;
        this.dDO = new SqliteMetaData(this);
    }

    SQLiteDatabase getDatabase() {
        return this.db;
    }

    @Override // def.bpd
    protected void aGg() {
        if (this.dDt || this.db.inTransaction()) {
            return;
        }
        this.db.beginTransactionNonExclusive();
        this.dDl = true;
    }

    @Override // def.bpd
    protected void execSQL(String str) throws SQLException {
        try {
            this.db.execSQL(str);
        } catch (android.database.SQLException e) {
            a(e);
        }
    }

    @Override // def.bpd, java.sql.Connection
    public void commit() throws SQLException {
        if (this.dDt) {
            throw new SQLException("commit called while in autoCommit mode");
        }
        if (this.db.inTransaction() && this.dDl) {
            try {
                try {
                    this.db.setTransactionSuccessful();
                } catch (IllegalStateException e) {
                    throw new SQLException(e);
                }
            } finally {
                this.db.endTransaction();
                this.dDl = false;
            }
        }
    }

    @Override // java.sql.Connection
    public Statement createStatement() throws SQLException {
        return new SqliteStatement(this);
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
        return new SqliteStatement(this);
    }

    @Override // java.sql.Connection
    public DatabaseMetaData getMetaData() throws SQLException {
        return this.dDO;
    }

    @Override // java.sql.Connection
    public boolean isClosed() throws SQLException {
        return !this.db.isOpen();
    }

    @Override // java.sql.Connection
    public boolean isReadOnly() throws SQLException {
        return this.db.isReadOnly();
    }

    @Override // java.sql.Connection
    public PreparedStatement prepareStatement(String str, int i) throws SQLException {
        return new SqlitePreparedStatement(this, str, i);
    }

    @Override // java.sql.Connection
    public PreparedStatement prepareStatement(String str, int i, int i2, int i3) throws SQLException {
        if (i2 == 1008) {
            throw new SQLFeatureNotSupportedException("CONCUR_UPDATABLE not supported");
        }
        return new SqlitePreparedStatement(this, str, 2);
    }

    @Override // java.sql.Connection
    public PreparedStatement prepareStatement(String str, String[] strArr) throws SQLException {
        if (strArr.length != 1) {
            throw new SQLFeatureNotSupportedException();
        }
        return new SqlitePreparedStatement(this, str, 1);
    }

    @Override // java.sql.Connection
    public void rollback() throws SQLException {
        if (this.dDt) {
            throw new SQLException("commit called while in autoCommit mode");
        }
        this.db.endTransaction();
    }
}
