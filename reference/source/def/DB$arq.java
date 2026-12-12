/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.arq
 * 原始类名 : DB
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/arq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.text.TextUtils;
import com.amap.api.location.AMapLocation;
import com.autonavi.aps.amapapi.model.AMapLocationServer;
import com.tencent.sonic.sdk.SonicSession;
import org.json.JSONObject;

/* compiled from: DB.java */
/* loaded from: classes3.dex */
public final class DB {
    private static arq bEV;
    private String b = "2.0.201501131131".replace(".", "");
    private String c = null;

    public static synchronized arq Wt() {
        arq arqVar;
        synchronized (arq.class) {
            if (bEV == null) {
                bEV = new DB();
            }
            arqVar = bEV;
        }
        return arqVar;
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x004a  */
    /* JADX WARN: Removed duplicated region for block: B:14:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean b(SQLiteDatabase sQLiteDatabase, String str) {
        Cursor cursor;
        boolean z;
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        Cursor cursor2 = null;
        try {
            StringBuilder sb = new StringBuilder();
            sb.append("SELECT count(*) as c FROM sqlite_master WHERE type = 'table' AND name = '");
            sb.append(str.trim());
            sb.append(this.b);
            sb.append("' ");
            cursor = sQLiteDatabase.rawQuery(sb.toString(), null);
            if (cursor != null) {
                try {
                    if (cursor.moveToFirst() && cursor.getInt(0) > 0) {
                        z = true;
                        sb.delete(0, sb.length());
                        if (cursor != null) {
                            return z;
                        }
                        cursor.close();
                        return z;
                    }
                } catch (Throwable th) {
                    th = th;
                    cursor2 = cursor;
                    if (cursor2 != null) {
                        cursor2.close();
                    }
                    throw th;
                }
            }
            z = false;
            sb.delete(0, sb.length());
            if (cursor != null) {
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    final String a(String str, StringBuilder sb, Context context) {
        String substring;
        String str2;
        if (context == null) {
            return null;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            if (this.c == null) {
                this.c = arn.a("MD5", context.getPackageName());
            }
            if (str.contains(com.alipay.sdk.sys.a.b)) {
                str = str.substring(0, str.indexOf(com.alipay.sdk.sys.a.b));
            }
            String substring2 = str.substring(str.lastIndexOf(bkm.dbu) + 1);
            if (!substring2.equals("cgi")) {
                if (!TextUtils.isEmpty(sb) && sb.indexOf(com.umeng.commonsdk.proguard.g.P) != -1) {
                    jSONObject.put("cgi", str.substring(0, str.length() - (9 + substring2.length())));
                    String[] split = sb.toString().split(",access");
                    substring = split[0].contains(bkm.dbu) ? split[0].substring(split[0].lastIndexOf(bkm.dbu) + 1) : split[0];
                    str2 = "mmac";
                }
                return asw.a(arn.d(jSONObject.toString().getBytes("UTF-8"), this.c));
            }
            str2 = "cgi";
            substring = str.substring(0, str.length() - 12);
            jSONObject.put(str2, substring);
            return asw.a(arn.d(jSONObject.toString().getBytes("UTF-8"), this.c));
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:60:0x00f2 A[Catch: all -> 0x0103, TRY_ENTER, TryCatch #1 {, blocks: (B:3:0x0001, B:35:0x00bf, B:37:0x00c4, B:39:0x00ca, B:50:0x00df, B:52:0x00e4, B:54:0x00ea, B:60:0x00f2, B:62:0x00f7, B:64:0x00fd, B:65:0x0100), top: B:2:0x0001 }] */
    /* JADX WARN: Type inference failed for: r0v1, types: [android.database.Cursor, android.database.sqlite.SQLiteDatabase] */
    /* JADX WARN: Type inference failed for: r0v3, types: [android.database.Cursor] */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final synchronized void a(Context context) throws Exception {
        SQLiteDatabase sQLiteDatabase;
        if (!are.a || context == null) {
            return;
        }
        ?? r0 = 0;
        r0 = 0;
        try {
            try {
                sQLiteDatabase = context.openOrCreateDatabase("hmdb", 0, null);
                try {
                    if (!b(sQLiteDatabase, "hm")) {
                        if (sQLiteDatabase != null && sQLiteDatabase.isOpen()) {
                            sQLiteDatabase.close();
                        }
                        return;
                    }
                    long a = asf.a() - 1209600000;
                    StringBuilder sb = new StringBuilder();
                    sb.append("SELECT hash, num, extra, time FROM ");
                    sb.append("hm");
                    sb.append(this.b);
                    sb.append(" WHERE time > ");
                    sb.append(a);
                    sb.append(" ORDER BY num DESC LIMIT 0,");
                    sb.append(500);
                    sb.append(";");
                    try {
                        r0 = sQLiteDatabase.rawQuery(sb.toString(), null);
                    } catch (Throwable th) {
                        asj.b(th, "DB", "fetchHm");
                        String message = th.getMessage();
                        if (!TextUtils.isEmpty(message)) {
                            message.contains("no such table");
                        }
                    }
                    sb.delete(0, sb.length());
                    if (r0 != 0 && r0.moveToFirst()) {
                        do {
                            String string = r0.getString(0);
                            int i = r0.getInt(1);
                            String string2 = r0.getString(2);
                            long j = r0.getLong(3);
                            if (!string2.startsWith("{")) {
                                string = asf.d(string);
                                string2 = asf.d(string2);
                            }
                            arr.Wu().a(context, string, string2, i, j, false);
                        } while (r0.moveToNext());
                    }
                    if (r0 != 0) {
                        r0.close();
                    }
                    if (sQLiteDatabase != null && sQLiteDatabase.isOpen()) {
                        sQLiteDatabase.close();
                    }
                } catch (Throwable th2) {
                    th = th2;
                    asj.b(th, "DB", "fetchHm p2");
                    if (0 != 0) {
                        r0.close();
                    }
                    if (sQLiteDatabase != null && sQLiteDatabase.isOpen()) {
                        sQLiteDatabase.close();
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                if (0 != 0) {
                    r0.close();
                }
                if (0 != 0 && r0.isOpen()) {
                    r0.close();
                }
                throw th;
            }
        } catch (Throwable th4) {
            th = th4;
            sQLiteDatabase = null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r8v3 */
    public final synchronized void a(Context context, int i) throws Exception {
        Throwable th;
        SQLiteDatabase sQLiteDatabase;
        if (context == 0) {
            return;
        }
        try {
        } catch (Throwable th2) {
            th = th2;
        }
        try {
            try {
                sQLiteDatabase = context.openOrCreateDatabase("hmdb", 0, null);
                try {
                    if (!b(sQLiteDatabase, "hist")) {
                        if (sQLiteDatabase != null && sQLiteDatabase.isOpen()) {
                            sQLiteDatabase.close();
                        }
                        return;
                    }
                    try {
                        sQLiteDatabase.delete("hist" + this.b, "time<?", new String[]{String.valueOf(asf.a() - 86400000)});
                    } catch (Throwable th3) {
                        asj.b(th3, "DB", "clearHist");
                        String message = th3.getMessage();
                        if (!TextUtils.isEmpty(message)) {
                            message.contains("no such table");
                        }
                    }
                    if (sQLiteDatabase != null && sQLiteDatabase.isOpen()) {
                        sQLiteDatabase.close();
                    }
                } catch (Throwable th4) {
                    th = th4;
                    asj.b(th, "DB", "clearHist p2");
                    if (sQLiteDatabase != null && sQLiteDatabase.isOpen()) {
                        sQLiteDatabase.close();
                    }
                }
            } catch (Throwable th5) {
                throw th5;
            }
        } catch (Throwable th6) {
            th = th6;
            context = 0;
            if (context != 0 && context.isOpen()) {
                context.close();
            }
            throw th;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:100:0x02c3 A[Catch: all -> 0x02c7, TRY_ENTER, TryCatch #2 {all -> 0x02c7, blocks: (B:75:0x0290, B:77:0x0295, B:79:0x029b, B:90:0x02b0, B:92:0x02b5, B:94:0x02bb, B:100:0x02c3, B:102:0x02cb, B:104:0x02d1, B:105:0x02d4), top: B:7:0x0006 }] */
    /* JADX WARN: Removed duplicated region for block: B:40:0x00fe A[Catch: Throwable -> 0x02a0, all -> 0x02c0, TryCatch #0 {all -> 0x02c0, blocks: (B:11:0x000d, B:14:0x0017, B:16:0x001d, B:19:0x0022, B:21:0x0048, B:22:0x0061, B:24:0x0066, B:26:0x0087, B:28:0x0090, B:30:0x009e, B:32:0x00a4, B:34:0x00b2, B:36:0x00cc, B:37:0x00d0, B:38:0x00ed, B:40:0x00fe, B:41:0x0190, B:43:0x01a2, B:45:0x01aa, B:47:0x01e0, B:48:0x01ed, B:49:0x024c, B:50:0x027a, B:53:0x0280, B:55:0x01f2, B:56:0x0200, B:58:0x0208, B:60:0x023e, B:61:0x00d4, B:63:0x00dc, B:64:0x0107, B:66:0x0132, B:67:0x0166, B:69:0x0188, B:71:0x014b, B:73:0x0153, B:84:0x0071, B:86:0x0082, B:88:0x02a7), top: B:8:0x0006 }] */
    /* JADX WARN: Type inference failed for: r0v0, types: [android.database.Cursor, android.database.sqlite.SQLiteDatabase] */
    /* JADX WARN: Type inference failed for: r0v1, types: [android.database.Cursor] */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final synchronized void a(Context context, String str) throws Exception {
        SQLiteDatabase sQLiteDatabase;
        JSONObject jSONObject;
        JSONObject jSONObject2;
        StringBuilder sb;
        String str2;
        if (context == null) {
            return;
        }
        ?? r0 = 0;
        r0 = 0;
        try {
            try {
                try {
                    sQLiteDatabase = context.openOrCreateDatabase("hmdb", 0, null);
                    try {
                        if (!b(sQLiteDatabase, "hist")) {
                            if (sQLiteDatabase != null && sQLiteDatabase.isOpen()) {
                                sQLiteDatabase.close();
                            }
                            return;
                        }
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append("SELECT feature, nb, loc FROM ");
                        sb2.append("hist");
                        sb2.append(this.b);
                        long a = asf.a() - 86400000;
                        sb2.append(" WHERE time > ");
                        sb2.append(a);
                        if (str != null) {
                            sb2.append(" and feature = '");
                            sb2.append(str + "'");
                        }
                        sb2.append(" ORDER BY time ASC;");
                        try {
                            r0 = sQLiteDatabase.rawQuery(sb2.toString(), null);
                        } catch (Throwable th) {
                            asj.b(th, "DB", "fetchHist");
                            String message = th.getMessage();
                            if (!TextUtils.isEmpty(message)) {
                                message.contains("no such table");
                            }
                        }
                        StringBuilder sb3 = new StringBuilder();
                        if (this.c == null) {
                            this.c = arn.a("MD5", context.getPackageName());
                        }
                        if (r0 != 0 && r0.moveToFirst()) {
                            do {
                                if (r0.getString(0).startsWith("{")) {
                                    jSONObject2 = new JSONObject(r0.getString(0));
                                    sb3.delete(0, sb3.length());
                                    if (TextUtils.isEmpty(r0.getString(1))) {
                                        if (asf.f(jSONObject2, "mmac")) {
                                            sb3.append(bkm.dbu);
                                            sb3.append(jSONObject2.getString("mmac"));
                                            str2 = ",access";
                                        }
                                        jSONObject = new JSONObject(r0.getString(2));
                                        if (asf.f(jSONObject, "type")) {
                                            jSONObject.put("type", "new");
                                        }
                                    } else {
                                        str2 = r0.getString(1);
                                    }
                                    sb3.append(str2);
                                    jSONObject = new JSONObject(r0.getString(2));
                                    if (asf.f(jSONObject, "type")) {
                                    }
                                } else {
                                    JSONObject jSONObject3 = new JSONObject(new String(arn.e(asw.b(r0.getString(0)), this.c), "UTF-8"));
                                    sb3.delete(0, sb3.length());
                                    if (!TextUtils.isEmpty(r0.getString(1))) {
                                        sb3.append(new String(arn.e(asw.b(r0.getString(1)), this.c), "UTF-8"));
                                    } else if (asf.f(jSONObject3, "mmac")) {
                                        sb3.append(bkm.dbu);
                                        sb3.append(jSONObject3.getString("mmac"));
                                        sb3.append(",access");
                                    }
                                    jSONObject = new JSONObject(new String(arn.e(asw.b(r0.getString(2)), this.c), "UTF-8"));
                                    if (asf.f(jSONObject, "type")) {
                                        jSONObject.put("type", "new");
                                    }
                                    jSONObject2 = jSONObject3;
                                }
                                AMapLocationServer aMapLocationServer = new AMapLocationServer("");
                                aMapLocationServer.b(jSONObject);
                                if (asf.f(jSONObject2, "mmac") && asf.f(jSONObject2, "cgi")) {
                                    String str3 = (jSONObject2.getString("cgi") + bkm.dbu) + "network#";
                                    if (jSONObject2.getString("cgi").contains(bkm.dbu)) {
                                        sb = new StringBuilder();
                                        sb.append(str3);
                                        sb.append("cgiwifi");
                                    } else {
                                        sb = new StringBuilder();
                                        sb.append(str3);
                                        sb.append("wifi");
                                    }
                                } else if (asf.f(jSONObject2, "cgi")) {
                                    String str4 = (jSONObject2.getString("cgi") + bkm.dbu) + "network#";
                                    if (jSONObject2.getString("cgi").contains(bkm.dbu)) {
                                        sb = new StringBuilder();
                                        sb.append(str4);
                                        sb.append("cgi");
                                    }
                                }
                                aro.Ws().a(sb.toString() + com.alipay.sdk.sys.a.b + aMapLocationServer.gd() + com.alipay.sdk.sys.a.b + aMapLocationServer.h(), sb3, aMapLocationServer, context, false);
                            } while (r0.moveToNext());
                            sb3.delete(0, sb3.length());
                            sb2.delete(0, sb2.length());
                        }
                        if (r0 != 0) {
                            r0.close();
                        }
                        if (sQLiteDatabase != null && sQLiteDatabase.isOpen()) {
                            sQLiteDatabase.close();
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        asj.b(th, "DB", "fetchHist p2");
                        if (0 != 0) {
                            r0.close();
                        }
                        if (sQLiteDatabase != null && sQLiteDatabase.isOpen()) {
                            sQLiteDatabase.close();
                        }
                    }
                } catch (Throwable th3) {
                    th = th3;
                    if (0 != 0) {
                        r0.close();
                    }
                    if (0 != 0 && r0.isOpen()) {
                        r0.close();
                    }
                    throw th;
                }
            } catch (Throwable th4) {
                th = th4;
                sQLiteDatabase = null;
            }
        } catch (Throwable th5) {
            throw th5;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:19:0x008d A[Catch: all -> 0x0082, Throwable -> 0x0085, TryCatch #8 {all -> 0x0082, Throwable -> 0x0085, blocks: (B:55:0x0077, B:57:0x007d, B:19:0x008d, B:21:0x010a, B:22:0x010d, B:53:0x00d1), top: B:54:0x0077 }] */
    /* JADX WARN: Removed duplicated region for block: B:21:0x010a A[Catch: all -> 0x0082, Throwable -> 0x0085, TryCatch #8 {all -> 0x0082, Throwable -> 0x0085, blocks: (B:55:0x0077, B:57:0x007d, B:19:0x008d, B:21:0x010a, B:22:0x010d, B:53:0x00d1), top: B:54:0x0077 }] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0116 A[Catch: all -> 0x015c, TRY_ENTER, TryCatch #6 {, blocks: (B:3:0x0001, B:7:0x000b, B:24:0x0116, B:26:0x011b, B:28:0x0121, B:36:0x014b, B:38:0x0150, B:40:0x0156, B:41:0x0159, B:46:0x0137, B:48:0x013c, B:50:0x0142), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:53:0x00d1 A[Catch: all -> 0x0082, Throwable -> 0x0085, TryCatch #8 {all -> 0x0082, Throwable -> 0x0085, blocks: (B:55:0x0077, B:57:0x007d, B:19:0x008d, B:21:0x010a, B:22:0x010d, B:53:0x00d1), top: B:54:0x0077 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final synchronized void a(Context context, String str, String str2, long j) throws Exception {
        SQLiteDatabase sQLiteDatabase;
        Cursor cursor;
        SQLiteDatabase sQLiteDatabase2;
        int i;
        if (!TextUtils.isEmpty(str) && context != null) {
            String c = asf.c(str);
            String c2 = asf.c(str2);
            Cursor cursor2 = null;
            try {
                try {
                    StringBuilder sb = new StringBuilder();
                    sQLiteDatabase2 = context.openOrCreateDatabase("hmdb", 0, null);
                    try {
                        sb.append("CREATE TABLE IF NOT EXISTS hm");
                        sb.append(this.b);
                        sb.append(" (hash VARCHAR PRIMARY KEY, num INTEGER, extra VARCHAR, time VARCHAR);");
                        sQLiteDatabase2.execSQL(sb.toString());
                        sb.delete(0, sb.length());
                        sb.append("SELECT num FROM hm");
                        sb.append(this.b);
                        sb.append(" WHERE hash = '");
                        sb.append(c);
                        sb.append("';");
                        try {
                            cursor = sQLiteDatabase2.rawQuery(sb.toString(), null);
                        } catch (Throwable th) {
                            asj.b(th, "DB", "updateHm");
                            String message = th.getMessage();
                            if (!TextUtils.isEmpty(message)) {
                                message.contains("no such table");
                            }
                            cursor = null;
                        }
                        if (cursor != null) {
                            try {
                                if (cursor.moveToNext()) {
                                    i = cursor.getInt(0);
                                    if (i <= 0) {
                                        ContentValues contentValues = new ContentValues();
                                        contentValues.put("num", Integer.valueOf(i + 1));
                                        contentValues.put(SonicSession.WEB_RESPONSE_EXTRA, c2);
                                        contentValues.put("time", Long.valueOf(j));
                                        sQLiteDatabase2.update("hm" + this.b, contentValues, "hash = '" + c + "'", null);
                                    } else {
                                        sb.delete(0, sb.length());
                                        sb.append("REPLACE INTO ");
                                        sb.append("hm");
                                        sb.append(this.b);
                                        sb.append(" VALUES (?, ?, ?, ?)");
                                        sQLiteDatabase2.execSQL(sb.toString(), new Object[]{c, 1, c2, Long.valueOf(j)});
                                    }
                                    if (cursor != null) {
                                        cursor.close();
                                    }
                                    sb.delete(0, sb.length());
                                    if (cursor != null) {
                                        cursor.close();
                                    }
                                    if (sQLiteDatabase2 != null && sQLiteDatabase2.isOpen()) {
                                        sQLiteDatabase2.close();
                                    }
                                }
                            } catch (Throwable th2) {
                                th = th2;
                                cursor2 = cursor;
                                asj.b(th, "DB", "updateHm p2");
                                if (cursor2 != null) {
                                    cursor2.close();
                                }
                                if (sQLiteDatabase2 != null && sQLiteDatabase2.isOpen()) {
                                    sQLiteDatabase2.close();
                                }
                                return;
                            }
                        }
                        i = 0;
                        if (i <= 0) {
                        }
                        if (cursor != null) {
                        }
                        sb.delete(0, sb.length());
                        if (cursor != null) {
                        }
                        if (sQLiteDatabase2 != null) {
                            sQLiteDatabase2.close();
                        }
                    } catch (Throwable th3) {
                        th = th3;
                    }
                } catch (Throwable th4) {
                    th = th4;
                    cursor = null;
                    sQLiteDatabase = context;
                }
            } catch (Throwable th5) {
                th = th5;
                sQLiteDatabase = 0;
                cursor = null;
            }
        }
    }

    protected final void a(String str, AMapLocation aMapLocation, StringBuilder sb, Context context) throws Exception {
        SQLiteDatabase sQLiteDatabase;
        if (context == null) {
            return;
        }
        if (this.c == null) {
            this.c = arn.a("MD5", context.getPackageName());
        }
        String a = a(str, sb, context);
        StringBuilder sb2 = new StringBuilder();
        Cursor cursor = null;
        try {
            sQLiteDatabase = context.openOrCreateDatabase("hmdb", 0, null);
            try {
                try {
                    sb2.append("CREATE TABLE IF NOT EXISTS hist");
                    sb2.append(this.b);
                    sb2.append(" (feature VARCHAR PRIMARY KEY, nb VARCHAR, loc VARCHAR, time VARCHAR);");
                    sQLiteDatabase.execSQL(sb2.toString());
                    sb2.delete(0, sb2.length());
                    sb2.append("REPLACE INTO ");
                    sb2.append("hist");
                    sb2.append(this.b);
                    sb2.append(" VALUES (?, ?, ?, ?)");
                    Object[] objArr = new Object[4];
                    objArr[0] = a;
                    objArr[1] = arn.d(sb.toString().getBytes("UTF-8"), this.c);
                    objArr[2] = arn.d(aMapLocation.gh().getBytes("UTF-8"), this.c);
                    objArr[3] = Long.valueOf(aMapLocation.getTime());
                    for (int i = 1; i < objArr.length - 1; i++) {
                        objArr[i] = asw.a((byte[]) objArr[i]);
                    }
                    sQLiteDatabase.execSQL(sb2.toString(), objArr);
                    sb2.delete(0, sb2.length());
                    sb2.append("SELECT COUNT(*) AS total FROM ");
                    sb2.append("hist");
                    sb2.append(this.b);
                    sb2.append(";");
                    Cursor rawQuery = sQLiteDatabase.rawQuery(sb2.toString(), null);
                    if (rawQuery != null) {
                        try {
                            rawQuery.moveToFirst();
                        } catch (Throwable th) {
                            cursor = rawQuery;
                            th = th;
                            if (cursor != null) {
                                cursor.close();
                            }
                            sb2.delete(0, sb2.length());
                            if (sQLiteDatabase != null && sQLiteDatabase.isOpen()) {
                                sQLiteDatabase.close();
                            }
                            throw th;
                        }
                    }
                    if (rawQuery != null) {
                        rawQuery.close();
                    }
                    sb2.delete(0, sb2.length());
                    if (sQLiteDatabase == null || !sQLiteDatabase.isOpen()) {
                        return;
                    }
                    sQLiteDatabase.close();
                } catch (Throwable th2) {
                    th = th2;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (Throwable th4) {
            th = th4;
            sQLiteDatabase = null;
        }
    }
}
