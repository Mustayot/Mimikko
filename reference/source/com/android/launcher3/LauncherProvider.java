package com.android.launcher3;

import android.annotation.TargetApi;
import android.appwidget.AppWidgetHost;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.ContentProvider;
import android.content.ContentProviderOperation;
import android.content.ContentProviderResult;
import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.OperationApplicationException;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.database.Cursor;
import android.database.SQLException;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.database.sqlite.SQLiteQueryBuilder;
import android.database.sqlite.SQLiteStatement;
import android.net.Uri;
import android.os.Binder;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.Parcelable;
import android.os.Process;
import android.os.UserHandle;
import android.os.UserManager;
import android.text.TextUtils;
import android.util.Log;
import com.android.launcher3.al;
import com.android.launcher3.ba;
import com.android.launcher3.f;
import com.android.launcher3.graphics.IconShapeOverride;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import com.mimikko.common.settings.LauncherProfileState;
import com.tencent.sonic.sdk.SonicSession;
import def.ayc;
import def.bfi;
import def.bgl;
import def.bgp;
import def.bjm;
import def.hc;
import def.hh;
import def.hj;
import java.io.File;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;

/* loaded from: classes.dex */
public class LauncherProvider extends ContentProvider {
    public static String AUTHORITY = "com.android.launcher3.settings".intern();
    private static final String Dg = "downgrade_schema.json";
    public static final int Dh = 27;
    static final String Di = "EMPTY_DATABASE_CREATED";
    private static final String Dj = "workspace.configuration.package.name";
    private static final boolean LOGD = false;
    private static final String TAG = "LauncherProvider";
    private final a Dk = new a();
    private Handler Dl;
    protected b Dm;

    @Override // android.content.ContentProvider
    public void dump(FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        ad kv = ad.kv();
        if (kv == null || !kv.kx().kX()) {
            return;
        }
        kv.kx().a("", fileDescriptor, printWriter, strArr);
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        if (getContext() == null) {
            Log.e(TAG, "in LauncherProvider getContext is null.");
            return false;
        }
        this.Dl = new Handler(this.Dk);
        AUTHORITY = (bgp.V(getContext(), ayc.APPLICATION_ID) + ".settings").intern();
        hc.d(getContext().getApplicationContext().getFilesDir());
        IconShapeOverride.apply(getContext());
        SessionCommitReceiver.ac(getContext());
        return true;
    }

    public void a(aj ajVar) {
        com.android.launcher3.util.v.ta();
        this.Dk.Dt = ajVar;
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        c cVar = new c(uri, null, null);
        if (TextUtils.isEmpty(cVar.Dy)) {
            return "vnd.android.cursor.dir/" + cVar.Dx;
        }
        return "vnd.android.cursor.item/" + cVar.Dx;
    }

    protected synchronized void lj() {
        if (this.Dm == null) {
            this.Dm = new b(getContext(), this.Dl);
            if (hj.aK(getContext())) {
                if (!hj.a(this.Dm)) {
                    this.Dm.i(this.Dm.getWritableDatabase());
                }
                hj.c(getContext(), false);
            }
        }
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        lj();
        c cVar = new c(uri, str, strArr2);
        SQLiteQueryBuilder sQLiteQueryBuilder = new SQLiteQueryBuilder();
        sQLiteQueryBuilder.setTables(cVar.Dx);
        Cursor query = sQLiteQueryBuilder.query(this.Dm.getWritableDatabase(), strArr, cVar.Dy, cVar.Dz, null, null, str2);
        query.setNotificationUri(getContext().getContentResolver(), uri);
        return query;
    }

    static long a(b bVar, SQLiteDatabase sQLiteDatabase, String str, String str2, ContentValues contentValues) {
        if (contentValues == null) {
            throw new RuntimeException("Error: attempting to insert null values");
        }
        if (!contentValues.containsKey(FileDownloadModel.ID)) {
            throw new RuntimeException("Error: attempting to add item without specifying an id");
        }
        bVar.b(str, contentValues);
        return sQLiteDatabase.insert(str, str2, contentValues);
    }

    private void lk() {
        ad kv;
        if (!bf.Jt || Binder.getCallingPid() == Process.myPid() || (kv = ad.kv()) == null) {
            return;
        }
        kv.kx().la();
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues contentValues) {
        lj();
        c cVar = new c(uri);
        if (Binder.getCallingPid() != Process.myPid() && !b(contentValues)) {
            return null;
        }
        SQLiteDatabase writableDatabase = this.Dm.getWritableDatabase();
        c(contentValues);
        long a2 = a(this.Dm, writableDatabase, cVar.Dx, null, contentValues);
        if (a2 < 0) {
            return null;
        }
        Uri withAppendedId = ContentUris.withAppendedId(uri, a2);
        bH();
        if (bf.Jt) {
            lk();
        } else {
            ad kv = ad.kv();
            if (kv != null && SonicSession.OFFLINE_MODE_TRUE.equals(withAppendedId.getQueryParameter("isExternalAdd"))) {
                kv.kx().la();
            }
            String queryParameter = withAppendedId.getQueryParameter("notify");
            if (queryParameter == null || SonicSession.OFFLINE_MODE_TRUE.equals(queryParameter)) {
                getContext().getContentResolver().notifyChange(withAppendedId, null);
            }
        }
        return withAppendedId;
    }

