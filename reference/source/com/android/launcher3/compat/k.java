package com.android.launcher3.compat;

import android.annotation.TargetApi;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ShortcutInfo;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Process;
import android.os.UserHandle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.ArrayMap;
import com.android.launcher3.compat.i;
import com.android.launcher3.compat.q;
import def.bjm;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* compiled from: LauncherAppsCompatVL.java */
@TargetApi(21)
/* loaded from: classes.dex */
public class k extends i {
    private static final String TAG = "LauncherAppsCompatVL";
    protected final LauncherApps Sv;
    private final ArrayMap<i.a, a> Sw = new ArrayMap<>();
    protected final Context mContext;

    k(Context context) {
        this.mContext = context;
        this.Sv = (LauncherApps) context.getSystemService("launcherapps");
    }

    @Override // com.android.launcher3.compat.i
    public List<f> getActivityList(String str, UserHandle userHandle) {
        List<LauncherActivityInfo> activityList = this.Sv.getActivityList(str, userHandle);
        if (activityList.size() == 0) {
            return Collections.emptyList();
        }
        ArrayList arrayList = new ArrayList(activityList.size());
        Iterator<LauncherActivityInfo> it = activityList.iterator();
        while (it.hasNext()) {
            arrayList.add(new h(it.next(), this.mContext.getPackageManager()));
        }
        return arrayList;
    }

    @Override // com.android.launcher3.compat.i
    public f b(Intent intent, UserHandle userHandle) {
        LauncherActivityInfo launcherActivityInfo;
        try {
            launcherActivityInfo = this.Sv.resolveActivity(intent, userHandle);
        } catch (Exception e) {
            bjm.e(TAG, "resolveActivity", e);
            launcherActivityInfo = null;
        }
        if (launcherActivityInfo != null) {
            return new h(launcherActivityInfo, this.mContext.getPackageManager());
        }
        return null;
    }

    @Override // com.android.launcher3.compat.i
    public void a(ComponentName componentName, UserHandle userHandle, Rect rect, Bundle bundle) {
        this.Sv.startMainActivity(componentName, userHandle, rect, bundle);
    }

    @Override // com.android.launcher3.compat.i
    public ApplicationInfo getApplicationInfo(String str, int i, UserHandle userHandle) {
        boolean equals = Process.myUserHandle().equals(userHandle);
        if (!equals && i == 0) {
            List<LauncherActivityInfo> activityList = this.Sv.getActivityList(str, userHandle);
            if (activityList.size() > 0) {
                return activityList.get(0).getApplicationInfo();
            }
            return null;
        }
        try {
            ApplicationInfo applicationInfo = this.mContext.getPackageManager().getApplicationInfo(str, i);
            if (!equals || (applicationInfo.flags & 8388608) != 0) {
                if (applicationInfo.enabled) {
                    return applicationInfo;
                }
            }
            return null;
        } catch (PackageManager.NameNotFoundException unused) {
            return null;
        }
    }

    @Override // com.android.launcher3.compat.i
    public void b(ComponentName componentName, UserHandle userHandle, Rect rect, Bundle bundle) {
        this.Sv.startAppDetailsActivity(componentName, userHandle, rect, bundle);
    }

    @Override // com.android.launcher3.compat.i
    public void a(i.a aVar) {
        a aVar2 = new a(aVar);
        synchronized (this.Sw) {
            this.Sw.put(aVar, aVar2);
        }
        this.Sv.registerCallback(aVar2);
    }

    @Override // com.android.launcher3.compat.i
    public void b(i.a aVar) {
        a remove;
        synchronized (this.Sw) {
            remove = this.Sw.remove(aVar);
        }
        if (remove != null) {
            this.Sv.unregisterCallback(remove);
        }
    }

    @Override // com.android.launcher3.compat.i
    public boolean g(String str, UserHandle userHandle) {
        return this.Sv.isPackageEnabled(str, userHandle);
    }

    @Override // com.android.launcher3.compat.i
    public boolean d(ComponentName componentName, UserHandle userHandle) {
        return this.Sv.isActivityEnabled(componentName, userHandle);
    }

    /* compiled from: LauncherAppsCompatVL.java */
    private static class a extends LauncherApps.Callback {
        private final i.a Sx;

