package com.android.launcher3;

import android.R;
import android.content.ComponentName;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Process;
import android.os.SystemClock;
import android.os.UserHandle;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import android.util.Log;
import com.android.launcher3.al;
import com.android.launcher3.ba;
import com.android.launcher3.graphics.LauncherIcons;
import com.umeng.socialize.sina.params.ShareRequestParam;
import def.bfl;
import def.bjm;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.Stack;

/* compiled from: IconCache.java */
/* loaded from: classes.dex */
public class t {
    private static final boolean DEBUG = false;
    private static final String TAG = "Launcher.IconCache";
    private static final int xf = 50;
    public static final String xg = ".";
    private static final boolean xh = false;
    private static final int xi = 5;
    static final Object xj = new Object();
    private final Context mContext;
    private final PackageManager qW;
    private final v xm;
    final com.android.launcher3.compat.s xn;
    private final com.android.launcher3.compat.i xo;
    private final com.android.launcher3.util.j xq;
    private final int xr;
    final c xs;
    int xt;
    final Handler xu;
    private final BitmapFactory.Options xv;
    private final HashMap<UserHandle, Bitmap> xk = new HashMap<>();
    final ap xl = new ap();
    private final HashMap<com.android.launcher3.util.b, b> xp = new HashMap<>(50);

    /* compiled from: IconCache.java */
    public static class b {
        public Bitmap xB;
        public boolean xD;
        public CharSequence title = "";
        public CharSequence xC = "";
    }

    /* compiled from: IconCache.java */
    public interface e {
        void a(ab abVar);
    }

    public t(Context context, y yVar) {
        this.mContext = context;
        bjm.i(TAG, "in IconCache");
        this.qW = context.getPackageManager();
        this.xn = com.android.launcher3.compat.s.ap(this.mContext);
        this.xo = com.android.launcher3.compat.i.an(this.mContext);
        this.xq = com.android.launcher3.util.j.aP(this.mContext);
        this.xr = yVar.yR;
        this.xs = new c(context, yVar.yQ);
        this.xt = yVar.yQ;
        this.xm = (v) bf.a(v.class, context, ba.q.icon_provider_class);
        this.xu = new Handler(LauncherModel.lf());
        this.xv = new BitmapFactory.Options();
        this.xv.inPreferredConfig = Bitmap.Config.RGB_565;
        bjm.i(TAG, "end IconCache");
    }

    private Drawable iA() {
        return a(Resources.getSystem(), bf.Jq ? R.drawable.sym_def_app_icon : R.mipmap.sym_def_app_icon);
    }

    private Drawable a(Resources resources, int i) {
        Drawable drawable;
        try {
            drawable = resources.getDrawableForDensity(i, this.xr);
        } catch (Exception unused) {
            drawable = null;
        }
        return drawable != null ? drawable : iA();
    }

    public Drawable k(String str, int i) {
        Resources resources;
        try {
            resources = this.qW.getResourcesForApplication(str);
        } catch (PackageManager.NameNotFoundException unused) {
            resources = null;
        }
        if (resources != null && i != 0) {
            return a(resources, i);
        }
        return iA();
    }

    public Drawable a(ActivityInfo activityInfo) {
        Resources resources;
        int iconResource;
        try {
            resources = this.qW.getResourcesForApplication(activityInfo.applicationInfo);
        } catch (PackageManager.NameNotFoundException unused) {
            resources = null;
        }
        if (resources != null && (iconResource = activityInfo.getIconResource()) != 0) {
            return a(resources, iconResource);
        }
        return iA();
    }

    public Drawable b(com.android.launcher3.compat.f fVar) {
        return a(fVar, true);
    }

    public Drawable a(com.android.launcher3.compat.f fVar, boolean z) {
        return this.xm.a(this.mContext, fVar, this.xr, z);
    }

