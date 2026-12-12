/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hg
 * 原始类名 : ImportDataTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentProviderOperation;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ProviderInfo;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.net.Uri;
import android.os.Process;
import android.text.TextUtils;
import android.util.ArrayMap;
import android.util.LongSparseArray;
import android.util.SparseBooleanArray;
import com.android.launcher3.LauncherProvider;
import com.android.launcher3.al;
import com.android.launcher3.ba;
import com.android.launcher3.f;
import com.android.launcher3.j;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.HashSet;

/* compiled from: ImportDataTask.java */
/* loaded from: classes3.dex */
public class ImportDataTask {
    private static final String TAG = "ImportDataTask";
    private static final int aiA = 15;
    public static final String aix = "data_import_src_pkg";
    public static final String aiy = "data_import_src_authority";
    private static final int aiz = 6;
    private final Uri aiB;
    private final Uri aiC;
    private int aiD;
    private int aiE;
    private int aiF;
    private final Context mContext;

    private hg(Context context, String str) {
        this.mContext = context;
        this.aiB = Uri.parse("content://" + str + atp.bKk + al.f.xF);
        this.aiC = Uri.parse("content://" + str + atp.bKk + al.d.xF);
    }

    public boolean sk() throws Exception {
        ArrayList<Long> c = hh.c(this.mContext.getContentResolver().query(this.aiB, null, null, null, al.f.Fb));
        hc.d(TAG, "Importing DB from " + this.aiC);
        if (c.isEmpty()) {
            hc.e(TAG, "No data found to import");
            return false;
        }
        this.aiF = 0;
        this.aiE = 0;
        this.aiD = 0;
        ArrayList<ContentProviderOperation> arrayList = new ArrayList<>();
        int size = c.size();
        LongSparseArray<Long> longSparseArray = new LongSparseArray<>(size);
        for (int i = 0; i < size; i++) {
            ContentValues contentValues = new ContentValues();
            contentValues.put(FileDownloadModel.ID, Integer.valueOf(i));
            contentValues.put(al.f.Fb, Integer.valueOf(i));
            longSparseArray.put(c.get(i).longValue(), Long.valueOf(i));
            arrayList.add(ContentProviderOperation.newInsert(al.f.CONTENT_URI).withValues(contentValues).build());
        }
        this.mContext.getContentResolver().applyBatch(LauncherProvider.AUTHORITY, arrayList);
        a(c.get(0).longValue(), longSparseArray);
        com.android.launcher3.model.f.b(this.mContext, this.aiE, this.aiF, this.aiD);
        al.e.a(this.mContext.getContentResolver(), al.e.EN);
        return true;
    }

