/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bax
 * 原始类名 : MigrationHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bax.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import android.database.SQLException;
import android.database.sqlite.SQLiteDatabase;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import android.util.Log;
import java.lang.ref.WeakReference;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* compiled from: MigrationHelper.java */
/* loaded from: classes3.dex */
public class MigrationHelper {
    public static boolean DEBUG = false;
    private static String TAG = "MigrationHelper";
    private static final String cBN = "sqlite_master";
    private static final String cBO = "sqlite_temp_master";
    private static WeakReference<a> cBP;

    /* compiled from: MigrationHelper.java */
    public interface R {
        void e(cid cidVar, boolean z);

        void f(cid cidVar, boolean z);
    }

    public static void a(SQLiteDatabase sQLiteDatabase, Class<? extends AbstractDao<?, ?>>... clsArr) {
        printLog("【The Old Database Version】" + sQLiteDatabase.getVersion());
        a(new StandardDatabase(sQLiteDatabase), clsArr);
    }

    public static void a(SQLiteDatabase sQLiteDatabase, a aVar, Class<? extends AbstractDao<?, ?>>... clsArr) {
        cBP = new WeakReference<>(aVar);
        a(sQLiteDatabase, clsArr);
    }

    public static void a(cid cidVar, a aVar, Class<? extends AbstractDao<?, ?>>... clsArr) {
        cBP = new WeakReference<>(aVar);
        a(cidVar, clsArr);
    }

    public static void a(cid cidVar, Class<? extends AbstractDao<?, ?>>... clsArr) {
        printLog("【Generate temp table】start");
        b(cidVar, clsArr);
        printLog("【Generate temp table】complete");
        a aVar = cBP != null ? cBP.get() : null;
        if (aVar != null) {
            aVar.f(cidVar, true);
            printLog("【Drop all table by listener】");
            aVar.e(cidVar, false);
            printLog("【Create all table by listener】");
        } else {
            a(cidVar, true, clsArr);
            b(cidVar, false, clsArr);
        }
        printLog("【Restore data】start");
        c(cidVar, clsArr);
        printLog("【Restore data】complete");
    }