    protected Bitmap a(UserHandle userHandle) {
        return LauncherIcons.createBadgedIconBitmap(iA(), userHandle, this.mContext, 26);
    }

    public Bitmap a(Intent intent, UserHandle userHandle) {
        ComponentName component = intent.getComponent();
        if (component == null) {
            return b(userHandle);
        }
        return a(component, com.android.launcher3.util.w.of(this.xo.b(intent, userHandle)), userHandle, true, false).xB;
    }

    public synchronized void b(ComponentName componentName, UserHandle userHandle) {
        this.xp.remove(new com.android.launcher3.util.b(componentName, userHandle));
    }

    private void b(String str, UserHandle userHandle) {
        HashSet hashSet = new HashSet();
        for (com.android.launcher3.util.b bVar : this.xp.keySet()) {
            if (bVar.componentName.getPackageName().equals(str) && bVar.yl.equals(userHandle)) {
                hashSet.add(bVar);
            }
        }
        Iterator it = hashSet.iterator();
        while (it.hasNext()) {
            this.xp.remove((com.android.launcher3.util.b) it.next());
        }
    }

    public synchronized void c(String str, UserHandle userHandle) {
        d(str, userHandle);
        try {
            PackageInfo packageInfo = this.qW.getPackageInfo(str, 8192);
            long serialNumberForUser = this.xn.getSerialNumberForUser(userHandle);
            Iterator<com.android.launcher3.compat.f> it = this.xo.getActivityList(str, userHandle).iterator();
            while (it.hasNext()) {
                a(it.next(), packageInfo, serialNumberForUser, false);
            }
        } catch (PackageManager.NameNotFoundException e2) {
            Log.d(TAG, "Package not found", e2);
        }
    }

    public synchronized void d(String str, UserHandle userHandle) {
        b(str, userHandle);
        long serialNumberForUser = this.xn.getSerialNumberForUser(userHandle);
        this.xs.a("componentName LIKE ? AND profileId = ?", new String[]{str + "/%", Long.toString(serialNumberForUser)});
    }

