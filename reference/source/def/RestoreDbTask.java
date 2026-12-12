/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hj
 * 原始类名 : RestoreDbTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/hj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import com.android.launcher3.LauncherProvider;
import com.android.launcher3.al;
import def.LauncherDbUtils;
import java.io.InvalidObjectException;

/* compiled from: RestoreDbTask.java */
/* loaded from: classes.dex */
public class RestoreDbTask {
    private static final String TAG = "RestoreDbTask";
    private static final String aiN = "restore_task_pending";
    private static final String aiO = "name";
    private static final String aiP = "dflt_value";

    public static boolean a(LauncherProvider.b bVar) {
        SQLiteDatabase writableDatabase = bVar.getWritableDatabase();
        try {
            hh.a aVar = new LauncherDbUtils.a(writableDatabase);
            Throwable th = null;
            try {
                try {
                    new RestoreDbTask().a(bVar, writableDatabase);
                    aVar.commit();
                    aVar.close();
                    return true;
                } finally {
                }
            } finally {
            }
        } catch (Exception e) {
            hc.b(TAG, "Failed to verify db", e);
            return false;
        }
    }

    private void a(LauncherProvider.b bVar, SQLiteDatabase sQLiteDatabase) throws Exception {
        long p = p(sQLiteDatabase);
        int delete = sQLiteDatabase.delete(al.d.xF, "profileId != ?", new String[]{Long.toString(p)});
        if (delete > 0) {
            hc.d(TAG, delete + " items belonging to a managed profile, were deleted");
        }
        boolean aB = com.android.launcher3.bf.aB(com.android.launcher3.util.m.amE);
        ContentValues contentValues = new ContentValues();
        contentValues.put(al.d.RESTORED, Integer.valueOf((aB ? 8 : 0) | 1));
        sQLiteDatabase.update(al.d.xF, contentValues, null, null);
        contentValues.put(al.d.RESTORED, Integer.valueOf((aB ? 8 : 0) | 7));
        sQLiteDatabase.update(al.d.xF, contentValues, "itemType = ?", new String[]{Integer.toString(4)});
        long lq = bVar.lq();
        if (com.android.launcher3.bf.d(p, lq) != 0) {
            hc.d(TAG, "Changing primary user id from " + p + " to " + lq);
            a(sQLiteDatabase, lq);
        }
    }

    protected void a(SQLiteDatabase sQLiteDatabase, long j) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("profileId", Long.valueOf(j));
        sQLiteDatabase.update(al.d.xF, contentValues, null, null);
        sQLiteDatabase.execSQL("ALTER TABLE favorites RENAME TO favorites_old;");
        al.d.a(sQLiteDatabase, j, false);
        sQLiteDatabase.execSQL("INSERT INTO favorites SELECT * FROM favorites_old;");
        sQLiteDatabase.execSQL("DROP TABLE favorites_old;");
    }

    protected long p(SQLiteDatabase sQLiteDatabase) throws Exception {
        Throwable th = null;
        Cursor rawQuery = sQLiteDatabase.rawQuery("PRAGMA table_info (favorites)", null);
        try {
            int columnIndex = rawQuery.getColumnIndex("name");
            while (rawQuery.moveToNext()) {
                if ("profileId".equals(rawQuery.getString(columnIndex))) {
                    long j = rawQuery.getLong(rawQuery.getColumnIndex(aiP));
                    if (rawQuery != null) {
                        rawQuery.close();
                    }
                    return j;
                }
            }
            throw new InvalidObjectException("Table does not have a profile id column");
        } catch (Throwable th2) {
            if (rawQuery != null) {
                if (0 != 0) {
                    try {
                        rawQuery.close();
                    } catch (Throwable th3) {
                        th.addSuppressed(th3);
                    }
                } else {
                    rawQuery.close();
                }
            }
            throw th2;
        }
    }

    public static boolean aK(Context context) {
        return com.android.launcher3.bf.getPrefs(context).getBoolean(aiN, false);
    }

    public static void c(Context context, boolean z) {
        hc.d(TAG, "Restore data received through full backup " + z);
        com.android.launcher3.bf.getPrefs(context).edit().putBoolean(aiN, z).commit();
    }
}