    private boolean b(ContentValues contentValues) {
        SQLiteStatement sQLiteStatement;
        Throwable th;
        contentValues.put(FileDownloadModel.ID, Long.valueOf(this.Dm.gS()));
        Integer asInteger = contentValues.getAsInteger(al.b.ITEM_TYPE);
        if (asInteger != null && asInteger.intValue() == 4 && !contentValues.containsKey(al.d.EH)) {
            AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(getContext());
            ComponentName unflattenFromString = ComponentName.unflattenFromString(contentValues.getAsString(al.d.EI));
            if (unflattenFromString == null) {
                return false;
            }
            try {
                AppWidgetHost lr = this.Dm.lr();
                int allocateAppWidgetId = lr.allocateAppWidgetId();
                contentValues.put(al.d.EH, Integer.valueOf(allocateAppWidgetId));
                if (!appWidgetManager.bindAppWidgetIdIfAllowed(allocateAppWidgetId, unflattenFromString)) {
                    lr.deleteAppWidgetId(allocateAppWidgetId);
                    return false;
                }
            } catch (RuntimeException e) {
                Log.e(TAG, "Failed to initialize external widget", e);
                return false;
            }
        }
        long longValue = contentValues.getAsLong(al.d.Ev).longValue();
        try {
            sQLiteStatement = this.Dm.getWritableDatabase().compileStatement("INSERT OR IGNORE INTO workspaceScreens (_id, screenRank) select ?, (ifnull(MAX(screenRank), -1)+1) from workspaceScreens");
            try {
                sQLiteStatement.bindLong(1, longValue);
                ContentValues contentValues2 = new ContentValues();
                contentValues2.put(FileDownloadModel.ID, Long.valueOf(sQLiteStatement.executeInsert()));
                this.Dm.b(al.f.xF, contentValues2);
                bf.b(sQLiteStatement);
                return true;
            } catch (Exception unused) {
                bf.b(sQLiteStatement);
                return false;
            } catch (Throwable th2) {
                th = th2;
                bf.b(sQLiteStatement);
                throw th;
            }
        } catch (Exception unused2) {
            sQLiteStatement = null;
        } catch (Throwable th3) {
            sQLiteStatement = null;
            th = th3;
        }
    }