        public a(i.a aVar) {
            this.Sx = aVar;
        }

        @Override // android.content.pm.LauncherApps.Callback
        public void onPackageRemoved(String str, UserHandle userHandle) {
            this.Sx.onPackageRemoved(str, userHandle);
        }

        @Override // android.content.pm.LauncherApps.Callback
        public void onPackageAdded(String str, UserHandle userHandle) {
            this.Sx.onPackageAdded(str, userHandle);
        }

        @Override // android.content.pm.LauncherApps.Callback
        public void onPackageChanged(String str, UserHandle userHandle) {
            this.Sx.onPackageChanged(str, userHandle);
        }

        @Override // android.content.pm.LauncherApps.Callback
        public void onPackagesAvailable(String[] strArr, UserHandle userHandle, boolean z) {
            this.Sx.onPackagesAvailable(strArr, userHandle, z);
        }

        @Override // android.content.pm.LauncherApps.Callback
        public void onPackagesUnavailable(String[] strArr, UserHandle userHandle, boolean z) {
            this.Sx.onPackagesUnavailable(strArr, userHandle, z);
        }

        @Override // android.content.pm.LauncherApps.Callback
        public void onPackagesSuspended(String[] strArr, UserHandle userHandle) {
            this.Sx.onPackagesSuspended(strArr, userHandle);
        }

        @Override // android.content.pm.LauncherApps.Callback
        public void onPackagesUnsuspended(String[] strArr, UserHandle userHandle) {
            this.Sx.onPackagesUnsuspended(strArr, userHandle);
        }

        @Override // android.content.pm.LauncherApps.Callback
        public void onShortcutsChanged(@NonNull String str, @NonNull List<ShortcutInfo> list, @NonNull UserHandle userHandle) {
            ArrayList arrayList = new ArrayList(list.size());
            Iterator<ShortcutInfo> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(new com.android.launcher3.shortcuts.e(it.next()));
            }
            this.Sx.onShortcutsChanged(str, arrayList, userHandle);
        }
    }

    @Override // com.android.launcher3.compat.i
    public List<q> e(@Nullable com.android.launcher3.util.u uVar) {
        ArrayList arrayList = new ArrayList();
        if (uVar != null && !uVar.xA.equals(Process.myUserHandle())) {
            return arrayList;
        }
        PackageManager packageManager = this.mContext.getPackageManager();
        for (ResolveInfo resolveInfo : packageManager.queryIntentActivities(new Intent("android.intent.action.CREATE_SHORTCUT"), 0)) {
            if (uVar == null || uVar.mPackageName.equals(resolveInfo.activityInfo.packageName)) {
                arrayList.add(new q.a(resolveInfo.activityInfo, packageManager));
            }
        }
        return arrayList;
    }

    @Override // com.android.launcher3.compat.i
    @TargetApi(25)
    public void pinShortcuts(String str, List<String> list, UserHandle userHandle) {
        this.Sv.pinShortcuts(str, list, userHandle);
    }

    @Override // com.android.launcher3.compat.i
    @TargetApi(25)
    public void startShortcut(ShortcutInfo shortcutInfo, Rect rect, Bundle bundle) {
        this.Sv.startShortcut(shortcutInfo, rect, bundle);
    }

    @Override // com.android.launcher3.compat.i
    @TargetApi(25)
    public void startShortcut(String str, String str2, Rect rect, Bundle bundle, UserHandle userHandle) {
        this.Sv.startShortcut(str, str2, rect, bundle, userHandle);
    }

    @Override // com.android.launcher3.compat.i
    @TargetApi(25)
    public Drawable getShortcutIconDrawable(ShortcutInfo shortcutInfo, int i) {
        return this.Sv.getShortcutIconDrawable(shortcutInfo, i);
    }

    @Override // com.android.launcher3.compat.i
    @TargetApi(25)
    public List<ShortcutInfo> getShortcuts(LauncherApps.ShortcutQuery shortcutQuery, UserHandle userHandle) {
        return this.Sv.getShortcuts(shortcutQuery, userHandle);
    }

    @Override // com.android.launcher3.compat.i
    @TargetApi(25)
    public boolean hasShortcutHostPermission() {
        return this.Sv.hasShortcutHostPermission();
    }
}
