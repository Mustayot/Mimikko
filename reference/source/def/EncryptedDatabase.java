/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cig
 * 原始类名 : EncryptedDatabase
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cig.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import android.database.SQLException;
import net.sqlcipher.database.SQLiteDatabase;

/* compiled from: EncryptedDatabase.java */
/* loaded from: classes3.dex */
public class EncryptedDatabase implements Database {
    private final SQLiteDatabase edc;

    public cig(SQLiteDatabase sQLiteDatabase) {
        this.edc = sQLiteDatabase;
    }

    @Override // def.cid
    public Cursor rawQuery(String str, String[] strArr) {
        return this.edc.rawQuery(str, strArr);
    }

    @Override // def.cid
    public void execSQL(String str) throws SQLException {
        this.edc.execSQL(str);
    }

    @Override // def.cid
    public void beginTransaction() {
        this.edc.beginTransaction();
    }

    @Override // def.cid
    public void endTransaction() {
        this.edc.endTransaction();
    }

    @Override // def.cid
    public boolean inTransaction() {
        return this.edc.inTransaction();
    }

    @Override // def.cid
    public void setTransactionSuccessful() {
        this.edc.setTransactionSuccessful();
    }

    @Override // def.cid
    public void execSQL(String str, Object[] objArr) throws SQLException {
        this.edc.execSQL(str, objArr);
    }

    @Override // def.cid
    public cif py(String str) {
        return new EncryptedDatabaseStatement(this.edc.compileStatement(str));
    }

    @Override // def.cid
    public boolean isDbLockedByCurrentThread() {
        return this.edc.isDbLockedByCurrentThread();
    }

    @Override // def.cid
    public void close() {
        this.edc.close();
    }

    @Override // def.cid
    public Object aYi() {
        return this.edc;
    }

    public SQLiteDatabase aYn() {
        return this.edc;
    }
}
