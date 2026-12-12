package com.android.launcher3.model;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.util.Log;
import android.util.SparseArray;
import def.hh;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* compiled from: DbDowngradeHelper.java */
/* loaded from: classes.dex */
public class e {
    private static final String TAG = "DbDowngradeHelper";
    private static final String adj = "version";
    private static final String adk = "downgrade_to_";
    private final SparseArray<String[]> adl = new SparseArray<>();
    public final int version;

    private e(int i) {
        this.version = i;
    }

    public void onDowngrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        ArrayList arrayList = new ArrayList();
        for (int i3 = i - 1; i3 >= i2; i3--) {
            String[] strArr = this.adl.get(i3);
            if (strArr == null) {
                throw new SQLiteException("Downgrade path not supported to version " + i3);
            }
            Collections.addAll(arrayList, strArr);
        }
        hh.a aVar = new hh.a(sQLiteDatabase);
        Throwable th = null;
        try {
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                sQLiteDatabase.execSQL((String) it.next());
            }
            aVar.commit();
            aVar.close();
        } catch (Throwable th2) {
            if (0 != 0) {
                try {
                    aVar.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
            } else {
                aVar.close();
            }
            throw th2;
        }
    }

    public static e e(File file) throws JSONException, IOException {
        JSONObject jSONObject = new JSONObject(new String(com.android.launcher3.util.i.f(file)));
        e eVar = new e(jSONObject.getInt("version"));
        for (int i = eVar.version - 1; i > 0; i--) {
            if (jSONObject.has(adk + i)) {
                JSONArray jSONArray = jSONObject.getJSONArray(adk + i);
                String[] strArr = new String[jSONArray.length()];
                for (int i2 = 0; i2 < strArr.length; i2++) {
                    strArr[i2] = jSONArray.getString(i2);
                }
                eVar.adl.put(i, strArr);
            }
        }
        return eVar;
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x002e  */
    /* JADX WARN: Removed duplicated region for block: B:32:? A[Catch: all -> 0x003d, Throwable -> 0x003f, Merged into TryCatch #8 {all -> 0x003d, blocks: (B:11:0x000f, B:15:0x001c, B:26:0x0030, B:23:0x0039, B:30:0x0035, B:24:0x003c, B:40:0x0040), top: B:9:0x000f, outer: #5 }, SYNTHETIC, TRY_LEAVE] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void a(File file, int i, Context context, int i2) {
        Throwable th;
        Throwable th2;
        try {
            if (e(file).version >= i) {
                return;
            }
        } catch (Exception unused) {
        }
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                InputStream openRawResource = context.getResources().openRawResource(i2);
                try {
                    com.android.launcher3.util.i.a(openRawResource, fileOutputStream);
                    if (openRawResource != null) {
                        openRawResource.close();
                    }
                    fileOutputStream.close();
                } catch (Throwable th3) {
                    try {
                        throw th3;
                    } catch (Throwable th4) {
                        th = th3;
                        th2 = th4;
                        if (openRawResource != null) {
                            throw th2;
                        }
                        if (th == null) {
                            openRawResource.close();
                            throw th2;
                        }
                        try {
                            openRawResource.close();
                            throw th2;
                        } catch (Throwable th5) {
                            th.addSuppressed(th5);
                            throw th2;
                        }
                    }
                }
            } finally {
            }
        } catch (IOException e) {
            Log.e(TAG, "Error writing schema file", e);
        }
    }
}