    @Override // android.content.ContentProvider
    public int bulkInsert(Uri uri, ContentValues[] contentValuesArr) {
        lj();
        c cVar = new c(uri);
        SQLiteDatabase writableDatabase = this.Dm.getWritableDatabase();
        hh.a aVar = new hh.a(writableDatabase);
        Throwable th = null;
        try {
            int length = contentValuesArr.length;
            for (int i = 0; i < length; i++) {
                c(contentValuesArr[i]);
                if (a(this.Dm, writableDatabase, cVar.Dx, null, contentValuesArr[i]) < 0) {
                    aVar.close();
                    return 0;
                }
            }
            aVar.commit();
            aVar.close();
            bH();
            lk();
            return contentValuesArr.length;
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

    @Override // android.content.ContentProvider
    public ContentProviderResult[] applyBatch(ArrayList<ContentProviderOperation> arrayList) throws OperationApplicationException {
        lj();
        hh.a aVar = new hh.a(this.Dm.getWritableDatabase());
        Throwable th = null;
        try {
            try {
                ContentProviderResult[] applyBatch = super.applyBatch(arrayList);
                aVar.commit();
                lk();
                aVar.close();
                return applyBatch;
            } finally {
            }
        } catch (Throwable th2) {
            if (th != null) {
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

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String str, String[] strArr) {
        lj();
        c cVar = new c(uri, str, strArr);
        SQLiteDatabase writableDatabase = this.Dm.getWritableDatabase();
        if (Binder.getCallingPid() != Process.myPid() && al.d.xF.equalsIgnoreCase(cVar.Dx)) {
            this.Dm.j(this.Dm.getWritableDatabase());
        }
        int delete = writableDatabase.delete(cVar.Dx, cVar.Dy, cVar.Dz);
        if (delete > 0) {
            bH();
            lk();
        }
        return delete;
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        lj();
        c cVar = new c(uri, str, strArr);
        c(contentValues);
        int update = this.Dm.getWritableDatabase().update(cVar.Dx, contentValues, cVar.Dy, cVar.Dz);
        if (update > 0) {
            bH();
        }
        lk();
        return update;
    }

    @Override // android.content.ContentProvider
    public Bundle call(String str, String str2, Bundle bundle) {
        if (Binder.getCallingUid() != Process.myUid()) {
            return null;
        }
        lj();
        switch (str) {
            case "set_extracted_colors_and_wallpaper_id_setting":
                String string = bundle.getString(al.e.EW);
                bf.getPrefs(getContext()).edit().putString(com.android.launcher3.dynamicui.c.XF, string).putInt(com.android.launcher3.dynamicui.c.XG, bundle.getInt(al.e.EX)).apply();
                this.Dl.sendEmptyMessage(2);
                Bundle bundle2 = new Bundle();
                bundle2.putString("value", string);
                break;
            case "clear_empty_db_flag":
                lm();
                break;
            case "get_empty_db_flag":
                Bundle bundle3 = new Bundle();
                bundle3.putBoolean("value", bf.getPrefs(getContext()).getBoolean(Di, false));
                break;
            case "delete_empty_folders":
                Bundle bundle4 = new Bundle();
                bundle4.putSerializable("value", ll());
                break;
            case "generate_new_item_id":
                Bundle bundle5 = new Bundle();
                bundle5.putLong("value", this.Dm.gS());
                break;
            case "generate_new_screen_id":
                Bundle bundle6 = new Bundle();
                bundle6.putLong("value", this.Dm.ls());
                break;
            case "create_empty_db":
                this.Dm.i(this.Dm.getWritableDatabase());
                break;
            case "load_default_favorites":
                ln();
                break;
            case "remove_ghost_widgets":
                this.Dm.j(this.Dm.getWritableDatabase());
                break;
            case "changed_hotseat_drawable":
                this.Dl.sendEmptyMessage(4);
                break;
            case "toggle_scroll_wallpaper":
                this.Dl.sendEmptyMessage(5);
                break;
            case "profile_change":
                Parcelable n = com.mimikko.common.settings.a.n(bundle);
                if (n instanceof LauncherProfileState) {
                    bjm.d(TAG, "call receive profileState=" + ((LauncherProfileState) n));
                    break;
                }
                break;
            case "method_reload_launcher":
                this.Dl.sendEmptyMessage(6);
                break;
        }
        return null;
    }

    /* JADX WARN: Removed duplicated region for block: B:24:0x0050  */
    /* JADX WARN: Removed duplicated region for block: B:34:? A[Catch: all -> 0x005f, Throwable -> 0x0061, SYNTHETIC, TRY_LEAVE, TryCatch #7 {all -> 0x005f, blocks: (B:7:0x0011, B:12:0x002a, B:13:0x002d, B:15:0x0033, B:16:0x003e, B:28:0x0052, B:25:0x005b, B:32:0x0057, B:26:0x005e, B:43:0x0063), top: B:5:0x0011, outer: #0 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private ArrayList<Long> ll() {
        hh.a aVar;
        Cursor query;
        Throwable th;
        Throwable th2;
        ArrayList<Long> arrayList = new ArrayList<>();
        SQLiteDatabase writableDatabase = this.Dm.getWritableDatabase();
        try {
            aVar = new hh.a(writableDatabase);
            try {
                query = writableDatabase.query(al.d.xF, new String[]{FileDownloadModel.ID}, "itemType = 2 AND _id NOT IN (SELECT container FROM favorites)", null, null, null, null);
            } finally {
            }
        } catch (SQLException e) {
            Log.e(TAG, e.getMessage(), e);
            arrayList.clear();
        }
        try {
            hh.a(query, 0, arrayList);
            if (query != null) {
                query.close();
            }
            if (!arrayList.isEmpty()) {
                writableDatabase.delete(al.d.xF, bf.a(FileDownloadModel.ID, arrayList), null);
            }
            aVar.commit();
            aVar.close();
            return arrayList;
        } catch (Throwable th3) {
            try {
                throw th3;
            } catch (Throwable th4) {
                th = th3;
                th2 = th4;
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
                } catch (Throwable th5) {
                    th.addSuppressed(th5);
                    throw th2;
                }
            }
        }
    }

    protected void bH() {
        this.Dl.sendEmptyMessage(1);
    }

    static void c(ContentValues contentValues) {
        contentValues.put(al.c.Er, Long.valueOf(System.currentTimeMillis()));
    }

    private void lm() {
        bf.getPrefs(getContext()).edit().remove(Di).commit();
    }

    private synchronized void ln() {
        au b2;
        Resources resources;
        int identifier;
        if (bf.getPrefs(getContext()).getBoolean(Di, false)) {
            Log.d(TAG, "loading default workspace");
            AppWidgetHost lr = this.Dm.lr();
            f a2 = a(lr);
            if (a2 == null) {
                a2 = f.a(getContext(), lr, this.Dm);
            }
            if (a2 == null && (b2 = au.b(getContext().getPackageManager())) != null && b2.md() && (identifier = (resources = b2.getResources()).getIdentifier(au.Hd, bfi.cRr, b2.getPackageName())) != 0) {
                a2 = new com.mimikko.mimikkoui.launcher3.a(getContext(), lr, this.Dm, resources, identifier);
            }
            boolean z = a2 != null;
            if (a2 == null) {
                a2 = b(lr);
            }
            this.Dm.i(this.Dm.getWritableDatabase());
            if (this.Dm.a(this.Dm.getWritableDatabase(), a2) <= 0 && z) {
                this.Dm.i(this.Dm.getWritableDatabase());
                this.Dm.a(this.Dm.getWritableDatabase(), b(lr));
            }
        }
    }

    private f a(AppWidgetHost appWidgetHost) {
        String string;
        Context context = getContext();
        Bundle applicationRestrictions = ((UserManager) context.getSystemService("user")).getApplicationRestrictions(context.getPackageName());
        if (applicationRestrictions == null || (string = applicationRestrictions.getString(Dj)) == null) {
            return null;
        }
        try {
            return f.a(context, string, context.getPackageManager().getResourcesForApplication(string), appWidgetHost, this.Dm);
        } catch (PackageManager.NameNotFoundException e) {
            Log.e(TAG, "Target package for restricted profile not found", e);
            return null;
        }
    }

    private j b(AppWidgetHost appWidgetHost) {
        y U = ad.U(getContext());
        int i = U.defaultLayoutId;
        if (com.android.launcher3.compat.s.ap(getContext()).isDemoUser() && U.demoModeLayoutId != 0) {
            i = U.demoModeLayoutId;
        }
        return new com.mimikko.mimikkoui.launcher3.a(getContext(), appWidgetHost, this.Dm, getContext().getResources(), i);
    }

    public static class b extends SQLiteOpenHelper implements f.d {
        private final Handler Du;
        private long Dv;
        private long Dw;
        private final Context mContext;

        b(Context context, Handler handler) {
            this(context, handler, ai.Cw);
            if (!aA(al.d.xF) || !aA(al.f.xF)) {
                Log.e(LauncherProvider.TAG, "Tables are missing after onCreate has been called. Trying to recreate");
                a(getWritableDatabase(), true);
                b(getWritableDatabase(), true);
            }
            if (!aA(al.a.En)) {
                c(getWritableDatabase(), true);
            }
            lo();
        }

        public b(Context context, Handler handler, String str) {
            super(new com.android.launcher3.util.s(context), str, (SQLiteDatabase.CursorFactory) null, 27);
            this.Dv = -1L;
            this.Dw = -1L;
            this.mContext = context;
            this.Du = handler;
        }

        protected void lo() {
            if (this.Dv == -1) {
                this.Dv = n(getWritableDatabase());
            }
            if (this.Dw == -1) {
                this.Dw = o(getWritableDatabase());
            }
        }

        private boolean aA(String str) {
            Cursor query = getReadableDatabase().query(true, "sqlite_master", new String[]{"tbl_name"}, "tbl_name = ?", new String[]{str}, null, null, null, null, null);
            try {
                return query.getCount() > 0;
            } finally {
                query.close();
            }
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            this.Dv = 1L;
            this.Dw = 0L;
            a(sQLiteDatabase, true);
            b(sQLiteDatabase, true);
            c(sQLiteDatabase, true);
            this.Dv = n(sQLiteDatabase);
            lp();
        }

        protected void lp() {
            if (this.Du != null) {
                lr().deleteHost();
                this.Du.sendEmptyMessage(3);
            }
            bf.getPrefs(this.mContext).edit().putBoolean(LauncherProvider.Di, true).commit();
            com.android.launcher3.util.q.a(Collections.emptyList(), this.mContext);
        }

        public long lq() {
            return com.android.launcher3.compat.s.ap(this.mContext).getSerialNumberForUser(Process.myUserHandle());
        }

        private void a(SQLiteDatabase sQLiteDatabase, boolean z) {
            al.d.a(sQLiteDatabase, lq(), z);
        }

        private void b(SQLiteDatabase sQLiteDatabase, boolean z) {
            sQLiteDatabase.execSQL("CREATE TABLE " + (z ? " IF NOT EXISTS " : "") + al.f.xF + " (" + FileDownloadModel.ID + " INTEGER PRIMARY KEY," + al.f.Fb + " INTEGER," + al.c.Er + " INTEGER NOT NULL DEFAULT 0);");
        }

        private void c(SQLiteDatabase sQLiteDatabase, boolean z) {
            sQLiteDatabase.execSQL("CREATE TABLE " + (z ? " IF NOT EXISTS " : "") + al.a.En + " (" + al.a.xH + " TEXT NOT NULL, profileId INTEGER NOT NULL, " + al.a.Eo + " INTEGER NOT NULL DEFAULT 0, PRIMARY KEY (" + al.a.xH + ", profileId) );");
        }

        private void g(SQLiteDatabase sQLiteDatabase) {
            sQLiteDatabase.execSQL("DELETE FROM favorites WHERE screen NOT IN (SELECT _id FROM workspaceScreens) AND container = -100");
            sQLiteDatabase.execSQL("DELETE FROM favorites WHERE container <> -100 AND container <> -101 AND container NOT IN (SELECT _id FROM favorites WHERE itemType = 2)");
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onOpen(SQLiteDatabase sQLiteDatabase) {
            super.onOpen(sQLiteDatabase);
            File fileStreamPath = this.mContext.getFileStreamPath(LauncherProvider.Dg);
            if (!fileStreamPath.exists()) {
                h(sQLiteDatabase);
            }
            com.android.launcher3.model.e.a(fileStreamPath, 27, this.mContext, ba.p.downgrade_schema);
            if (Build.VERSION.SDK_INT > 27) {
                try {
                    sQLiteDatabase.disableWriteAheadLogging();
                } catch (IllegalStateException e) {
                    bgl.e(LauncherProvider.TAG, "DatabaseHelper disableWriteAheadLogging e = " + e);
                }
            }
        }

        protected void h(SQLiteDatabase sQLiteDatabase) {
            com.android.launcher3.compat.s ap = com.android.launcher3.compat.s.ap(this.mContext);
            Iterator<UserHandle> it = ap.getUserProfiles().iterator();
            while (it.hasNext()) {
                sQLiteDatabase.execSQL("update favorites set intent = replace(intent, ';l.profile=" + ap.getSerialNumberForUser(it.next()) + ";', ';') where itemType = 0;");
            }
        }

        /* JADX WARN: Code restructure failed: missing block: B:10:0x004c, code lost:
        
            if (d(r4, true) == false) goto L57;
         */
        /* JADX WARN: Code restructure failed: missing block: B:12:0x0053, code lost:
        
            if (l(r4) == false) goto L57;
         */
        /* JADX WARN: Code restructure failed: missing block: B:14:0x005c, code lost:
        
            if (a(r4, com.android.launcher3.al.d.EK, 0) == false) goto L57;
         */
        /* JADX WARN: Code restructure failed: missing block: B:5:0x0039, code lost:
        
            if (a(r4, com.android.launcher3.al.d.RESTORED, 0) == false) goto L57;
         */
        /* JADX WARN: Code restructure failed: missing block: B:8:0x0044, code lost:
        
            if (m(r4) == false) goto L57;
         */
        @Override // android.database.sqlite.SQLiteOpenHelper
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            hh.a aVar;
            Throwable th = null;
            switch (i) {
                case 12:
                    this.Dw = 0L;
                    b(sQLiteDatabase, false);
                case 13:
                    try {
                        aVar = new hh.a(sQLiteDatabase);
                        try {
                            sQLiteDatabase.execSQL("ALTER TABLE favorites ADD COLUMN appWidgetProvider TEXT;");
                            aVar.commit();
                            aVar.close();
                            try {
                                aVar = new hh.a(sQLiteDatabase);
                                try {
                                    sQLiteDatabase.execSQL("ALTER TABLE favorites ADD COLUMN modified INTEGER NOT NULL DEFAULT 0;");
                                    sQLiteDatabase.execSQL("ALTER TABLE workspaceScreens ADD COLUMN modified INTEGER NOT NULL DEFAULT 0;");
                                    aVar.commit();
                                    aVar.close();
                                    break;
                                } finally {
                                    if (th != null) {
                                        try {
                                            aVar.close();
                                        } catch (Throwable th2) {
                                            th.addSuppressed(th2);
                                        }
                                    } else {
                                        aVar.close();
                                    }
                                }
                            } catch (SQLException e) {
                                Log.e(LauncherProvider.TAG, e.getMessage(), e);
                                break;
                            }
                        } finally {
                        }
                    } catch (SQLException e2) {
                        Log.e(LauncherProvider.TAG, e2.getMessage(), e2);
                        break;
                    }
                case 14:
                    aVar = new hh.a(sQLiteDatabase);
                    sQLiteDatabase.execSQL("ALTER TABLE favorites ADD COLUMN modified INTEGER NOT NULL DEFAULT 0;");
                    sQLiteDatabase.execSQL("ALTER TABLE workspaceScreens ADD COLUMN modified INTEGER NOT NULL DEFAULT 0;");
                    aVar.commit();
                    aVar.close();
                    break;
                case 15:
                    break;
                case 16:
                case 17:
                case 18:
                    g(sQLiteDatabase);
                case 19:
                    break;
                case 20:
                    break;
                case 21:
                    break;
                case 22:
                    break;
                case 23:
                case 24:
                    com.android.launcher3.util.q.aQ(this.mContext);
                case 25:
                    k(sQLiteDatabase);
                    return;
                case 26:
                case 27:
                    return;
                default:
                    Log.w(LauncherProvider.TAG, "Destroying all old data.");
                    i(sQLiteDatabase);
                    return;
            }
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onDowngrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            try {
                com.android.launcher3.model.e.e(this.mContext.getFileStreamPath(LauncherProvider.Dg)).onDowngrade(sQLiteDatabase, i, i2);
            } catch (Exception e) {
                Log.d(LauncherProvider.TAG, "Unable to downgrade from: " + i + " to " + i2 + ". Wiping databse.", e);
                i(sQLiteDatabase);
            }
        }

        public void i(SQLiteDatabase sQLiteDatabase) {
            hh.a aVar = new hh.a(sQLiteDatabase);
            Throwable th = null;
            try {
                try {
                    sQLiteDatabase.execSQL("DROP TABLE IF EXISTS favorites");
                    sQLiteDatabase.execSQL("DROP TABLE IF EXISTS workspaceScreens");
                    onCreate(sQLiteDatabase);
                    aVar.commit();
                    aVar.close();
                } finally {
                }
            } catch (Throwable th2) {
                if (th != null) {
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

        @TargetApi(26)
        public void j(SQLiteDatabase sQLiteDatabase) {
            int i;
            AppWidgetHost lr = lr();
            try {
                int[] appWidgetIds = lr.getAppWidgetIds();
                HashSet hashSet = new HashSet();
                try {
                    Cursor query = sQLiteDatabase.query(al.d.xF, new String[]{al.d.EH}, "itemType=4", null, null, null, null);
                    Throwable th = null;
                    while (true) {
                        try {
                            try {
                                if (!query.moveToNext()) {
                                    break;
                                } else {
                                    hashSet.add(Integer.valueOf(query.getInt(0)));
                                }
                            } finally {
                            }
                        } finally {
                        }
                    }
                    if (query != null) {
                        query.close();
                    }
                    for (int i2 : appWidgetIds) {
                        if (!hashSet.contains(Integer.valueOf(i2))) {
                            try {
                                hc.d(LauncherProvider.TAG, "Deleting invalid widget " + i2);
                                lr.deleteAppWidgetId(i2);
                            } catch (RuntimeException unused) {
                            }
                        }
                    }
                } catch (SQLException e) {
                    Log.w(LauncherProvider.TAG, "Error getting widgets list", e);
                }
            } catch (IncompatibleClassChangeError e2) {
                Log.e(LauncherProvider.TAG, "getAppWidgetIds not supported", e2);
            }
        }

        /* JADX WARN: Removed duplicated region for block: B:47:0x0087  */
        /* JADX WARN: Removed duplicated region for block: B:57:? A[Catch: all -> 0x0096, Throwable -> 0x0099, SYNTHETIC, TRY_LEAVE, TryCatch #8 {all -> 0x0096, blocks: (B:7:0x002e, B:33:0x0070, B:51:0x0089, B:48:0x0092, B:55:0x008e, B:49:0x0095), top: B:6:0x002e }] */
        /* JADX WARN: Removed duplicated region for block: B:63:0x00a1  */
        /* JADX WARN: Removed duplicated region for block: B:73:? A[Catch: all -> 0x00b0, Throwable -> 0x00b2, SYNTHETIC, TRY_LEAVE, TryCatch #9 {, blocks: (B:5:0x0006, B:35:0x0075, B:64:0x00ac, B:71:0x00a8, B:65:0x00af), top: B:4:0x0006, outer: #5 }] */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        void k(SQLiteDatabase sQLiteDatabase) {
            Throwable th;
            Throwable th2;
            Throwable th3;
            try {
                hh.a aVar = new hh.a(sQLiteDatabase);
                try {
                    Cursor query = sQLiteDatabase.query(al.d.xF, new String[]{FileDownloadModel.ID, al.b.INTENT}, "itemType=1 AND profileId=" + lq(), null, null, null, null);
                    try {
                        try {
                            SQLiteStatement compileStatement = sQLiteDatabase.compileStatement("UPDATE favorites SET itemType=0 WHERE _id=?");
                            try {
                                int columnIndexOrThrow = query.getColumnIndexOrThrow(FileDownloadModel.ID);
                                int columnIndexOrThrow2 = query.getColumnIndexOrThrow(al.b.INTENT);
                                while (query.moveToNext()) {
                                    try {
                                        if (bf.e(Intent.parseUri(query.getString(columnIndexOrThrow2), 0))) {
                                            compileStatement.bindLong(1, query.getLong(columnIndexOrThrow));
                                            compileStatement.executeUpdateDelete();
                                        }
                                    } catch (URISyntaxException e) {
                                        Log.e(LauncherProvider.TAG, "Unable to parse intent", e);
                                    }
                                }
                                aVar.commit();
                                if (compileStatement != null) {
                                    compileStatement.close();
                                }
                                if (query != null) {
                                    query.close();
                                }
                                aVar.close();
                            } catch (Throwable th4) {
                                th = th4;
                                th3 = null;
                                if (compileStatement != null) {
                                }
                            }
                        } catch (Throwable th5) {
                            th2 = th5;
                            th = null;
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
                    } catch (Throwable th7) {
                        try {
                            throw th7;
                        } catch (Throwable th8) {
                            th = th7;
                            th2 = th8;
                            if (query != null) {
                            }
                        }
                    }
                } finally {
                }
            } catch (SQLException e2) {
                Log.w(LauncherProvider.TAG, "Error deduping shortcuts", e2);
            }
        }

        /* JADX WARN: Removed duplicated region for block: B:31:0x0088  */
        /* JADX WARN: Removed duplicated region for block: B:41:? A[Catch: all -> 0x0097, Throwable -> 0x0099, SYNTHETIC, TRY_LEAVE, TryCatch #7 {, blocks: (B:6:0x0007, B:10:0x002a, B:11:0x002d, B:13:0x003c, B:15:0x0060, B:18:0x0076, B:22:0x006c, B:32:0x0093, B:39:0x008f, B:33:0x0096), top: B:5:0x0007, outer: #3 }] */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public boolean l(SQLiteDatabase sQLiteDatabase) {
            Throwable th;
            try {
                hh.a aVar = new hh.a(sQLiteDatabase);
                try {
                    Cursor query = sQLiteDatabase.query(al.f.xF, new String[]{FileDownloadModel.ID}, null, null, null, null, al.f.Fb);
                    try {
                        ArrayList arrayList = new ArrayList(hh.a(query, 0, new LinkedHashSet()));
                        if (query != null) {
                            query.close();
                        }
                        sQLiteDatabase.execSQL("DROP TABLE IF EXISTS workspaceScreens");
                        b(sQLiteDatabase, false);
                        int size = arrayList.size();
                        for (int i = 0; i < size; i++) {
                            ContentValues contentValues = new ContentValues();
                            contentValues.put(FileDownloadModel.ID, (Long) arrayList.get(i));
                            contentValues.put(al.f.Fb, Integer.valueOf(i));
                            LauncherProvider.c(contentValues);
                            sQLiteDatabase.insertOrThrow(al.f.xF, null, contentValues);
                        }
                        aVar.commit();
                        this.Dw = arrayList.isEmpty() ? 0L : ((Long) Collections.max(arrayList)).longValue();
                        aVar.close();
                        return true;
                    } catch (Throwable th2) {
                        th = th2;
                        th = null;
                        if (query != null) {
                        }
                    }
                } finally {
                }
            } catch (SQLException e) {
                Log.e(LauncherProvider.TAG, e.getMessage(), e);
                return false;
            }
        }

        boolean d(SQLiteDatabase sQLiteDatabase, boolean z) {
            try {
                hh.a aVar = new hh.a(sQLiteDatabase);
                Throwable th = null;
                if (z) {
                    try {
                        try {
                            sQLiteDatabase.execSQL("ALTER TABLE favorites ADD COLUMN rank INTEGER NOT NULL DEFAULT 0;");
                        } finally {
                        }
                    } finally {
                    }
                }
                Cursor rawQuery = sQLiteDatabase.rawQuery("SELECT container, MAX(cellX) FROM favorites WHERE container IN (SELECT _id FROM favorites WHERE itemType = ?) GROUP BY container;", new String[]{Integer.toString(2)});
                while (rawQuery.moveToNext()) {
                    sQLiteDatabase.execSQL("UPDATE favorites SET rank=cellX+(cellY*?) WHERE container=? AND cellX IS NOT NULL AND cellY IS NOT NULL;", new Object[]{Long.valueOf(rawQuery.getLong(1) + 1), Long.valueOf(rawQuery.getLong(0))});
                }
                rawQuery.close();
                aVar.commit();
                aVar.close();
                return true;
            } catch (SQLException e) {
                Log.e(LauncherProvider.TAG, e.getMessage(), e);
                return false;
            }
        }

        private boolean m(SQLiteDatabase sQLiteDatabase) {
            return a(sQLiteDatabase, "profileId", lq());
        }

        private boolean a(SQLiteDatabase sQLiteDatabase, String str, long j) {
            try {
                hh.a aVar = new hh.a(sQLiteDatabase);
                Throwable th = null;
                try {
                    try {
                        sQLiteDatabase.execSQL("ALTER TABLE favorites ADD COLUMN " + str + " INTEGER NOT NULL DEFAULT " + j + ";");
                        aVar.commit();
                        aVar.close();
                        return true;
                    } finally {
                    }
                } finally {
                }
            } catch (SQLException e) {
                Log.e(LauncherProvider.TAG, e.getMessage(), e);
                return false;
            }
        }

        @Override // com.android.launcher3.f.d
        public long gS() {
            if (this.Dv < 0) {
                throw new RuntimeException("Error: max item id was not initialized");
            }
            this.Dv++;
            return this.Dv;
        }

        public AppWidgetHost lr() {
            return new ae(this.mContext);
        }

        @Override // com.android.launcher3.f.d
        public long a(SQLiteDatabase sQLiteDatabase, ContentValues contentValues) {
            return LauncherProvider.a(this, sQLiteDatabase, al.d.xF, null, contentValues);
        }

        public void b(String str, ContentValues contentValues) {
            long longValue = contentValues.getAsLong(FileDownloadModel.ID).longValue();
            if (al.f.xF.equals(str)) {
                this.Dw = Math.max(longValue, this.Dw);
            } else {
                this.Dv = Math.max(longValue, this.Dv);
            }
        }

        private long n(SQLiteDatabase sQLiteDatabase) {
            return LauncherProvider.a(sQLiteDatabase, al.d.xF);
        }

        public long ls() {
            if (this.Dw < 0) {
                throw new RuntimeException("Error: max screen id was not initialized");
            }
            this.Dw++;
            if (this.Dw == 1001) {
                this.Dw++;
            }
            return this.Dw;
        }

        private long o(SQLiteDatabase sQLiteDatabase) {
            return LauncherProvider.a(sQLiteDatabase, al.f.xF);
        }

        int a(SQLiteDatabase sQLiteDatabase, f fVar) {
            ArrayList<Long> arrayList = new ArrayList<>();
            int a = fVar.a(sQLiteDatabase, arrayList);
            Collections.sort(arrayList);
            ContentValues contentValues = new ContentValues();
            Iterator<Long> it = arrayList.iterator();
            int i = 0;
            while (it.hasNext()) {
                Long next = it.next();
                contentValues.clear();
                contentValues.put(FileDownloadModel.ID, next);
                contentValues.put(al.f.Fb, Integer.valueOf(i));
                if (LauncherProvider.a(this, sQLiteDatabase, al.f.xF, null, contentValues) < 0) {
                    throw new RuntimeException("Failed initialize screen tablefrom default layout");
                }
                i++;
            }
            this.Dv = n(sQLiteDatabase);
            this.Dw = o(sQLiteDatabase);
            return a;
        }
    }

    static long a(SQLiteDatabase sQLiteDatabase, String str) {
        Cursor rawQuery = sQLiteDatabase.rawQuery("SELECT MAX(_id) FROM " + str, null);
        long j = (rawQuery == null || !rawQuery.moveToNext()) ? -1L : rawQuery.getLong(0);
        if (rawQuery != null) {
            rawQuery.close();
        }
        if (j != -1) {
            return j;
        }
        throw new RuntimeException("Error: could not query max id in " + str);
    }

    static class c {
        public final String Dx;
        public final String Dy;
        public final String[] Dz;

        c(Uri uri, String str, String[] strArr) {
            if (uri.getPathSegments().size() == 1) {
                this.Dx = uri.getPathSegments().get(0);
                this.Dy = str;
                this.Dz = strArr;
                return;
            }
            if (uri.getPathSegments().size() != 2) {
                throw new IllegalArgumentException("Invalid URI: " + uri);
            }
            if (!TextUtils.isEmpty(str)) {
                throw new UnsupportedOperationException("WHERE clause not supported: " + uri);
            }
            this.Dx = uri.getPathSegments().get(0);
            this.Dy = "_id=" + ContentUris.parseId(uri);
            this.Dz = null;
        }

        c(Uri uri) {
            if (uri.getPathSegments().size() == 1) {
                this.Dx = uri.getPathSegments().get(0);
                this.Dy = null;
                this.Dz = null;
            } else {
                throw new IllegalArgumentException("Invalid URI: " + uri);
            }
        }
    }

    private static class a implements Handler.Callback {
        private static final int Dn = 1;
        private static final int Do = 2;
        private static final int Dp = 3;
        private static final int Dq = 4;
        private static final int Dr = 5;
        private static final int Ds = 6;
        private aj Dt;

        private a() {
        }

        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            if (this.Dt == null) {
                return true;
            }
            switch (message.what) {
                case 1:
                    this.Dt.ja();
                    break;
                case 2:
                    this.Dt.iT();
                    break;
                case 3:
                    this.Dt.iV();
                    break;
                case 4:
                    this.Dt.iW();
                    break;
                case 5:
                    this.Dt.iX();
                    break;
                case 6:
                    this.Dt.iY();
                    break;
            }
            return true;
        }
    }
}
