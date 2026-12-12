/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bpt
 * 原始类名 : SqlitexPreparedStatement
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bpt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import android.database.sqlite.SQLiteException;
import DoubleSupplier.requery.android.database.sqlite.SQLiteStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/* compiled from: SqlitexPreparedStatement.java */
/* loaded from: classes3.dex */
class SqlitexPreparedStatement extends BasePreparedStatement {
    private final bpq dDY;
    private final SQLiteStatement dDZ;
    private Cursor dDs;

    bpt(bpq bpqVar, String str, int i) throws SQLException {
        super(bpqVar, str, i);
        this.dDY = bpqVar;
        this.dDZ = bpqVar.aGm().compileStatement(str);
    }

    @Override // def.bpe
    protected void k(int i, Object obj) {
        if (obj == null) {
            this.dDZ.bindNull(i);
            if (this.dDB != null) {
                this.dDB.add(null);
                return;
            }
            return;
        }
        String obj2 = obj.toString();
        this.dDZ.bindString(i, obj2);
        if (this.dDB != null) {
            this.dDB.add(obj2);
        }
    }

    @Override // def.bpe
    protected void bindLong(int i, long j) {
        this.dDZ.bindLong(i, j);
        if (this.dDB != null) {
            this.dDB.add(Long.valueOf(j));
        }
    }

    @Override // def.bpe
    protected void bindDouble(int i, double d) {
        this.dDZ.bindDouble(i, d);
        if (this.dDB != null) {
            this.dDB.add(Double.valueOf(d));
        }
    }

    @Override // def.bpe
    protected void bindBlob(int i, byte[] bArr) {
        if (bArr == null) {
            this.dDZ.bindNull(i);
            if (this.dDB != null) {
                this.dDB.add(null);
                return;
            }
            return;
        }
        this.dDZ.bindBlob(i, bArr);
        if (this.dDB != null) {
            g(i, bArr);
        }
    }

    @Override // def.bpf, java.sql.Statement, java.lang.AutoCloseable
    public void close() throws SQLException {
        clearParameters();
        this.dDZ.close();
        if (this.dDs != null) {
            this.dDs.close();
        }
        super.close();
    }

    @Override // java.sql.Statement
    public boolean execute(String str, int i) throws SQLException {
        throw new UnsupportedOperationException();
    }

    @Override // java.sql.Statement
    public ResultSet executeQuery(String str) throws SQLException {
        throw new UnsupportedOperationException();
    }

    @Override // java.sql.Statement
    public int executeUpdate(String str, int i) throws SQLException {
        throw new UnsupportedOperationException();
    }

    @Override // java.sql.PreparedStatement
    public void clearParameters() throws SQLException {
        this.dDZ.clearBindings();
        if (this.dDB != null) {
            this.dDB.clear();
        }
    }

    @Override // java.sql.PreparedStatement
    public boolean execute() throws SQLException {
        try {
            this.dDZ.execute();
            return false;
        } catch (SQLiteException e) {
            bpq.a(e);
            return false;
        }
    }

    @Override // java.sql.PreparedStatement
    public ResultSet executeQuery() throws SQLException {
        try {
            this.dDs = this.dDY.aGm().rawQuery(getSql(), aGj());
            bpg bpgVar = new CursorResultSet(this, this.dDs, false);
            this.dDE = bpgVar;
            return bpgVar;
        } catch (SQLiteException e) {
            bpq.a(e);
            return null;
        }
    }

    @Override // java.sql.PreparedStatement
    public int executeUpdate() throws SQLException {
        if (this.dDA == 1) {
            try {
                this.dDF = new SingleResultSet(this, this.dDZ.executeInsert());
                this.dDG = 1;
            } catch (SQLiteException e) {
                bpq.a(e);
            }
        } else {
            try {
                this.dDG = this.dDZ.executeUpdateDelete();
            } catch (SQLiteException e2) {
                bpq.a(e2);
            }
        }
        return this.dDG;
    }
}
