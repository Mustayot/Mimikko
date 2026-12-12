/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bpc
 * 原始类名 : SqlCipherStatement
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bpc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.sql.ResultSet;
import java.sql.SQLException;
import net.sqlcipher.database.SQLiteException;
import net.sqlcipher.database.SQLiteStatement;

/* compiled from: SqlCipherStatement.java */
/* loaded from: classes3.dex */
class SqlCipherStatement extends BaseStatement {
    protected final boy dDq;

    bpc(boy boyVar) {
        super(boyVar);
        this.dDq = boyVar;
    }

    @Override // java.sql.Statement
    public boolean execute(String str, int i) throws SQLException {
        SQLiteStatement sQLiteStatement;
        SQLiteStatement sQLiteStatement2 = null;
        try {
            try {
                sQLiteStatement = this.dDq.aGf().compileStatement(str);
            } catch (SQLiteException e) {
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
        } catch (SQLiteException e2) {
            e = e2;
            sQLiteStatement2 = sQLiteStatement;
            boy.a(e);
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
        try {
            bpg bpgVar = new CursorResultSet(this, this.dDq.aGf().rawQuery(str, (String[]) null), true);
            this.dDE = bpgVar;
            return bpgVar;
        } catch (SQLiteException e) {
            boy.a(e);
            return null;
        }
    }

    @Override // java.sql.Statement
    public int executeUpdate(String str, int i) throws SQLException {
        SQLiteStatement sQLiteStatement;
        SQLiteStatement sQLiteStatement2 = null;
        try {
            try {
                sQLiteStatement = this.dDq.aGf().compileStatement(str);
            } catch (Throwable th) {
                th = th;
                sQLiteStatement = null;
            }
        } catch (SQLiteException e) {
            e = e;
        }
        try {
            if (i == 1) {
                this.dDF = new SingleResultSet(this, sQLiteStatement.executeInsert());
                if (sQLiteStatement != null) {
                    sQLiteStatement.close();
                }
                return 1;
            }
            int executeUpdateDelete = sQLiteStatement.executeUpdateDelete();
            this.dDG = executeUpdateDelete;
            if (sQLiteStatement != null) {
                sQLiteStatement.close();
            }
            return executeUpdateDelete;
        } catch (SQLiteException e2) {
            e = e2;
            sQLiteStatement2 = sQLiteStatement;
            boy.a(e);
            if (sQLiteStatement2 == null) {
                return 0;
            }
            sQLiteStatement2.close();
            return 0;
        } catch (Throwable th2) {
            th = th2;
            if (sQLiteStatement != null) {
                sQLiteStatement.close();
            }
            throw th;
        }
    }
}
