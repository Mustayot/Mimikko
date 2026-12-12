/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bpa
 * 原始类名 : SqlCipherMetaData
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bpa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import java.io.Closeable;
import java.io.IOException;
import java.sql.SQLException;
import net.sqlcipher.database.SQLiteDatabase;
import net.sqlcipher.database.SQLiteException;

/* compiled from: SqlCipherMetaData.java */
/* loaded from: classes3.dex */
class SqlCipherMetaData extends SqliteMetaData {
    bpa(bpd bpdVar) {
        super(bpdVar);
    }

    @Override // def.bpn
    protected <R> R a(bts<Cursor, R> btsVar, String str) throws SQLException {
        try {
            final SQLiteDatabase openOrCreateDatabase = SQLiteDatabase.openOrCreateDatabase(":memory:", "", (SQLiteDatabase.CursorFactory) null);
            return btsVar.apply(a(new Closeable() { // from class: def.bpa.1
                @Override // java.io.Closeable, java.lang.AutoCloseable
                public void close() throws IOException {
                    openOrCreateDatabase.close();
                }
            }, (Cursor) openOrCreateDatabase.rawQuery(str, (String[]) null)));
        } catch (SQLiteException e) {
            throw new SQLException((Throwable) e);
        }
    }
}
