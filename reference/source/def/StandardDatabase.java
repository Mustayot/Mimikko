/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cii
 * 原始类名 : StandardDatabase
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cii.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import android.database.SQLException;
import android.database.sqlite.SQLiteDatabase;

/* compiled from: StandardDatabase.java */
/* loaded from: classes3.dex */
public class StandardDatabase implements Database {
    private final SQLiteDatabase ede;

    public cii(SQLiteDatabase sQLiteDatabase) {
        this.ede = sQLiteDatabase;
    }

    @Override // def.cid
    public Cursor rawQuery(String str, String[] strArr) {
        return this.ede.rawQuery(str, strArr);
    }

    @Override // def.cid
    public void execSQL(String str) throws SQLException {
        this.ede.execSQL(str);
    }

    @Override // def.cid
    public void beginTransaction() {
        this.ede.beginTransaction();
    }

    @Override // def.cid
    public void endTransaction() {
        this.ede.endTransaction();
    }

    @Override // def.cid
    public boolean inTransaction() {
        return this.ede.inTransaction();
    }

    @Override // def.cid
    public void setTransactionSuccessful() {
        this.ede.setTransactionSuccessful();
    }

    @Override // def.cid
    public void execSQL(String str, Object[] objArr) throws SQLException {
        this.ede.execSQL(str, objArr);
    }

    @Override // def.cid
    public cif py(String str) {
        return new StandardDatabaseStatement(this.ede.compileStatement(str));
    }

    @Override // def.cid
    public boolean isDbLockedByCurrentThread() {
        return this.ede.isDbLockedByCurrentThread();
    }

    @Override // def.cid
    public void close() {
        this.ede.close();
    }

    @Override // def.cid
    public Object aYi() {
        return this.ede;
    }

    public SQLiteDatabase aYo() {
        return this.ede;
    }
}
