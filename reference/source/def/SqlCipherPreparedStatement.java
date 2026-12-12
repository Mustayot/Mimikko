/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bpb
 * 原始类名 : SqlCipherPreparedStatement
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bpb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import java.sql.ResultSet;
import java.sql.SQLException;
import net.sqlcipher.database.SQLiteException;
import net.sqlcipher.database.SQLiteStatement;

/* compiled from: SqlCipherPreparedStatement.java */
/* loaded from: classes3.dex */
class SqlCipherPreparedStatement extends BasePreparedStatement {
    private final boy dDq;
    private final SQLiteStatement dDr;
    private Cursor dDs;

    bpb(boy boyVar, String str, int i) throws SQLException {
        super(boyVar, str, i);
        this.dDq = boyVar;
        this.dDr = boyVar.aGf().compileStatement(str);
    }

    @Override // def.bpe
    protected void k(int i, Object obj) {
        if (obj == null) {
            this.dDr.bindNull(i);
            if (this.dDB != null) {
                this.dDB.add(null);
                return;
            }
            return;
        }
        String obj2 = obj.toString();
        this.dDr.bindString(i, obj2);
        if (this.dDB != null) {
            this.dDB.add(obj2);
        }
    }

    @Override // def.bpe
    protected void bindLong(int i, long j) {
        this.dDr.bindLong(i, j);
        if (this.dDB != null) {
            this.dDB.add(Long.valueOf(j));
        }
    }

    @Override // def.bpe
    protected void bindDouble(int i, double d) {
        this.dDr.bindDouble(i, d);
        if (this.dDB != null) {
            this.dDB.add(Double.valueOf(d));
        }
    }

    @Override // def.bpe
    protected void bindBlob(int i, byte[] bArr) {
        if (bArr == null) {
            this.dDr.bindNull(i);
            if (this.dDB != null) {
                this.dDB.add(null);
                return;
            }
            return;
        }
        this.dDr.bindBlob(i, bArr);
        if (this.dDB != null) {
            g(i, bArr);
        }
    }

    @Override // def.bpf, java.sql.Statement, java.lang.AutoCloseable
    public void close() throws SQLException {
        clearParameters();
        this.dDr.close();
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
        this.dDr.clearBindings();
        if (this.dDB != null) {
            this.dDB.clear();
        }
    }

    @Override // java.sql.PreparedStatement
    public boolean execute() throws SQLException {
        try {
            this.dDr.execute();
            return false;
        } catch (SQLiteException e) {
            boy.a(e);
            return false;
        }
    }

    @Override // java.sql.PreparedStatement
    public ResultSet executeQuery() throws SQLException {
        try {
            this.dDs = this.dDq.aGf().rawQuery(getSql(), aGj());
            bpg bpgVar = new CursorResultSet(this, this.dDs, false);
            this.dDE = bpgVar;
            return bpgVar;
        } catch (SQLiteException e) {
            boy.a(e);
            return null;
        }
    }

    @Override // java.sql.PreparedStatement
    public int executeUpdate() throws SQLException {
        if (this.dDA == 1) {
            try {
                this.dDF = new SingleResultSet(this, this.dDr.executeInsert());
                this.dDG = 1;
            } catch (SQLiteException e) {
                boy.a(e);
            }
        } else {
            try {
                this.dDG = this.dDr.executeUpdateDelete();
            } catch (SQLiteException e2) {
                boy.a(e2);
            }
        }
        return this.dDG;
    }
}
