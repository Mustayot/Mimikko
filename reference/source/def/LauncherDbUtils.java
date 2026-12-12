/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hh
 * 原始类名 : LauncherDbUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteDatabase;
import android.util.Log;
import com.android.launcher3.al;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import java.util.ArrayList;
import java.util.Collection;

/* compiled from: LauncherDbUtils.java */
/* loaded from: classes3.dex */
public class LauncherDbUtils {
    private static final String TAG = "LauncherDbUtils";

    public static boolean a(Context context, SQLiteDatabase sQLiteDatabase) {
        try {
            a aVar = new R(sQLiteDatabase);
            try {
                ArrayList<Long> c = c(sQLiteDatabase.query(al.f.xF, null, null, null, null, null, al.f.Fb));
                if (c.isEmpty()) {
                    aVar.commit();
                    aVar.close();
                    return true;
                }
                if (c.get(0).longValue() != 0) {
                    if (c.indexOf(0L) > -1) {
                        long j = 1;
                        while (c.indexOf(Long.valueOf(j)) > -1) {
                            j++;
                        }
                        a(sQLiteDatabase, 0L, j);
                    }
                    a(sQLiteDatabase, c.get(0).longValue(), 0L);
                }
                if (DatabaseUtils.queryNumEntries(sQLiteDatabase, al.d.xF, "container = -100 and screen = 0 and cellY = 0") == 0) {
                    aVar.commit();
                    aVar.close();
                    return true;
                }
                new LossyScreenMigrationTask(context, com.android.launcher3.ad.U(context), sQLiteDatabase).sl();
                aVar.commit();
                aVar.close();
                return true;
            } finally {
            }
        } catch (Exception e) {
            Log.e(TAG, "Failed to update workspace size", e);
            return false;
        }
    }

    private static void a(SQLiteDatabase sQLiteDatabase, long j, long j2) {
        String[] strArr = {Long.toString(j)};
        ContentValues contentValues = new ContentValues();
        contentValues.put(FileDownloadModel.ID, Long.valueOf(j2));
        sQLiteDatabase.update(al.f.xF, contentValues, "_id = ?", strArr);
        contentValues.clear();
        contentValues.put(al.d.Ev, Long.valueOf(j2));
        sQLiteDatabase.update(al.d.xF, contentValues, "container = -100 and screen = ?", strArr);
    }

    public static ArrayList<Long> c(Cursor cursor) {
        try {
            return (ArrayList) a(cursor, cursor.getColumnIndexOrThrow(FileDownloadModel.ID), new ArrayList());
        } finally {
            cursor.close();
        }
    }

    public static <T extends Collection<Long>> T a(Cursor cursor, int i, T t) {
        while (cursor.moveToNext()) {
            t.add(Long.valueOf(cursor.getLong(i)));
        }
        return t;
    }

    /* compiled from: LauncherDbUtils.java */
    public static class R implements AutoCloseable {
        private final SQLiteDatabase rd;

        public a(SQLiteDatabase sQLiteDatabase) {
            this.rd = sQLiteDatabase;
            sQLiteDatabase.beginTransaction();
        }

        public void commit() {
            this.rd.setTransactionSuccessful();
        }

        @Override // java.lang.AutoCloseable
        public void close() {
            this.rd.endTransaction();
        }
    }
}
