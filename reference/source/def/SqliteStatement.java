/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bpp
 * 原始类名 : SqliteStatement
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bpp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.sqlite.SQLiteStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/* compiled from: SqliteStatement.java */
/* loaded from: classes3.dex */
class SqliteStatement extends BaseStatement {
    protected final bpm dDR;

    bpp(bpm bpmVar) {
        super(bpmVar);
        this.dDR = bpmVar;
    }

    @Override // java.sql.Statement
    public boolean execute(String str, int i) throws SQLException {
        SQLiteStatement sQLiteStatement;
        SQLiteStatement sQLiteStatement2 = null;
        try {
            try {
                sQLiteStatement = this.dDR.getDatabase().compileStatement(str);
            } catch (android.database.SQLException e) {
                e = e;
            }
        } catch (Throwable th) {
            th = th;
            sQLiteStatement = sQLiteStatement2;
        }
        try {
            if (i == 1) {
                this.dDF = new SingleResultSet(this, sQLiteStatement.executeInsert());
                if (sQLiteStatement != null) {
                    sQLiteStatement.close();
                }
                return true;
            }
            sQLiteStatement.execute();
            if (sQLiteStatement == null) {
                return false;
            }
            sQLiteStatement.close();
            return false;
        } catch (android.database.SQLException e2) {
            e = e2;
            sQLiteStatement2 = sQLiteStatement;
            bpm.a(e);
            if (sQLiteStatement2 == null) {
                return false;
            }
            sQLiteStatement2.close();
            return false;
        } catch (Throwable th2) {
            th = th2;
            if (sQLiteStatement != null) {
                sQLiteStatement.close();
            }
            throw th;
        }
    }

    @Override // java.sql.Statement
    public ResultSet executeQuery(String str) throws SQLException {
        aGl();
        try {
            bpg bpgVar = new CursorResultSet(this, this.dDR.getDatabase().rawQuery(str, null), true);
            this.dDE = bpgVar;
            return bpgVar;
        } catch (android.database.SQLException e) {
            bpm.a(e);
            return null;
        }
    }

    @Override // java.sql.Statement
    public int executeUpdate(String str, int i) throws SQLException {
        SQLiteStatement sQLiteStatement;
        SQLiteStatement sQLiteStatement2 = null;
        try {
            try {
                sQLiteStatement = this.dDR.getDatabase().compileStatement(str);
            } catch (android.database.SQLException e) {
                e = e;
            }
        } catch (Throwable th) {
            th = th;
            sQLiteStatement = sQLiteStatement2;
        }
        try {
            if (i == 1) {
                this.dDF = new SingleResultSet(this, sQLiteStatement.executeInsert());
                this.dDG = 1;
            } else {
                this.dDG = sQLiteStatement.executeUpdateDelete();
            }
            if (sQLiteStatement != null) {
                sQLiteStatement.close();
            }
        } catch (android.database.SQLException e2) {
            e = e2;
            sQLiteStatement2 = sQLiteStatement;
            bpm.a(e);
            if (sQLiteStatement2 != null) {
                sQLiteStatement2.close();
            }
            return this.dDG;
        } catch (Throwable th2) {
            th = th2;
            if (sQLiteStatement != null) {
                sQLiteStatement.close();
            }
            throw th;
        }
        return this.dDG;
    }
}