    /* JADX WARN: Failed to find 'out' block for switch in B:18:0x0173. Please report as an issue. */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0173 A[Catch: all -> 0x0332, Throwable -> 0x03ce, TryCatch #1 {all -> 0x0332, blocks: (B:7:0x00b0, B:8:0x00e3, B:9:0x00e6, B:11:0x014c, B:18:0x0173, B:19:0x0176, B:20:0x01a2, B:24:0x0250, B:25:0x027f, B:27:0x0287, B:28:0x0292, B:29:0x02a0, B:31:0x0308, B:32:0x030f, B:34:0x0317, B:39:0x01bc, B:42:0x01eb, B:43:0x01d1, B:44:0x0228, B:46:0x00ed, B:48:0x00f7, B:49:0x011f, B:50:0x013a), top: B:6:0x00b0 }] */
    /* JADX WARN: Removed duplicated region for block: B:23:0x024e  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x0308 A[Catch: all -> 0x0332, Throwable -> 0x03ce, TryCatch #1 {all -> 0x0332, blocks: (B:7:0x00b0, B:8:0x00e3, B:9:0x00e6, B:11:0x014c, B:18:0x0173, B:19:0x0176, B:20:0x01a2, B:24:0x0250, B:25:0x027f, B:27:0x0287, B:28:0x0292, B:29:0x02a0, B:31:0x0308, B:32:0x030f, B:34:0x0317, B:39:0x01bc, B:42:0x01eb, B:43:0x01d1, B:44:0x0228, B:46:0x00ed, B:48:0x00f7, B:49:0x011f, B:50:0x013a), top: B:6:0x00b0 }] */
    /* JADX WARN: Removed duplicated region for block: B:34:0x0317 A[Catch: all -> 0x0332, Throwable -> 0x03ce, TRY_LEAVE, TryCatch #1 {all -> 0x0332, blocks: (B:7:0x00b0, B:8:0x00e3, B:9:0x00e6, B:11:0x014c, B:18:0x0173, B:19:0x0176, B:20:0x01a2, B:24:0x0250, B:25:0x027f, B:27:0x0287, B:28:0x0292, B:29:0x02a0, B:31:0x0308, B:32:0x030f, B:34:0x0317, B:39:0x01bc, B:42:0x01eb, B:43:0x01d1, B:44:0x0228, B:46:0x00ed, B:48:0x00f7, B:49:0x011f, B:50:0x013a), top: B:6:0x00b0 }] */
    /* JADX WARN: Removed duplicated region for block: B:37:0x030d  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x029c  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0228 A[Catch: all -> 0x0332, Throwable -> 0x03ce, TryCatch #1 {all -> 0x0332, blocks: (B:7:0x00b0, B:8:0x00e3, B:9:0x00e6, B:11:0x014c, B:18:0x0173, B:19:0x0176, B:20:0x01a2, B:24:0x0250, B:25:0x027f, B:27:0x0287, B:28:0x0292, B:29:0x02a0, B:31:0x0308, B:32:0x030f, B:34:0x0317, B:39:0x01bc, B:42:0x01eb, B:43:0x01d1, B:44:0x0228, B:46:0x00ed, B:48:0x00f7, B:49:0x011f, B:50:0x013a), top: B:6:0x00b0 }] */
    /* JADX WARN: Removed duplicated region for block: B:54:0x03d6  */
    /* JADX WARN: Removed duplicated region for block: B:65:? A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void a(long j, LongSparseArray<Long> longSparseArray) throws Exception {
        Throwable th;
        Throwable th2;
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        int i8;
        Intent intent;
        HashSet hashSet;
        ArrayList<ContentProviderOperation> arrayList;
        int i9;
        String l = Long.toString(com.android.launcher3.compat.s.ap(this.mContext).getSerialNumberForUser(Process.myUserHandle()));
        ArrayList<ContentProviderOperation> arrayList2 = new ArrayList<>(15);
        HashSet hashSet2 = new HashSet();
        Cursor query = this.mContext.getContentResolver().query(this.aiC, null, "profileId = ?", new String[]{l}, al.d.Es);
        try {
            try {
                int columnIndexOrThrow = query.getColumnIndexOrThrow(FileDownloadModel.ID);
                int columnIndexOrThrow2 = query.getColumnIndexOrThrow(al.b.INTENT);
                int columnIndexOrThrow3 = query.getColumnIndexOrThrow("title");
                int columnIndexOrThrow4 = query.getColumnIndexOrThrow(al.d.Es);
                int columnIndexOrThrow5 = query.getColumnIndexOrThrow(al.b.ITEM_TYPE);
                int columnIndexOrThrow6 = query.getColumnIndexOrThrow(al.d.EI);
                int columnIndexOrThrow7 = query.getColumnIndexOrThrow(al.d.Ev);
                int columnIndexOrThrow8 = query.getColumnIndexOrThrow(al.d.Ew);
                int columnIndexOrThrow9 = query.getColumnIndexOrThrow(al.d.Ex);
                int columnIndexOrThrow10 = query.getColumnIndexOrThrow(al.d.Ey);
                int columnIndexOrThrow11 = query.getColumnIndexOrThrow(al.d.Ez);
                int columnIndexOrThrow12 = query.getColumnIndexOrThrow(al.d.EJ);
                ArrayList<ContentProviderOperation> arrayList3 = arrayList2;
                int columnIndexOrThrow13 = query.getColumnIndexOrThrow(al.b.ICON);
                int i10 = columnIndexOrThrow3;
                int columnIndexOrThrow14 = query.getColumnIndexOrThrow(al.b.ICON_PACKAGE);
                HashSet hashSet3 = hashSet2;
                int columnIndexOrThrow15 = query.getColumnIndexOrThrow(al.b.ICON_RESOURCE);
                int i11 = columnIndexOrThrow6;
                SparseBooleanArray sparseBooleanArray = new SparseBooleanArray();
                int i12 = columnIndexOrThrow12;
                ContentValues contentValues = new ContentValues();
                int i13 = columnIndexOrThrow13;
                int i14 = 0;
                int i15 = 0;
                while (query.moveToNext()) {
                    try {
                        contentValues.clear();
                        int i16 = columnIndexOrThrow15;
                        int i17 = query.getInt(columnIndexOrThrow);
                        int max = Math.max(i14, i17);
                        int i18 = columnIndexOrThrow;
                        int i19 = query.getInt(columnIndexOrThrow5);
                        int i20 = query.getInt(columnIndexOrThrow4);
                        int i21 = columnIndexOrThrow4;
                        int i22 = columnIndexOrThrow5;
                        long j2 = query.getLong(columnIndexOrThrow7);
                        int i23 = query.getInt(columnIndexOrThrow8);
                        int i24 = query.getInt(columnIndexOrThrow9);
                        int i25 = query.getInt(columnIndexOrThrow10);
                        int i26 = query.getInt(columnIndexOrThrow11);
                        int i27 = columnIndexOrThrow10;
                        switch (i20) {
                            case -101:
                                i = columnIndexOrThrow9;
                                this.aiD = Math.max(this.aiD, ((int) j2) + 1);
                                if (i19 == 4) {
                                    i2 = i19;
                                    i3 = columnIndexOrThrow2;
                                    i4 = columnIndexOrThrow14;
                                    i5 = i12;
                                    i6 = i13;
                                    i7 = i16;
                                    contentValues.put(al.d.RESTORED, (Integer) 7);
                                    i8 = i11;
                                    contentValues.put(al.d.EI, query.getString(i8));
                                    intent = null;
                                } else {
                                    switch (i19) {
                                        case 0:
                                        case 1:
                                            Intent parseUri = Intent.parseUri(query.getString(columnIndexOrThrow2), 0);
                                            if (com.android.launcher3.bf.e(parseUri)) {
                                                i3 = columnIndexOrThrow2;
                                                i7 = i16;
                                                i9 = 0;
                                            } else {
                                                contentValues.put(al.b.ICON_PACKAGE, query.getString(columnIndexOrThrow14));
                                                i3 = columnIndexOrThrow2;
                                                i7 = i16;
                                                contentValues.put(al.b.ICON_RESOURCE, query.getString(i7));
                                                i9 = i19;
                                            }
                                            int i28 = i9;
                                            i4 = columnIndexOrThrow14;
                                            int i29 = i13;
                                            contentValues.put(al.b.ICON, query.getBlob(i29));
                                            i6 = i29;
                                            contentValues.put(al.b.INTENT, parseUri.toUri(0));
                                            i5 = i12;
                                            contentValues.put(al.d.EJ, Integer.valueOf(query.getInt(i5)));
                                            contentValues.put(al.d.RESTORED, (Integer) 1);
                                            i8 = i11;
                                            i2 = i28;
                                            intent = parseUri;
                                            break;
                                        case 2:
                                            sparseBooleanArray.put(i17, true);
                                            i2 = i19;
                                            i3 = columnIndexOrThrow2;
                                            i4 = columnIndexOrThrow14;
                                            intent = new Intent();
                                            i8 = i11;
                                            i5 = i12;
                                            i6 = i13;
                                            i7 = i16;
                                            break;
                                        default:
                                            hc.d(TAG, String.format("Skipping item %d, not a valid type %d", Integer.valueOf(i17), Integer.valueOf(i19)));
                                            i3 = columnIndexOrThrow2;
                                            i4 = columnIndexOrThrow14;
                                            i8 = i11;
                                            i5 = i12;
                                            i6 = i13;
                                            i7 = i16;
                                            i11 = i8;
                                            i12 = i5;
                                            columnIndexOrThrow15 = i7;
                                            break;
                                    }
                                    columnIndexOrThrow = i18;
                                    i14 = max;
                                    columnIndexOrThrow4 = i21;
                                    columnIndexOrThrow5 = i22;
                                    columnIndexOrThrow10 = i27;
                                    columnIndexOrThrow9 = i;
                                    columnIndexOrThrow2 = i3;
                                    columnIndexOrThrow14 = i4;
                                    i13 = i6;
                                }
                                if (i20 != -101) {
                                    hashSet = hashSet3;
                                } else if (intent == null) {
                                    hc.d(TAG, String.format("Skipping item %d, null intent on hotseat", Integer.valueOf(i17)));
                                    i11 = i8;
                                    i12 = i5;
                                    columnIndexOrThrow15 = i7;
                                    columnIndexOrThrow = i18;
                                    i14 = max;
                                    columnIndexOrThrow4 = i21;
                                    columnIndexOrThrow5 = i22;
                                    columnIndexOrThrow10 = i27;
                                    columnIndexOrThrow9 = i;
                                    columnIndexOrThrow2 = i3;
                                    columnIndexOrThrow14 = i4;
                                    i13 = i6;
                                } else {
                                    if (intent.getComponent() != null) {
                                        intent.setPackage(intent.getComponent().getPackageName());
                                    }
                                    hashSet = hashSet3;
                                    hashSet.add(g(intent));
                                }
                                contentValues.put(FileDownloadModel.ID, Integer.valueOf(i17));
                                contentValues.put(al.b.ITEM_TYPE, Integer.valueOf(i2));
                                contentValues.put(al.d.Es, Integer.valueOf(i20));
                                contentValues.put(al.d.Ev, Long.valueOf(j2));
                                contentValues.put(al.d.Ew, Integer.valueOf(i23));
                                contentValues.put(al.d.Ex, Integer.valueOf(i24));
                                contentValues.put(al.d.Ey, Integer.valueOf(i25));
                                contentValues.put(al.d.Ez, Integer.valueOf(i26));
                                int i30 = i10;
                                contentValues.put("title", query.getString(i30));
                                arrayList = arrayList3;
                                arrayList.add(ContentProviderOperation.newInsert(al.d.CONTENT_URI).withValues(contentValues).build());
                                if (i20 < 0) {
                                    i15++;
                                }
                                if (arrayList.size() >= 15) {
                                    this.mContext.getContentResolver().applyBatch(LauncherProvider.AUTHORITY, arrayList);
                                    arrayList.clear();
                                }
                                i11 = i8;
                                i10 = i30;
                                i12 = i5;
                                hashSet3 = hashSet;
                                columnIndexOrThrow15 = i7;
                                arrayList3 = arrayList;
                                columnIndexOrThrow = i18;
                                i14 = max;
                                columnIndexOrThrow4 = i21;
                                columnIndexOrThrow5 = i22;
                                columnIndexOrThrow10 = i27;
                                columnIndexOrThrow9 = i;
                                columnIndexOrThrow2 = i3;
                                columnIndexOrThrow14 = i4;
                                i13 = i6;
                            case -100:
                                Long l2 = longSparseArray.get(j2);
                                if (l2 == null) {
                                    i = columnIndexOrThrow9;
                                    hc.d(TAG, String.format("Skipping item %d, type %d not on a valid screen %d", Integer.valueOf(i17), Integer.valueOf(i19), Long.valueOf(j2)));
                                    i3 = columnIndexOrThrow2;
                                    i4 = columnIndexOrThrow14;
                                    i8 = i11;
                                    i5 = i12;
                                    i6 = i13;
                                    i7 = i16;
                                    i11 = i8;
                                    i12 = i5;
                                    columnIndexOrThrow15 = i7;
                                    columnIndexOrThrow = i18;
                                    i14 = max;
                                    columnIndexOrThrow4 = i21;
                                    columnIndexOrThrow5 = i22;
                                    columnIndexOrThrow10 = i27;
                                    columnIndexOrThrow9 = i;
                                    columnIndexOrThrow2 = i3;
                                    columnIndexOrThrow14 = i4;
                                    i13 = i6;
                                } else {
                                    i = columnIndexOrThrow9;
                                    j2 = l2.longValue();
                                    this.aiE = Math.max(this.aiE, i23 + i25);
                                    this.aiF = Math.max(this.aiF, i24 + i26);
                                    if (i19 == 4) {
                                    }
                                    if (i20 != -101) {
                                    }
                                    contentValues.put(FileDownloadModel.ID, Integer.valueOf(i17));
                                    contentValues.put(al.b.ITEM_TYPE, Integer.valueOf(i2));
                                    contentValues.put(al.d.Es, Integer.valueOf(i20));
                                    contentValues.put(al.d.Ev, Long.valueOf(j2));
                                    contentValues.put(al.d.Ew, Integer.valueOf(i23));
                                    contentValues.put(al.d.Ex, Integer.valueOf(i24));
                                    contentValues.put(al.d.Ey, Integer.valueOf(i25));
                                    contentValues.put(al.d.Ez, Integer.valueOf(i26));
                                    int i302 = i10;
                                    contentValues.put("title", query.getString(i302));
                                    arrayList = arrayList3;
                                    arrayList.add(ContentProviderOperation.newInsert(al.d.CONTENT_URI).withValues(contentValues).build());
                                    if (i20 < 0) {
                                    }
                                    if (arrayList.size() >= 15) {
                                    }
                                    i11 = i8;
                                    i10 = i302;
                                    i12 = i5;
                                    hashSet3 = hashSet;
                                    columnIndexOrThrow15 = i7;
                                    arrayList3 = arrayList;
                                    columnIndexOrThrow = i18;
                                    i14 = max;
                                    columnIndexOrThrow4 = i21;
                                    columnIndexOrThrow5 = i22;
                                    columnIndexOrThrow10 = i27;
                                    columnIndexOrThrow9 = i;
                                    columnIndexOrThrow2 = i3;
                                    columnIndexOrThrow14 = i4;
                                    i13 = i6;
                                }
                                break;
                            default:
                                i = columnIndexOrThrow9;
                                if (!sparseBooleanArray.get(i20)) {
                                    hc.d(TAG, String.format("Skipping item %d, type %d not in a valid folder %d", Integer.valueOf(i17), Integer.valueOf(i19), Integer.valueOf(i20)));
                                    i3 = columnIndexOrThrow2;
                                    i4 = columnIndexOrThrow14;
                                    i8 = i11;
                                    i5 = i12;
                                    i6 = i13;
                                    i7 = i16;
                                    i11 = i8;
                                    i12 = i5;
                                    columnIndexOrThrow15 = i7;
                                    columnIndexOrThrow = i18;
                                    i14 = max;
                                    columnIndexOrThrow4 = i21;
                                    columnIndexOrThrow5 = i22;
                                    columnIndexOrThrow10 = i27;
                                    columnIndexOrThrow9 = i;
                                    columnIndexOrThrow2 = i3;
                                    columnIndexOrThrow14 = i4;
                                    i13 = i6;
                                }
                                if (i19 == 4) {
                                }
                                if (i20 != -101) {
                                }
                                contentValues.put(FileDownloadModel.ID, Integer.valueOf(i17));
                                contentValues.put(al.b.ITEM_TYPE, Integer.valueOf(i2));
                                contentValues.put(al.d.Es, Integer.valueOf(i20));
                                contentValues.put(al.d.Ev, Long.valueOf(j2));
                                contentValues.put(al.d.Ew, Integer.valueOf(i23));
                                contentValues.put(al.d.Ex, Integer.valueOf(i24));
                                contentValues.put(al.d.Ey, Integer.valueOf(i25));
                                contentValues.put(al.d.Ez, Integer.valueOf(i26));
                                int i3022 = i10;
                                contentValues.put("title", query.getString(i3022));
                                arrayList = arrayList3;
                                arrayList.add(ContentProviderOperation.newInsert(al.d.CONTENT_URI).withValues(contentValues).build());
                                if (i20 < 0) {
                                }
                                if (arrayList.size() >= 15) {
                                }
                                i11 = i8;
                                i10 = i3022;
                                i12 = i5;
                                hashSet3 = hashSet;
                                columnIndexOrThrow15 = i7;
                                arrayList3 = arrayList;
                                columnIndexOrThrow = i18;
                                i14 = max;
                                columnIndexOrThrow4 = i21;
                                columnIndexOrThrow5 = i22;
                                columnIndexOrThrow10 = i27;
                                columnIndexOrThrow9 = i;
                                columnIndexOrThrow2 = i3;
                                columnIndexOrThrow14 = i4;
                                i13 = i6;
                                break;
                        }
                    } catch (Throwable th3) {
                        th2 = th3;
                        th = null;
                        if (query != null) {
                        }
                    }
                }
                ArrayList<ContentProviderOperation> arrayList4 = arrayList3;
                HashSet hashSet4 = hashSet3;
                int i31 = i15;
                if (query != null) {
                    query.close();
                }
                hc.d(TAG, i31 + " items imported from external source");
                if (i31 < 6) {
                    throw new Exception("Insufficient data");
                }
                if (!arrayList4.isEmpty()) {
                    this.mContext.getContentResolver().applyBatch(LauncherProvider.AUTHORITY, arrayList4);
                    arrayList4.clear();
                }
                com.android.launcher3.util.n<Object> aE = com.android.launcher3.model.f.aE(this.mContext);
                int i32 = com.android.launcher3.ad.U(this.mContext).numHotseatIcons - 1;
                if (aE.size() < i32) {
                    new R(this.mContext, new ArchTaskExecutor(hashSet4, aE, arrayList4, i14 + 1, i32)).a((SQLiteDatabase) null, new ArrayList<>());
                    this.aiD = ((int) aE.keyAt(aE.size() - 1)) + 1;
                    if (arrayList4.isEmpty()) {
                        return;
                    }
                    this.mContext.getContentResolver().applyBatch(LauncherProvider.AUTHORITY, arrayList4);
                }
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    th2 = th5;
                    th = th4;
                    if (query != null) {
                        throw th2;
                    }
                    if (th == null) {
                        query.close();
                        throw th2;
                    }
                    try {
                        query.close();
                        throw th2;
                    } catch (Throwable th6) {
                        th.addSuppressed(th6);
                        throw th2;
                    }
                }
            }
        } catch (Throwable th7) {
            th = null;
            th2 = th7;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String g(Intent intent) {
        return intent.getComponent() != null ? intent.getComponent().getPackageName() : intent.getPackage();
    }

    public static boolean aH(Context context) throws Exception {
        SharedPreferences af = com.android.launcher3.bf.af(context);
        String string = af.getString(aix, "");
        String string2 = af.getString(aiy, "");
        if (TextUtils.isEmpty(string) || TextUtils.isEmpty(string2)) {
            return false;
        }
        af.edit().remove(aix).remove(aiy).commit();
        if (!al.e.a(context.getContentResolver(), al.e.EO).getBoolean("value", false)) {
            return false;
        }
        for (ProviderInfo providerInfo : context.getPackageManager().queryContentProviders((String) null, context.getApplicationInfo().uid, 0)) {
            if (string.equals(providerInfo.packageName)) {
                if ((providerInfo.applicationInfo.flags & 1) == 0) {
                    return false;
                }
                if (string2.equals(providerInfo.authority) && (TextUtils.isEmpty(providerInfo.readPermission) || context.checkPermission(providerInfo.readPermission, Process.myPid(), Process.myUid()) == 0)) {
                    return new ImportDataTask(context, string2).sk();
                }
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int aI(Context context) {
        return com.android.launcher3.ad.U(context).numHotseatIcons <= 5 ? ba.t.dw_phone_hotseat : ba.t.dw_tablet_hotseat;
    }

    /* compiled from: ImportDataTask.java */
    private static class R extends com.android.launcher3.j {
        public a(Context context, f.d dVar) {
            super(context, null, dVar, context.getResources(), hg.aI(context));
        }

        @Override // com.android.launcher3.j, com.android.launcher3.f
        protected ArrayMap<String, f.g> gR() {
            ArrayMap<String, f.g> arrayMap = new ArrayMap<>();
            arrayMap.put("favorite", new R.a());
            arrayMap.put("shortcut", new R.f(this.mSourceRes));
            arrayMap.put("resolve", new R.e());
            return arrayMap;
        }
    }

    /* compiled from: ImportDataTask.java */
    private static class ArchTaskExecutor implements SafeIterableMap.d {
        private final HashSet<String> aiG;
        private final com.android.launcher3.util.n<Object> aiH;
        private final ArrayList<ContentProviderOperation> aiI;
        private final int aiJ;
        private int aiK;

        b(HashSet<String> hashSet, com.android.launcher3.util.n<Object> nVar, ArrayList<ContentProviderOperation> arrayList, int i, int i2) {
            this.aiG = hashSet;
            this.aiH = nVar;
            this.aiI = arrayList;
            this.aiJ = i2;
            this.aiK = i;
        }

        @Override // com.android.launcher3.f.d
        public long gS() {
            int i = this.aiK;
            this.aiK = i + 1;
            return i;
        }

        @Override // com.android.launcher3.f.d
        public long a(SQLiteDatabase sQLiteDatabase, ContentValues contentValues) {
            if (this.aiH.size() >= this.aiJ) {
                return 0L;
            }
            try {
                Intent parseUri = Intent.parseUri(contentValues.getAsString(al.b.INTENT), 0);
                String g = hg.g(parseUri);
                if (g == null || this.aiG.contains(g)) {
                    return 0L;
                }
                this.aiG.add(g);
                long j = 0;
                while (this.aiH.get(j) != null) {
                    j++;
                }
                this.aiH.put(j, parseUri);
                contentValues.put(al.d.Ev, Long.valueOf(j));
                this.aiI.add(ContentProviderOperation.newInsert(al.d.CONTENT_URI).withValues(contentValues).build());
                return 0L;
            } catch (URISyntaxException unused) {
                return 0L;
            }
        }
    }
}