    private static void b(cid cidVar, Class<? extends AbstractDao<?, ?>>... clsArr) {
        String str;
        SQLException e;
        for (Class<? extends AbstractDao<?, ?>> cls : clsArr) {
            cik cikVar = new DaoConfig(cidVar, cls);
            String str2 = cikVar.edj;
            if (a(cidVar, false, str2)) {
                try {
                    str = cikVar.edj.concat("_TEMP");
                } catch (SQLException e2) {
                    str = null;
                    e = e2;
                }
                try {
                    cidVar.execSQL("DROP TABLE IF EXISTS " + str + ";");
                    cidVar.execSQL("CREATE TEMPORARY TABLE " + str + " AS SELECT * FROM " + str2 + ";");
                    StringBuilder sb = new StringBuilder();
                    sb.append("【Table】");
                    sb.append(str2);
                    sb.append("\n ---Columns-->");
                    sb.append(a(cikVar));
                    printLog(sb.toString());
                    printLog("【Generate temp table】" + str);
                } catch (SQLException e3) {
                    e = e3;
                    Log.e(TAG, "【Failed to generate temp table】" + str, e);
                }
            } else {
                printLog("【New Table】" + str2);
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0063 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:25:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static boolean a(cid cidVar, boolean z, String str) {
        int i;
        Cursor rawQuery;
        if (cidVar == null || TextUtils.isEmpty(str)) {
            return false;
        }
        Cursor cursor = null;
        try {
            try {
                rawQuery = cidVar.rawQuery("SELECT COUNT(*) FROM " + (z ? cBO : cBN) + " WHERE type = ? AND name = ?", new String[]{"table", str});
            } catch (Throwable th) {
                th = th;
            }
        } catch (Exception e) {
            e = e;
        }
        if (rawQuery != null) {
            try {
            } catch (Exception e2) {
                e = e2;
                cursor = rawQuery;
                e.printStackTrace();
                if (cursor != null) {
                    cursor.close();
                }
                i = 0;
                if (i <= 0) {
                }
            } catch (Throwable th2) {
                th = th2;
                cursor = rawQuery;
                if (cursor != null) {
                    cursor.close();
                }
                throw th;
            }
            if (rawQuery.moveToFirst()) {
                i = rawQuery.getInt(0);
                if (rawQuery != null) {
                    rawQuery.close();
                }
                return i <= 0;
            }
        }
        if (rawQuery != null) {
            rawQuery.close();
        }
        return false;
    }

    private static String a(cik cikVar) {
        if (cikVar == null) {
            return "no columns";
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < cikVar.edl.length; i++) {
            sb.append(cikVar.edl[i]);
            sb.append(",");
        }
        if (sb.length() > 0) {
            sb.deleteCharAt(sb.length() - 1);
        }
        return sb.toString();
    }

    private static void a(cid cidVar, boolean z, @NonNull Class<? extends AbstractDao<?, ?>>... clsArr) {
        a(cidVar, "dropTable", z, clsArr);
        printLog("【Drop all table by reflect】");
    }

    private static void b(cid cidVar, boolean z, @NonNull Class<? extends AbstractDao<?, ?>>... clsArr) {
        a(cidVar, "createTable", z, clsArr);
        printLog("【Create all table by reflect】");
    }

    private static void a(cid cidVar, String str, boolean z, @NonNull Class<? extends AbstractDao<?, ?>>... clsArr) {
        if (clsArr.length < 1) {
            return;
        }
        try {
            for (Class<? extends AbstractDao<?, ?>> cls : clsArr) {
                cls.getDeclaredMethod(str, cid.class, Boolean.TYPE).invoke(null, cidVar, Boolean.valueOf(z));
            }
        } catch (IllegalAccessException e) {
            e.printStackTrace();
        } catch (NoSuchMethodException e2) {
            e2.printStackTrace();
        } catch (InvocationTargetException e3) {
            e3.printStackTrace();
        }
    }

    private static void c(cid cidVar, Class<? extends AbstractDao<?, ?>>... clsArr) {
        for (Class<? extends AbstractDao<?, ?>> cls : clsArr) {
            cik cikVar = new DaoConfig(cidVar, cls);
            String str = cikVar.edj;
            String concat = cikVar.edj.concat("_TEMP");
            if (a(cidVar, true, concat)) {
                try {
                    List<b> b2 = b.b(cidVar, str);
                    List<b> b3 = b.b(cidVar, concat);
                    ArrayList arrayList = new ArrayList(b2.size());
                    ArrayList arrayList2 = new ArrayList(b2.size());
                    for (b bVar : b3) {
                        if (b2.contains(bVar)) {
                            String str2 = '`' + bVar.name + '`';
                            arrayList2.add(str2);
                            arrayList.add(str2);
                        }
                    }
                    for (b bVar2 : b2) {
                        if (bVar2.cBR && !b3.contains(bVar2)) {
                            String str3 = '`' + bVar2.name + '`';
                            arrayList2.add(str3);
                            arrayList.add((bVar2.cBS != null ? "'" + bVar2.cBS + "' AS " : "'' AS ") + str3);
                        }
                    }
                    if (arrayList2.size() != 0) {
                        cidVar.execSQL("REPLACE INTO " + str + " (" + TextUtils.join(",", arrayList2) + ") SELECT " + TextUtils.join(",", arrayList) + " FROM " + concat + ";");
                        StringBuilder sb = new StringBuilder();
                        sb.append("【Restore data】 to ");
                        sb.append(str);
                        printLog(sb.toString());
                    }
                    cidVar.execSQL("DROP TABLE " + concat);
                    printLog("【Drop temp table】" + concat);
                } catch (SQLException e) {
                    Log.e(TAG, "【Failed to restore data from temp table 】" + concat, e);
                }
            }
        }
    }

    private static List<String> a(cid cidVar, String str) {
        Cursor cursor = null;
        r0 = null;
        List<String> asList = null;
        cursor = null;
        try {
            try {
                Cursor rawQuery = cidVar.rawQuery("SELECT * FROM " + str + " limit 0", null);
                if (rawQuery != null) {
                    try {
                        if (rawQuery.getColumnCount() > 0) {
                            asList = Arrays.asList(rawQuery.getColumnNames());
                        }
                    } catch (Exception e) {
                        e = e;
                        cursor = rawQuery;
                        e.printStackTrace();
                        if (cursor != null) {
                            cursor.close();
                        }
                        return new ArrayList();
                    } catch (Throwable th) {
                        th = th;
                        cursor = rawQuery;
                        if (cursor != null) {
                            cursor.close();
                        }
                        new ArrayList();
                        throw th;
                    }
                }
                if (rawQuery != null) {
                    rawQuery.close();
                }
                return asList == null ? new ArrayList() : asList;
            } catch (Exception e2) {
                e = e2;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void printLog(String str) {
        if (DEBUG) {
            bgl.d(TAG, str);
        }
    }

    /* compiled from: MigrationHelper.java */
    private static class ArchTaskExecutor {
        int cBQ;
        boolean cBR;
        String cBS;
        boolean cBT;
        String name;
        String type;

        private b() {
        }

        public boolean equals(Object obj) {
            return this == obj || (obj != null && getClass() == obj.getClass() && this.name.equals(((b) obj).name));
        }

        public String toString() {
            return "TableInfo{cid=" + this.cBQ + ", name='" + this.name + "', type='" + this.type + "', notnull=" + this.cBR + ", dfltValue='" + this.cBS + "', pk=" + this.cBT + '}';
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static List<b> b(cid cidVar, String str) {
            String str2 = "PRAGMA table_info(" + str + ")";
            bax.printLog(str2);
            Cursor rawQuery = cidVar.rawQuery(str2, null);
            if (rawQuery == null) {
                return new ArrayList();
            }
            ArrayList arrayList = new ArrayList();
            while (rawQuery.moveToNext()) {
                b bVar = new ArchTaskExecutor();
                boolean z = false;
                bVar.cBQ = rawQuery.getInt(0);
                bVar.name = rawQuery.getString(1);
                bVar.type = rawQuery.getString(2);
                bVar.cBR = rawQuery.getInt(3) == 1;
                bVar.cBS = rawQuery.getString(4);
                if (rawQuery.getInt(5) == 1) {
                    z = true;
                }
                bVar.cBT = z;
                arrayList.add(bVar);
            }
            rawQuery.close();
            return arrayList;
        }
    }
}
