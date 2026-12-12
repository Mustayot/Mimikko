/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bps
 * 原始类名 : SqlitexMetaData
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bps.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import DoubleSupplier.requery.android.database.sqlite.SQLiteDatabase;
import java.io.Closeable;
import java.sql.SQLException;

/* compiled from: SqlitexMetaData.java */
/* loaded from: classes3.dex */
class SqlitexMetaData extends SqliteMetaData {
    bps(bpd bpdVar) {
        super(bpdVar);
    }

    @Override // def.bpn
    protected <R> R a(bts<Cursor, R> btsVar, String str) throws SQLException {
        try {
            SQLiteDatabase openOrCreateDatabase = SQLiteDatabase.openOrCreateDatabase(":memory:", (SQLiteDatabase.CursorFactory) null);
            return btsVar.apply(a((Closeable) openOrCreateDatabase, openOrCreateDatabase.rawQuery(str, (Object[]) null)));
        } catch (android.database.SQLException e) {
            throw new SQLException(e);
        }
    }
}
