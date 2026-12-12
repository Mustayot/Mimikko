package com.tencent.bugly.proguard;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class ae {
    public static boolean a = false;
    private static ae b;
    private static af c;

    private ae(Context context, List<com.tencent.bugly.a> list) {
        c = new af(context, list);
    }

    public static synchronized ae a(Context context, List<com.tencent.bugly.a> list) {
        ae aeVar;
        synchronized (ae.class) {
            if (b == null) {
                b = new ae(context, list);
            }
            aeVar = b;
        }
        return aeVar;
    }

    public static synchronized ae a() {
        ae aeVar;
        synchronized (ae.class) {
            aeVar = b;
        }
        return aeVar;
    }

    public long a(String str, ContentValues contentValues, ad adVar, boolean z) {
        if (!z) {
            a aVar = new a(1, adVar);
            aVar.a(str, contentValues);
            am.a().a(aVar);
            return 0L;
        }
        return a(str, contentValues, adVar);
    }

    public Cursor a(String str, String[] strArr, String str2, String[] strArr2, ad adVar, boolean z) {
        return a(false, str, strArr, str2, strArr2, (String) null, (String) null, (String) null, (String) null, adVar, z);
    }

    public Cursor a(boolean z, String str, String[] strArr, String str2, String[] strArr2, String str3, String str4, String str5, String str6, ad adVar, boolean z2) {
        if (!z2) {
            a aVar = new a(3, adVar);
            aVar.a(z, str, strArr, str2, strArr2, str3, str4, str5, str6);
            am.a().a(aVar);
            return null;
        }
        return a(z, str, strArr, str2, strArr2, str3, str4, str5, str6, adVar);
    }

    public int a(String str, String str2, String[] strArr, ad adVar, boolean z) {
        if (!z) {
            a aVar = new a(2, adVar);
            aVar.a(str, str2, strArr);
            am.a().a(aVar);
            return 0;
        }
        return a(str, str2, strArr, adVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized long a(String str, ContentValues contentValues, ad adVar) {
        long j;
        SQLiteDatabase sQLiteDatabase;
        SQLiteDatabase sQLiteDatabase2 = null;
        j = 0;
        try {
            try {
                try {
                    sQLiteDatabase = c.getWritableDatabase();
                    if (sQLiteDatabase != null && contentValues != null) {
                        try {
                            long replace = sQLiteDatabase.replace(str, FileDownloadModel.ID, contentValues);
                            if (replace >= 0) {
                                an.c("[Database] insert %s success.", str);
                            } else {
                                an.d("[Database] replace %s error.", str);
                            }
                            j = replace;
                        } catch (Throwable th) {
                            th = th;
                            if (adVar != null) {
                                adVar.a(0L);
                            }
                            if (a && sQLiteDatabase != null) {
                                sQLiteDatabase.close();
                            }
                            throw th;
                        }
                    }
                    if (adVar != null) {
                        adVar.a(Long.valueOf(j));
                    }
                    if (a && sQLiteDatabase != null) {
                        sQLiteDatabase.close();
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
            } catch (Throwable th3) {
                th = th3;
                sQLiteDatabase = sQLiteDatabase2;
            }
        } catch (Throwable th4) {
            throw th4;
        }
        return j;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:11:0x0021, code lost:
    
        if (r23 != null) goto L10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x0023, code lost:
    
        r23.a(r2);
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x0033, code lost:
    
        if (r23 != null) goto L10;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized Cursor a(boolean z, String str, String[] strArr, String str2, String[] strArr2, String str3, String str4, String str5, String str6, ad adVar) {
        Cursor cursor;
        try {
            try {
                try {
                    SQLiteDatabase writableDatabase = c.getWritableDatabase();
                    cursor = writableDatabase != null ? writableDatabase.query(z, str, strArr, str2, strArr2, str3, str4, str5, str6) : null;
                } catch (Throwable th) {
                    if (adVar != null) {
                        adVar.a(null);
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                if (!an.a(th2)) {
                    th2.printStackTrace();
                }
            }
        } catch (Throwable th3) {
            throw th3;
        }
        return cursor;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized int a(String str, String str2, String[] strArr, ad adVar) {
        int i;
        i = 0;
        SQLiteDatabase sQLiteDatabase = null;
        try {
            try {
                try {
                    SQLiteDatabase writableDatabase = c.getWritableDatabase();
                    if (writableDatabase != null) {
                        try {
                            i = writableDatabase.delete(str, str2, strArr);
                        } catch (Throwable th) {
                            th = th;
                            sQLiteDatabase = writableDatabase;
                            if (!an.a(th)) {
                                th.printStackTrace();
                            }
                            if (adVar != null) {
                                adVar.a(0);
                            }
                            if (a && sQLiteDatabase != null) {
                                sQLiteDatabase.close();
                            }
                            return i;
                        }
                    }
                    if (adVar != null) {
                        adVar.a(Integer.valueOf(i));
                    }
                    if (a && writableDatabase != null) {
                        writableDatabase.close();
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (Throwable th4) {
            throw th4;
        }
        return i;
    }

    public boolean a(int i, String str, byte[] bArr, ad adVar, boolean z) {
        if (!z) {
            a aVar = new a(4, adVar);
            aVar.a(i, str, bArr);
            am.a().a(aVar);
            return true;
        }
        return a(i, str, bArr, adVar);
    }

    public Map<String, byte[]> a(int i, ad adVar, boolean z) {
        if (!z) {
            a aVar = new a(5, adVar);
            aVar.a(i);
            am.a().a(aVar);
            return null;
        }
        return a(i, adVar);
    }

    public boolean a(int i, String str, ad adVar, boolean z) {
        if (!z) {
            a aVar = new a(6, adVar);
            aVar.a(i, str);
            am.a().a(aVar);
            return false;
        }
        return a(i, str, adVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(int i, String str, byte[] bArr, ad adVar) {
        try {
            try {
                ag agVar = new ag();
                agVar.a = i;
                agVar.f = str;
                agVar.e = System.currentTimeMillis();
                agVar.g = bArr;
                boolean d = d(agVar);
                if (adVar == null) {
                    return d;
                }
                adVar.a(Boolean.valueOf(d));
                return d;
            } catch (Throwable th) {
                if (!an.a(th)) {
                    th.printStackTrace();
                }
                if (adVar != null) {
                    adVar.a(false);
                }
                return false;
            }
        } catch (Throwable th2) {
            if (adVar != null) {
                adVar.a(false);
            }
            throw th2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x0040, code lost:
    
        if (r5 != null) goto L19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x0043, code lost:
    
        return r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x002f, code lost:
    
        r5.a(r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x002d, code lost:
    
        if (r5 != null) goto L19;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Map<String, byte[]> a(int i, ad adVar) {
        HashMap hashMap;
        HashMap hashMap2 = null;
        try {
            try {
                List<ag> c2 = c(i);
                if (c2 != null) {
                    hashMap = new HashMap();
                    try {
                        for (ag agVar : c2) {
                            byte[] bArr = agVar.g;
                            if (bArr != null) {
                                hashMap.put(agVar.f, bArr);
                            }
                        }
                        hashMap2 = hashMap;
                    } catch (Throwable th) {
                        th = th;
                        if (adVar != null) {
                            adVar.a(hashMap);
                        }
                        throw th;
                    }
                }
            } catch (Throwable th2) {
                th = th2;
                hashMap = null;
            }
        } catch (Throwable th3) {
            th = th3;
        }
    }

    public synchronized boolean a(ag agVar) {
        SQLiteDatabase sQLiteDatabase;
        if (agVar == null) {
            return false;
        }
        SQLiteDatabase sQLiteDatabase2 = null;
        try {
            try {
                sQLiteDatabase = c.getWritableDatabase();
                if (sQLiteDatabase != null) {
                    try {
                        ContentValues b2 = b(agVar);
                        if (b2 != null) {
                            long replace = sQLiteDatabase.replace("t_lr", FileDownloadModel.ID, b2);
                            if (replace < 0) {
                                if (a && sQLiteDatabase != null) {
                                    sQLiteDatabase.close();
                                }
                                return false;
                            }
                            an.c("[Database] insert %s success.", "t_lr");
                            agVar.a = replace;
                            if (a && sQLiteDatabase != null) {
                                sQLiteDatabase.close();
                            }
                            return true;
                        }
                    } catch (Throwable th) {
                        th = th;
                        sQLiteDatabase2 = sQLiteDatabase;
                        if (!an.a(th)) {
                            th.printStackTrace();
                        }
                        if (a && sQLiteDatabase2 != null) {
                            sQLiteDatabase2.close();
                        }
                        return false;
                    }
                }
                if (a && sQLiteDatabase != null) {
                    sQLiteDatabase.close();
                }
                return false;
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Throwable th3) {
            th = th3;
            sQLiteDatabase = sQLiteDatabase2;
        }
    }

    private synchronized boolean d(ag agVar) {
        SQLiteDatabase sQLiteDatabase;
        if (agVar == null) {
            return false;
        }
        SQLiteDatabase sQLiteDatabase2 = null;
        try {
            try {
                sQLiteDatabase = c.getWritableDatabase();
                if (sQLiteDatabase != null) {
                    try {
                        ContentValues c2 = c(agVar);
                        if (c2 != null) {
                            long replace = sQLiteDatabase.replace("t_pf", FileDownloadModel.ID, c2);
                            if (replace < 0) {
                                if (a && sQLiteDatabase != null) {
                                    sQLiteDatabase.close();
                                }
                                return false;
                            }
                            an.c("[Database] insert %s success.", "t_pf");
                            agVar.a = replace;
                            if (a && sQLiteDatabase != null) {
                                sQLiteDatabase.close();
                            }
                            return true;
                        }
                    } catch (Throwable th) {
                        th = th;
                        sQLiteDatabase2 = sQLiteDatabase;
                        if (!an.a(th)) {
                            th.printStackTrace();
                        }
                        if (a && sQLiteDatabase2 != null) {
                            sQLiteDatabase2.close();
                        }
                        return false;
                    }
                }
                if (a && sQLiteDatabase != null) {
                    sQLiteDatabase.close();
                }
                return false;
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Throwable th3) {
            th = th3;
            sQLiteDatabase = sQLiteDatabase2;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:51:0x00cc A[Catch: all -> 0x00de, TRY_LEAVE, TryCatch #4 {all -> 0x00de, blocks: (B:20:0x0048, B:21:0x0052, B:23:0x0059, B:33:0x005f, B:26:0x0063, B:30:0x0080, B:36:0x0088, B:38:0x0092, B:49:0x00c6, B:51:0x00cc), top: B:19:0x0048 }] */
    /* JADX WARN: Removed duplicated region for block: B:54:0x00d1 A[Catch: all -> 0x00f0, TRY_ENTER, TryCatch #0 {, blocks: (B:3:0x0001, B:11:0x003a, B:12:0x003d, B:15:0x0043, B:41:0x00b7, B:42:0x00ba, B:45:0x00c0, B:54:0x00d1, B:55:0x00d4, B:58:0x00da, B:61:0x00e1, B:62:0x00e4, B:65:0x00ea, B:66:0x00ed), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:61:0x00e1 A[Catch: all -> 0x00f0, TryCatch #0 {, blocks: (B:3:0x0001, B:11:0x003a, B:12:0x003d, B:15:0x0043, B:41:0x00b7, B:42:0x00ba, B:45:0x00c0, B:54:0x00d1, B:55:0x00d4, B:58:0x00da, B:61:0x00e1, B:62:0x00e4, B:65:0x00ea, B:66:0x00ed), top: B:2:0x0001 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized List<ag> a(int i) {
        String str;
        Throwable th;
        Cursor cursor;
        Throwable th2;
        SQLiteDatabase writableDatabase = c.getWritableDatabase();
        if (writableDatabase != null) {
            if (i >= 0) {
                try {
                    str = "_tp = " + i;
                } catch (Throwable th3) {
                    th = th3;
                    cursor = null;
                    if (cursor != null) {
                    }
                    if (a) {
                        writableDatabase.close();
                    }
                    throw th;
                }
            } else {
                str = null;
            }
            cursor = writableDatabase.query("t_lr", null, str, null, null, null, null);
            if (cursor == null) {
                if (cursor != null) {
                    cursor.close();
                }
                if (a && writableDatabase != null) {
                    writableDatabase.close();
                }
                return null;
            }
            try {
                try {
                    StringBuilder sb = new StringBuilder();
                    ArrayList arrayList = new ArrayList();
                    while (cursor.moveToNext()) {
                        ag a2 = a(cursor);
                        if (a2 != null) {
                            arrayList.add(a2);
                        } else {
                            try {
                                long j = cursor.getLong(cursor.getColumnIndex(FileDownloadModel.ID));
                                sb.append(" or ");
                                sb.append(FileDownloadModel.ID);
                                sb.append(" = ");
                                sb.append(j);
                            } catch (Throwable unused) {
                                an.d("[Database] unknown id.", new Object[0]);
                            }
                        }
                    }
                    String sb2 = sb.toString();
                    if (sb2.length() > 0) {
                        an.d("[Database] deleted %s illegal data %d", "t_lr", Integer.valueOf(writableDatabase.delete("t_lr", sb2.substring(" or ".length()), null)));
                    }
                    if (cursor != null) {
                        cursor.close();
                    }
                    if (a && writableDatabase != null) {
                        writableDatabase.close();
                    }
                    return arrayList;
                } catch (Throwable th4) {
                    th2 = th4;
                    if (!an.a(th2)) {
                        th2.printStackTrace();
                    }
                    if (cursor != null) {
                        cursor.close();
                    }
                    if (a && writableDatabase != null) {
                        writableDatabase.close();
                    }
                    return null;
                }
            } catch (Throwable th5) {
                th = th5;
                if (cursor != null) {
                    cursor.close();
                }
                if (a && writableDatabase != null) {
                    writableDatabase.close();
                }
                throw th;
            }
        }
        return null;
    }

    public synchronized void a(List<ag> list) {
        if (list != null) {
            if (list.size() != 0) {
                SQLiteDatabase writableDatabase = c.getWritableDatabase();
                if (writableDatabase != null) {
                    StringBuilder sb = new StringBuilder();
                    for (ag agVar : list) {
                        sb.append(" or ");
                        sb.append(FileDownloadModel.ID);
                        sb.append(" = ");
                        sb.append(agVar.a);
                    }
                    String sb2 = sb.toString();
                    if (sb2.length() > 0) {
                        sb2 = sb2.substring(" or ".length());
                    }
                    sb.setLength(0);
                    try {
                        try {
                            an.c("[Database] deleted %s data %d", "t_lr", Integer.valueOf(writableDatabase.delete("t_lr", sb2, null)));
                        } finally {
                            if (a) {
                                writableDatabase.close();
                            }
                        }
                    } catch (Throwable th) {
                        if (!an.a(th)) {
                            th.printStackTrace();
                        }
                        if (a) {
                        }
                    }
                }
            }
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x0041, code lost:
    
        if (r0 != null) goto L17;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized void b(int i) {
        String str;
        SQLiteDatabase writableDatabase = c.getWritableDatabase();
        if (writableDatabase != null) {
            if (i >= 0) {
                try {
                    try {
                        str = "_tp = " + i;
                    } catch (Throwable th) {
                        if (!an.a(th)) {
                            th.printStackTrace();
                        }
                        if (a && writableDatabase != null) {
                            writableDatabase.close();
                        }
                    }
                } catch (Throwable th2) {
                    if (a && writableDatabase != null) {
                        writableDatabase.close();
                    }
                    throw th2;
                }
            } else {
                str = null;
            }
            an.c("[Database] deleted %s data %d", "t_lr", Integer.valueOf(writableDatabase.delete("t_lr", str, null)));
            if (a) {
            }
        }
    }

    protected ContentValues b(ag agVar) {
        if (agVar == null) {
            return null;
        }
        try {
            ContentValues contentValues = new ContentValues();
            if (agVar.a > 0) {
                contentValues.put(FileDownloadModel.ID, Long.valueOf(agVar.a));
            }
            contentValues.put("_tp", Integer.valueOf(agVar.b));
            contentValues.put("_pc", agVar.c);
            contentValues.put("_th", agVar.d);
            contentValues.put("_tm", Long.valueOf(agVar.e));
            if (agVar.g != null) {
                contentValues.put("_dt", agVar.g);
            }
            return contentValues;
        } catch (Throwable th) {
            if (!an.a(th)) {
                th.printStackTrace();
            }
            return null;
        }
    }

    protected ag a(Cursor cursor) {
        if (cursor == null) {
            return null;
        }
        try {
            ag agVar = new ag();
            agVar.a = cursor.getLong(cursor.getColumnIndex(FileDownloadModel.ID));
            agVar.b = cursor.getInt(cursor.getColumnIndex("_tp"));
            agVar.c = cursor.getString(cursor.getColumnIndex("_pc"));
            agVar.d = cursor.getString(cursor.getColumnIndex("_th"));
            agVar.e = cursor.getLong(cursor.getColumnIndex("_tm"));
            agVar.g = cursor.getBlob(cursor.getColumnIndex("_dt"));
            return agVar;
        } catch (Throwable th) {
            if (!an.a(th)) {
                th.printStackTrace();
            }
            return null;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:10:0x00d3, code lost:
    
        r1.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:62:0x00f0, code lost:
    
        if (r1 != null) goto L46;
     */
    /* JADX WARN: Code restructure failed: missing block: B:9:0x00d1, code lost:
    
        if (r1 != null) goto L46;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private synchronized List<ag> c(int i) {
        SQLiteDatabase sQLiteDatabase;
        Cursor cursor;
        Cursor cursor2;
        try {
            try {
                try {
                    sQLiteDatabase = c.getWritableDatabase();
                } catch (Throwable th) {
                    th = th;
                }
            } catch (Throwable th2) {
                th = th2;
                sQLiteDatabase = null;
                cursor = null;
            }
            if (sQLiteDatabase == null) {
                if (a) {
                }
                return null;
            }
            try {
                String str = "_id = " + i;
                cursor2 = sQLiteDatabase.query("t_pf", null, str, null, null, null, null);
                if (cursor2 == null) {
                    if (cursor2 != null) {
                        cursor2.close();
                    }
                    if (a && sQLiteDatabase != null) {
                        sQLiteDatabase.close();
                    }
                    return null;
                }
                try {
                    StringBuilder sb = new StringBuilder();
                    ArrayList arrayList = new ArrayList();
                    while (cursor2.moveToNext()) {
                        ag b2 = b(cursor2);
                        if (b2 != null) {
                            arrayList.add(b2);
                        } else {
                            try {
                                String string = cursor2.getString(cursor2.getColumnIndex("_tp"));
                                sb.append(" or ");
                                sb.append("_tp");
                                sb.append(" = ");
                                sb.append(string);
                            } catch (Throwable unused) {
                                an.d("[Database] unknown id.", new Object[0]);
                            }
                        }
                    }
                    if (sb.length() > 0) {
                        sb.append(" and ");
                        sb.append(FileDownloadModel.ID);
                        sb.append(" = ");
                        sb.append(i);
                        an.d("[Database] deleted %s illegal data %d.", "t_pf", Integer.valueOf(sQLiteDatabase.delete("t_pf", str.substring(" or ".length()), null)));
                    }
                    if (cursor2 != null) {
                        cursor2.close();
                    }
                    if (a && sQLiteDatabase != null) {
                        sQLiteDatabase.close();
                    }
                    return arrayList;
                } catch (Throwable th3) {
                    th = th3;
                    if (!an.a(th)) {
                        th.printStackTrace();
                    }
                    if (cursor2 != null) {
                        cursor2.close();
                    }
                    if (a) {
                    }
                    return null;
                }
            } catch (Throwable th4) {
                th = th4;
                cursor = null;
                if (cursor != null) {
                    cursor.close();
                }
                if (a && sQLiteDatabase != null) {
                    sQLiteDatabase.close();
                }
                throw th;
            }
        } catch (Throwable th5) {
            throw th5;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized boolean a(int i, String str, ad adVar) {
        boolean z;
        SQLiteDatabase sQLiteDatabase;
        String str2;
        SQLiteDatabase sQLiteDatabase2 = null;
        z = false;
        try {
            try {
                try {
                    sQLiteDatabase = c.getWritableDatabase();
                    if (sQLiteDatabase != null) {
                        try {
                            if (ap.a(str)) {
                                str2 = "_id = " + i;
                            } else {
                                str2 = "_id = " + i + " and _tp = \"" + str + "\"";
                            }
                            int delete = sQLiteDatabase.delete("t_pf", str2, null);
                            an.c("[Database] deleted %s data %d", "t_pf", Integer.valueOf(delete));
                            if (delete > 0) {
                                z = true;
                            }
                        } catch (Throwable th) {
                            th = th;
                            if (adVar != null) {
                                adVar.a(false);
                            }
                            if (a && sQLiteDatabase != null) {
                                sQLiteDatabase.close();
                            }
                            throw th;
                        }
                    }
                    if (adVar != null) {
                        adVar.a(Boolean.valueOf(z));
                    }
                    if (a && sQLiteDatabase != null) {
                        sQLiteDatabase.close();
                    }
                } catch (Throwable th2) {
                    th = th2;
                    sQLiteDatabase = null;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (Throwable th4) {
            throw th4;
        }
        return z;
    }

    protected ContentValues c(ag agVar) {
        if (agVar == null || ap.a(agVar.f)) {
            return null;
        }
        try {
            ContentValues contentValues = new ContentValues();
            if (agVar.a > 0) {
                contentValues.put(FileDownloadModel.ID, Long.valueOf(agVar.a));
            }
            contentValues.put("_tp", agVar.f);
            contentValues.put("_tm", Long.valueOf(agVar.e));
            if (agVar.g != null) {
                contentValues.put("_dt", agVar.g);
            }
            return contentValues;
        } catch (Throwable th) {
            if (!an.a(th)) {
                th.printStackTrace();
            }
            return null;
        }
    }

    protected ag b(Cursor cursor) {
        if (cursor == null) {
            return null;
        }
        try {
            ag agVar = new ag();
            agVar.a = cursor.getLong(cursor.getColumnIndex(FileDownloadModel.ID));
            agVar.e = cursor.getLong(cursor.getColumnIndex("_tm"));
            agVar.f = cursor.getString(cursor.getColumnIndex("_tp"));
            agVar.g = cursor.getBlob(cursor.getColumnIndex("_dt"));
            return agVar;
        } catch (Throwable th) {
            if (!an.a(th)) {
                th.printStackTrace();
            }
            return null;
        }
    }

    /* compiled from: BUGLY */
    class a extends Thread {
        private int b;
        private ad c;
        private String d;
        private ContentValues e;
        private boolean f;
        private String[] g;
        private String h;
        private String[] i;
        private String j;
        private String k;
        private String l;
        private String m;
        private String n;
        private String[] o;
        private int p;
        private String q;
        private byte[] r;

        public a(int i, ad adVar) {
            this.b = i;
            this.c = adVar;
        }

        public void a(String str, ContentValues contentValues) {
            this.d = str;
            this.e = contentValues;
        }

        public void a(boolean z, String str, String[] strArr, String str2, String[] strArr2, String str3, String str4, String str5, String str6) {
            this.f = z;
            this.d = str;
            this.g = strArr;
            this.h = str2;
            this.i = strArr2;
            this.j = str3;
            this.k = str4;
            this.l = str5;
            this.m = str6;
        }

        public void a(String str, String str2, String[] strArr) {
            this.d = str;
            this.n = str2;
            this.o = strArr;
        }

        public void a(int i, String str, byte[] bArr) {
            this.p = i;
            this.q = str;
            this.r = bArr;
        }

        public void a(int i) {
            this.p = i;
        }

        public void a(int i, String str) {
            this.p = i;
            this.q = str;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            switch (this.b) {
                case 1:
                    ae.this.a(this.d, this.e, this.c);
                    break;
                case 2:
                    ae.this.a(this.d, this.n, this.o, this.c);
                    break;
                case 3:
                    ae.this.a(this.f, this.d, this.g, this.h, this.i, this.j, this.k, this.l, this.m, this.c);
                    break;
                case 4:
                    ae.this.a(this.p, this.q, this.r, this.c);
                    break;
                case 5:
                    ae.this.a(this.p, this.c);
                    break;
                case 6:
                    ae.this.a(this.p, this.q, this.c);
                    break;
            }
        }
    }
}
