/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bpo
 * 原始类名 : SqlitePreparedStatement
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bpo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.sqlite.SQLiteCursor;
import android.database.sqlite.SQLiteStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/* compiled from: SqlitePreparedStatement.java */
/* loaded from: classes3.dex */
class SqlitePreparedStatement extends BasePreparedStatement {
    private final bpm dDR;
    private final SQLiteStatement dDS;
    private SQLiteCursor dDT;

    bpo(bpm bpmVar, String str, int i) throws SQLException {
        super(bpmVar, str, i);
        this.dDR = bpmVar;
        this.dDS = bpmVar.getDatabase().compileStatement(str);
    }

    @Override // def.bpe
    protected void k(int i, Object obj) {
        if (obj == null) {
            this.dDS.bindNull(i);
            if (this.dDB != null) {
                this.dDB.add(null);
                return;
            }
            return;
        }
        String obj2 = obj.toString();
        this.dDS.bindString(i, obj2);
        if (this.dDB != null) {
            this.dDB.add(obj2);
        }
    }

    @Override // def.bpe
    protected void bindLong(int i, long j) {
        this.dDS.bindLong(i, j);
        if (this.dDB != null) {
            this.dDB.add(Long.valueOf(j));
        }
    }

    @Override // def.bpe
    protected void bindDouble(int i, double d) {
        this.dDS.bindDouble(i, d);
        if (this.dDB != null) {
            this.dDB.add(Double.valueOf(d));
        }
    }

    @Override // def.bpe
    protected void bindBlob(int i, byte[] bArr) {
        if (bArr == null) {
            this.dDS.bindNull(i);
            if (this.dDB != null) {
                this.dDB.add(null);
                return;
            }
            return;
        }
        this.dDS.bindBlob(i, bArr);
        if (this.dDB != null) {
            g(i, bArr);
        }
    }

    @Override // def.bpf, java.sql.Statement, java.lang.AutoCloseable
    public void close() throws SQLException {
        clearParameters();
        this.dDS.close();
        if (this.dDT != null) {
            this.dDT.close();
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
        aGl();
        this.dDS.clearBindings();
        if (this.dDB != null) {
            this.dDB.clear();
        }
    }

    @Override // java.sql.PreparedStatement
    public boolean execute() throws SQLException {
        aGl();
        try {
            this.dDS.execute();
            return false;
        } catch (android.database.SQLException e) {
            bpm.a(e);
            return false;
        }
    }

    @Override // java.sql.PreparedStatement
    public ResultSet executeQuery() throws SQLException {
        aGl();
        try {
            String[] aGj = aGj();
            if (this.dDT != null) {
                this.dDT.setSelectionArguments(aGj);
                if (!this.dDT.requery()) {
                    this.dDT.close();
                    this.dDT = null;
                }
            }
            if (this.dDT == null) {
                this.dDT = (SQLiteCursor) this.dDR.getDatabase().rawQuery(getSql(), aGj);
            }
            bpg bpgVar = new CursorResultSet(this, this.dDT, false);
            this.dDE = bpgVar;
            return bpgVar;
        } catch (android.database.SQLException e) {
            bpm.a(e);
            return null;
        }
    }

    @Override // java.sql.PreparedStatement
    public int executeUpdate() throws SQLException {
        aGl();
        if (this.dDA == 1) {
            try {
                this.dDF = new SingleResultSet(this, this.dDS.executeInsert());
                this.dDG = 1;
            } catch (android.database.SQLException e) {
                bpm.a(e);
            }
        } else {
            try {
                this.dDG = this.dDS.executeUpdateDelete();
            } catch (android.database.SQLException e2) {
                bpm.a(e2);
            }
        }
        return this.dDG;
    }
}
