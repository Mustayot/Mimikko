/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.yi
 * 原始类名 : DatabaseSourceInfoStorage
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/yi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;

/* compiled from: DatabaseSourceInfoStorage.java */
/* loaded from: classes.dex */
class DatabaseSourceInfoStorage extends SQLiteOpenHelper implements SourceInfoStorage {
    private static final String COLUMN_ID = "_id";
    private static final String aQY = "SourceInfo";
    private static final String aQZ = "url";
    private static final String aRa = "length";
    private static final String aRb = "mime";
    private static final String[] aRc = {"_id", "url", aRa, aRb};
    private static final String aRd = "CREATE TABLE SourceInfo (_id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,url TEXT NOT NULL,mime TEXT,length INTEGER);";

    yi(Context context) {
        super(context, "AndroidVideoCache.db", (SQLiteDatabase.CursorFactory) null, 1);
        xp.checkNotNull(context);
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onCreate(SQLiteDatabase sQLiteDatabase) {
        xp.checkNotNull(sQLiteDatabase);
        sQLiteDatabase.execSQL(aRd);
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        throw new IllegalStateException("Should not be called. There is no any migration");
    }

    @Override // def.yk
    public xv bW(String str) {
        xp.checkNotNull(str);
        Cursor cursor = null;
        r0 = null;
        xv d = null;
        try {
            Cursor query = getReadableDatabase().query(aQY, aRc, "url=?", new String[]{str}, null, null, null);
            if (query != null) {
                try {
                    if (query.moveToFirst()) {
                        d = d(query);
                    }
                } catch (Throwable th) {
                    cursor = query;
                    th = th;
                    if (cursor != null) {
                        cursor.close();
                    }
                    throw th;
                }
            }
            if (query != null) {
                query.close();
            }
            return d;
        } catch (Throwable th2) {
            th = th2;
        }
    }

    @Override // def.yk
    public void a(String str, xv xvVar) {
        xp.d(str, xvVar);
        boolean z = bW(str) != null;
        ContentValues a = a(xvVar);
        if (z) {
            getWritableDatabase().update(aQY, a, "url=?", new String[]{str});
        } else {
            getWritableDatabase().insert(aQY, null, a);
        }
    }

    @Override // def.yk
    public void release() {
        close();
    }

    private xv d(Cursor cursor) {
        return new SourceInfo(cursor.getString(cursor.getColumnIndexOrThrow("url")), cursor.getLong(cursor.getColumnIndexOrThrow(aRa)), cursor.getString(cursor.getColumnIndexOrThrow(aRb)));
    }

    private ContentValues a(xv xvVar) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("url", xvVar.url);
        contentValues.put(aRa, Long.valueOf(xvVar.aQP));
        contentValues.put(aRb, xvVar.aQQ);
        return contentValues;
    }
}