    public void b(Set<String> set) {
        UserHandle next;
        List<com.android.launcher3.compat.f> activityList;
        this.xu.removeCallbacksAndMessages(xj);
        this.xm.iE();
        Iterator<UserHandle> it = this.xn.getUserProfiles().iterator();
        while (it.hasNext() && (activityList = this.xo.getActivityList(null, (next = it.next()))) != null && !activityList.isEmpty()) {
            a(next, activityList, Process.myUserHandle().equals(next) ? set : Collections.emptySet());
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:48:0x0159  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x018f  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void a(UserHandle userHandle, List<com.android.launcher3.compat.f> list, Set<String> set) {
        Cursor cursor;
        long j;
        Cursor cursor2;
        int i;
        long serialNumberForUser = this.xn.getSerialNumberForUser(userHandle);
        PackageManager packageManager = this.mContext.getPackageManager();
        HashMap hashMap = new HashMap();
        for (PackageInfo packageInfo : packageManager.getInstalledPackages(8192)) {
            hashMap.put(packageInfo.packageName, packageInfo);
        }
        HashMap hashMap2 = new HashMap();
        for (com.android.launcher3.compat.f fVar : list) {
            hashMap2.put(fVar.getComponentName(), fVar);
        }
        HashSet hashSet = new HashSet();
        Stack stack = new Stack();
        try {
            cursor = this.xs.a(new String[]{"rowid", al.a.xH, "lastUpdated", ShareRequestParam.REQ_PARAM_VERSION, "system_state"}, "profileId = ? ", new String[]{Long.toString(serialNumberForUser)});
            try {
                try {
                    int columnIndex = cursor.getColumnIndex(al.a.xH);
                    int columnIndex2 = cursor.getColumnIndex("lastUpdated");
                    int columnIndex3 = cursor.getColumnIndex(ShareRequestParam.REQ_PARAM_VERSION);
                    int columnIndex4 = cursor.getColumnIndex("rowid");
                    int columnIndex5 = cursor.getColumnIndex("system_state");
                    while (cursor.moveToNext()) {
                        ComponentName unflattenFromString = ComponentName.unflattenFromString(cursor.getString(columnIndex));
                        PackageInfo packageInfo2 = (PackageInfo) hashMap.get(unflattenFromString.getPackageName());
                        if (packageInfo2 == null) {
                            i = columnIndex;
                            if (!set.contains(unflattenFromString.getPackageName())) {
                                b(unflattenFromString, userHandle);
                                hashSet.add(Integer.valueOf(cursor.getInt(columnIndex4)));
                            }
                        } else {
                            i = columnIndex;
                            if ((packageInfo2.applicationInfo.flags & 16777216) == 0) {
                                long j2 = cursor.getLong(columnIndex2);
                                int i2 = cursor.getInt(columnIndex3);
                                int i3 = columnIndex2;
                                com.android.launcher3.compat.f fVar2 = (com.android.launcher3.compat.f) hashMap2.remove(unflattenFromString);
                                int i4 = columnIndex3;
                                if (i2 == packageInfo2.versionCode) {
                                    j = serialNumberForUser;
                                    try {
                                        if (j2 == packageInfo2.lastUpdateTime && TextUtils.equals(cursor.getString(columnIndex5), this.xm.ax(packageInfo2.packageName))) {
                                            columnIndex = i;
                                            columnIndex2 = i3;
                                            columnIndex3 = i4;
                                            serialNumberForUser = j;
                                        }
                                    } catch (SQLiteException e2) {
                                        e = e2;
                                        cursor2 = cursor;
                                        try {
                                            Log.d(TAG, "Error reading icon cache", e);
                                            if (cursor2 != null) {
                                                cursor2.close();
                                            }
                                            if (!hashSet.isEmpty()) {
                                            }
                                            if (hashMap2.isEmpty()) {
                                            }
                                            Stack stack2 = new Stack();
                                            stack2.addAll(hashMap2.values());
                                            new f(j, hashMap, stack2, stack).iD();
                                        } catch (Throwable th) {
                                            th = th;
                                            cursor = cursor2;
                                            if (cursor != null) {
                                            }
                                            throw th;
                                        }
                                    }
                                } else {
                                    j = serialNumberForUser;
                                }
                                if (fVar2 == null) {
                                    b(unflattenFromString, userHandle);
                                    hashSet.add(Integer.valueOf(cursor.getInt(columnIndex4)));
                                } else {
                                    stack.add(fVar2);
                                }
                                columnIndex = i;
                                columnIndex2 = i3;
                                columnIndex3 = i4;
                                serialNumberForUser = j;
                            }
                        }
                        columnIndex = i;
                    }
                    j = serialNumberForUser;
                    if (cursor != null) {
                        cursor.close();
                    }
                } catch (Throwable th2) {
                    th = th2;
                    if (cursor != null) {
                        cursor.close();
                    }
                    throw th;
                }
            } catch (SQLiteException e3) {
                e = e3;
                j = serialNumberForUser;
            }
        } catch (SQLiteException e4) {
            e = e4;
            j = serialNumberForUser;
            cursor2 = null;
        } catch (Throwable th3) {
            th = th3;
            cursor = null;
        }
        if (!hashSet.isEmpty()) {
            this.xs.a(bf.a("rowid", hashSet), null);
        }
        if (hashMap2.isEmpty() || !stack.isEmpty()) {
            Stack stack22 = new Stack();
            stack22.addAll(hashMap2.values());
            new f(j, hashMap, stack22, stack).iD();
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x002b, code lost:
    
        r1 = new com.android.launcher3.t.b();
        r1.xB = com.android.launcher3.graphics.LauncherIcons.createBadgedIconBitmap(b(r10), r10.oL().getUser(), r9.mContext, r10.getApplicationInfo().targetSdkVersion);
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    synchronized void a(com.android.launcher3.compat.f fVar, PackageInfo packageInfo, long j, boolean z) {
        b bVar;
        com.android.launcher3.util.b bVar2 = new com.android.launcher3.util.b(fVar.getComponentName(), fVar.oL().getUser());
        b bVar3 = null;
        if (!z && (bVar = this.xp.get(bVar2)) != null && !bVar.xD && bVar.xB != null) {
            bVar3 = bVar;
        }
        bVar3.title = fVar.getLabel();
        bVar3.xC = this.xn.a(bVar3.title, fVar.oL().getUser());
        this.xp.put(bVar2, bVar3);
        a(a(bVar3.xB, e(bVar3.xB), bVar3.title.toString(), fVar.getApplicationInfo().packageName), fVar.getComponentName(), packageInfo, j);
    }

    private void a(ContentValues contentValues, ComponentName componentName, PackageInfo packageInfo, long j) {
        contentValues.put(al.a.xH, componentName.flattenToString());
        contentValues.put("profileId", Long.valueOf(j));
        contentValues.put("lastUpdated", Long.valueOf(packageInfo.lastUpdateTime));
        contentValues.put(ShareRequestParam.REQ_PARAM_VERSION, Integer.valueOf(packageInfo.versionCode));
        this.xs.e(contentValues);
    }

    public d a(final e eVar, final ab abVar) {
        Runnable runnable = new Runnable() { // from class: com.android.launcher3.t.1
            @Override // java.lang.Runnable
            public void run() {
                if ((abVar instanceof com.android.launcher3.e) || (abVar instanceof bb)) {
                    t.this.a(abVar, false);
                } else if (abVar instanceof com.android.launcher3.model.l) {
                    t.this.a((com.android.launcher3.model.l) abVar, false);
                }
                t.this.xl.execute(new Runnable() { // from class: com.android.launcher3.t.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        eVar.a(abVar);
                    }
                });
            }
        };
        this.xu.post(runnable);
        return new d(runnable, this.xu);
    }

    public synchronized void c(com.android.launcher3.e eVar) {
        b a2 = a(eVar.componentName, com.android.launcher3.util.w.of(null), eVar.yl, false, eVar.zj);
        if (a2.xB != null && !a(a2.xB, eVar.yl)) {
            a(a2, eVar);
        }
    }

    public synchronized void a(ab abVar, com.android.launcher3.compat.f fVar, boolean z) {
        a(abVar, com.android.launcher3.util.w.of(fVar), false, z);
    }

    public synchronized void a(ab abVar, boolean z) {
        if (abVar.iQ() == null) {
            abVar.zi = b(abVar.yl);
            abVar.title = "";
            abVar.xC = "";
            abVar.zj = false;
        } else {
            a(abVar, (com.android.launcher3.util.w<com.android.launcher3.compat.f>) new a(abVar.getIntent(), abVar.yl), true, z);
        }
    }

    private synchronized void a(@NonNull ab abVar, @NonNull com.android.launcher3.util.w<com.android.launcher3.compat.f> wVar, boolean z, boolean z2) {
        a(a(abVar.iQ(), wVar, abVar.yl, z, z2), abVar);
    }

    public synchronized void a(com.android.launcher3.model.l lVar, boolean z) {
        a(a(lVar.packageName, lVar.yl, z), lVar);
    }

    private void a(b bVar, ab abVar) {
        abVar.title = bf.b(bVar.title);
        abVar.xC = bVar.xC;
        abVar.zi = bVar.xB == null ? b(abVar.yl) : bVar.xB;
        abVar.zj = bVar.xD;
        if (abVar instanceof com.android.launcher3.e) {
            ((com.android.launcher3.e) abVar).aw((String) abVar.title);
        }
    }

    public synchronized Bitmap b(UserHandle userHandle) {
        if (!this.xk.containsKey(userHandle)) {
            this.xk.put(userHandle, a(userHandle));
        }
        return this.xk.get(userHandle);
    }

    public boolean a(Bitmap bitmap, UserHandle userHandle) {
        return this.xk.get(userHandle) == bitmap;
    }

    public Drawable c(Drawable drawable) {
        int i = this.xt;
        Bitmap a2 = bfl.aty().a(this.mContext, (ComponentName) null, drawable, i, i);
        return (a2 == null || a2.isRecycled()) ? drawable : new BitmapDrawable(this.mContext.getResources(), a2);
    }

    public Bitmap d(Bitmap bitmap) {
        int i = this.xt;
        Bitmap a2 = bfl.aty().a(this.mContext, (ComponentName) null, bitmap, i, i);
        return (a2 == null || a2.isRecycled()) ? bitmap : a2;
    }

    protected b a(@NonNull ComponentName componentName, @NonNull com.android.launcher3.util.w<com.android.launcher3.compat.f> wVar, UserHandle userHandle, boolean z, boolean z2) {
        boolean z3;
        b a2;
        com.android.launcher3.util.v.sZ();
        com.android.launcher3.util.b bVar = new com.android.launcher3.util.b(componentName, userHandle);
        b bVar2 = this.xp.get(bVar);
        if (bVar2 == null || (bVar2.xD && !z2)) {
            bVar2 = new b();
            this.xp.put(bVar, bVar2);
            com.android.launcher3.compat.f fVar = null;
            if (a(bVar, bVar2, z2)) {
                z3 = false;
            } else {
                fVar = wVar.get();
                z3 = true;
                if (fVar != null) {
                    bVar2.xB = LauncherIcons.createBadgedIconBitmap(b(fVar), fVar.oL().getUser(), this.mContext, wVar.get().getApplicationInfo().targetSdkVersion);
                } else {
                    if (z && (a2 = a(componentName.getPackageName(), userHandle, false)) != null) {
                        bVar2.xB = a2.xB;
                        bVar2.title = a2.title;
                        bVar2.xC = a2.xC;
                    }
                    if (bVar2.xB == null) {
                        bVar2.xB = b(userHandle);
                    }
                }
            }
            if (TextUtils.isEmpty(bVar2.title)) {
                if (fVar == null && !z3) {
                    fVar = wVar.get();
                }
                if (fVar != null) {
                    bVar2.title = fVar.getLabel();
                    bVar2.xC = this.xn.a(bVar2.title, userHandle);
                }
            }
        }
        return bVar2;
    }

    public synchronized void clear() {
        com.android.launcher3.util.v.sZ();
        this.xs.clear();
    }

    public synchronized void iB() {
        com.android.launcher3.util.v.sZ();
        if (this.xp != null) {
            this.xp.clear();
        }
        this.xs.clear();
    }

    public synchronized void a(String str, UserHandle userHandle, Bitmap bitmap, CharSequence charSequence) {
        b(str, userHandle);
        com.android.launcher3.util.b e2 = e(str, userHandle);
        b bVar = this.xp.get(e2);
        if (bVar == null) {
            bVar = new b();
        }
        if (!TextUtils.isEmpty(charSequence)) {
            bVar.title = charSequence;
        }
        if (bitmap != null) {
            bVar.xB = LauncherIcons.createIconBitmap(bitmap, this.mContext);
        }
        if (!TextUtils.isEmpty(charSequence) && bVar.xB != null) {
            this.xp.put(e2, bVar);
        }
    }

    private static com.android.launcher3.util.b e(String str, UserHandle userHandle) {
        return new com.android.launcher3.util.b(new ComponentName(str, str + "."), userHandle);
    }

    private b a(String str, UserHandle userHandle, boolean z) {
        com.android.launcher3.util.v.sZ();
        com.android.launcher3.util.b e2 = e(str, userHandle);
        b bVar = this.xp.get(e2);
        if (bVar == null || (bVar.xD && !z)) {
            bVar = new b();
            boolean z2 = true;
            if (!a(e2, bVar, z)) {
                try {
                    PackageInfo packageInfo = this.qW.getPackageInfo(str, Process.myUserHandle().equals(userHandle) ? 0 : 8192);
                    ApplicationInfo applicationInfo = packageInfo.applicationInfo;
                    if (applicationInfo == null) {
                        throw new PackageManager.NameNotFoundException("ApplicationInfo is null");
                    }
                    Bitmap createBadgedIconBitmap = LauncherIcons.createBadgedIconBitmap(this.xm.a(this.mContext, applicationInfo), userHandle, this.mContext, applicationInfo.targetSdkVersion);
                    if (this.xq.b(applicationInfo)) {
                        createBadgedIconBitmap = LauncherIcons.badgeWithDrawable(createBadgedIconBitmap, this.mContext.getDrawable(ba.h.ic_instant_app_badge), this.mContext);
                    }
                    Bitmap e3 = e(createBadgedIconBitmap);
                    bVar.title = applicationInfo.loadLabel(this.qW);
                    bVar.xC = this.xn.a(bVar.title, userHandle);
                    bVar.xB = z ? e3 : createBadgedIconBitmap;
                    bVar.xD = z;
                    a(a(createBadgedIconBitmap, e3, bVar.title.toString(), str), e2.componentName, packageInfo, this.xn.getSerialNumberForUser(userHandle));
                } catch (PackageManager.NameNotFoundException unused) {
                    z2 = false;
                }
            }
            if (z2) {
                this.xp.put(e2, bVar);
            }
        }
        return bVar;
    }

    private boolean a(com.android.launcher3.util.b bVar, b bVar2, boolean z) {
        Cursor a2;
        Cursor cursor = null;
        cursor = null;
        try {
            try {
                c cVar = this.xs;
                String[] strArr = new String[2];
                strArr[0] = z ? "icon_low_res" : al.b.ICON;
                strArr[1] = "label";
                a2 = cVar.a(strArr, "componentName = ? AND profileId = ?", new String[]{bVar.componentName.flattenToString(), Long.toString(this.xn.getSerialNumberForUser(bVar.yl))});
            } catch (SQLiteException e2) {
                e = e2;
            }
        } catch (Throwable th) {
            th = th;
        }
        try {
        } catch (SQLiteException e3) {
            e = e3;
            cursor = a2;
            Log.d(TAG, "Error reading icon cache", e);
            if (cursor != null) {
                cursor.close();
            }
            return false;
        } catch (Throwable th2) {
            th = th2;
            cursor = a2;
            if (cursor != null) {
                cursor.close();
            }
            throw th;
        }
        if (!a2.moveToNext()) {
            if (a2 != null) {
                a2.close();
            }
            return false;
        }
        bVar2.xB = a(a2, 0, z ? this.xv : null);
        bVar2.xD = z;
        bVar2.title = a2.getString(1);
        if (bVar2.title == null) {
            bVar2.title = "";
            bVar2.xC = "";
        } else {
            bVar2.xC = this.xn.a(bVar2.title, bVar.yl);
        }
        if (a2 != null) {
            a2.close();
        }
        return true;
    }

    /* compiled from: IconCache.java */
    public static class d {
        private final Handler mHandler;
        private final Runnable mRunnable;

        d(Runnable runnable, Handler handler) {
            this.mRunnable = runnable;
            this.mHandler = handler;
        }

        public void cancel() {
            this.mHandler.removeCallbacks(this.mRunnable);
        }
    }

    /* compiled from: IconCache.java */
    class f implements Runnable {
        private final long xO;
        private final HashMap<String, PackageInfo> xP;
        private final Stack<com.android.launcher3.compat.f> xQ;
        private final Stack<com.android.launcher3.compat.f> xR;
        private final HashSet<String> xS = new HashSet<>();

        f(long j, HashMap<String, PackageInfo> hashMap, Stack<com.android.launcher3.compat.f> stack, Stack<com.android.launcher3.compat.f> stack2) {
            this.xO = j;
            this.xP = hashMap;
            this.xQ = stack;
            this.xR = stack2;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (!this.xR.isEmpty()) {
                com.android.launcher3.compat.f pop = this.xR.pop();
                String packageName = pop.getComponentName().getPackageName();
                t.this.a(pop, this.xP.get(packageName), this.xO, true);
                this.xS.add(packageName);
                if (this.xR.isEmpty() && !this.xS.isEmpty()) {
                    ad.T(t.this.mContext).kx().a(this.xS, t.this.xn.getUserForSerialNumber(this.xO));
                }
                iD();
                return;
            }
            if (this.xQ.isEmpty()) {
                return;
            }
            com.android.launcher3.compat.f pop2 = this.xQ.pop();
            PackageInfo packageInfo = this.xP.get(pop2.getComponentName().getPackageName());
            if (packageInfo != null) {
                t.this.a(pop2, packageInfo, this.xO, false);
            }
            if (this.xQ.isEmpty()) {
                return;
            }
            iD();
        }

        public void iD() {
            t.this.xu.postAtTime(this, t.xj, SystemClock.uptimeMillis() + 1);
        }
    }

    /* compiled from: IconCache.java */
    private static final class c extends com.android.launcher3.util.y {
        private static final String COLUMN_ICON = "icon";
        private static final int DB_VERSION = 18;
        private static final int xE = 18;
        private static final String xF = "icons";
        private static final String xG = "rowid";
        private static final String xH = "componentName";
        private static final String xI = "profileId";
        private static final String xJ = "lastUpdated";
        private static final String xK = "version";
        private static final String xL = "icon_low_res";
        private static final String xM = "label";
        private static final String xN = "system_state";

        public c(Context context, int i) {
            super(context, ai.CB, i + 1179648, xF);
        }

        @Override // com.android.launcher3.util.y
        protected void f(SQLiteDatabase sQLiteDatabase) {
            sQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS icons (componentName TEXT NOT NULL, profileId INTEGER NOT NULL, lastUpdated INTEGER NOT NULL DEFAULT 0, version INTEGER NOT NULL DEFAULT 0, icon BLOB, icon_low_res BLOB, label TEXT, system_state TEXT, PRIMARY KEY (componentName, profileId) );");
        }
    }

    private ContentValues a(Bitmap bitmap, Bitmap bitmap2, String str, String str2) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(al.b.ICON, bf.i(bitmap));
        contentValues.put("icon_low_res", bf.i(bitmap2));
        contentValues.put("label", str);
        contentValues.put("system_state", this.xm.ax(str2));
        return contentValues;
    }

    private Bitmap e(Bitmap bitmap) {
        return Bitmap.createScaledBitmap(bitmap, bitmap.getWidth() / 5, bitmap.getHeight() / 5, true);
    }

    private static Bitmap a(Cursor cursor, int i, BitmapFactory.Options options) {
        byte[] blob = cursor.getBlob(i);
        try {
            return BitmapFactory.decodeByteArray(blob, 0, blob.length, options);
        } catch (Exception unused) {
            return null;
        }
    }

    /* compiled from: IconCache.java */
    private class a extends com.android.launcher3.util.w<com.android.launcher3.compat.f> {
        private final Intent mIntent;
        private final UserHandle xA;

        public a(Intent intent, UserHandle userHandle) {
            this.mIntent = intent;
            this.xA = userHandle;
        }

        @Override // com.android.launcher3.util.w
        /* renamed from: iC, reason: merged with bridge method [inline-methods] */
        public com.android.launcher3.compat.f get() {
            return t.this.xo.b(this.mIntent, this.xA);
        }
    }
}
