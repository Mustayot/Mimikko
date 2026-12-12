package com.android.launcher3.compat;

import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ShortcutInfo;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Process;
import android.os.UserHandle;
import android.support.annotation.Nullable;
import com.android.launcher3.bf;
import com.android.launcher3.compat.i;
import com.android.launcher3.compat.q;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: LauncherAppsCompatV16.java */
/* loaded from: classes.dex */
public class j extends i {
    private PackageManager Sp;
    private Context mContext;
    private List<i.a> mCallbacks = new ArrayList();
    private a St = new a();

    @Override // com.android.launcher3.compat.i
    public Drawable getShortcutIconDrawable(ShortcutInfo shortcutInfo, int i) {
        return null;
    }

    @Override // com.android.launcher3.compat.i
    public List<ShortcutInfo> getShortcuts(LauncherApps.ShortcutQuery shortcutQuery, UserHandle userHandle) {
        return null;
    }

    @Override // com.android.launcher3.compat.i
    public boolean hasShortcutHostPermission() {
        return false;
    }

    @Override // com.android.launcher3.compat.i
    public void pinShortcuts(String str, List<String> list, UserHandle userHandle) {
    }

    @Override // com.android.launcher3.compat.i
    public void startShortcut(ShortcutInfo shortcutInfo, Rect rect, Bundle bundle) {
    }

    @Override // com.android.launcher3.compat.i
    public void startShortcut(String str, String str2, Rect rect, Bundle bundle, UserHandle userHandle) {
    }

    j(Context context) {
        this.Sp = context.getPackageManager();
        this.mContext = context;
    }

    @Override // com.android.launcher3.compat.i
    public List<f> getActivityList(String str, UserHandle userHandle) {
        Intent intent = new Intent("android.intent.action.MAIN", (Uri) null);
        intent.addCategory("android.intent.category.LAUNCHER");
        intent.setPackage(str);
        List<ResolveInfo> queryIntentActivities = this.Sp.queryIntentActivities(intent, 0);
        ArrayList arrayList = new ArrayList(queryIntentActivities.size());
        Iterator<ResolveInfo> it = queryIntentActivities.iterator();
        while (it.hasNext()) {
            arrayList.add(new g(this.mContext, it.next()));
        }
        return arrayList;
    }

    @Override // com.android.launcher3.compat.i
    public f b(Intent intent, UserHandle userHandle) {
        ResolveInfo resolveActivity = this.Sp.resolveActivity(intent, 0);
        if (resolveActivity != null) {
            return new g(this.mContext, resolveActivity);
        }
        return null;
    }

    @Override // com.android.launcher3.compat.i
    public void a(ComponentName componentName, UserHandle userHandle, Rect rect, Bundle bundle) {
        Intent intent = new Intent("android.intent.action.MAIN");
        intent.addCategory("android.intent.category.LAUNCHER");
        intent.setComponent(componentName);
        intent.setSourceBounds(rect);
        intent.addFlags(CommonNetImpl.FLAG_AUTH);
        this.mContext.startActivity(intent, bundle);
    }

    @Override // com.android.launcher3.compat.i
    public ApplicationInfo getApplicationInfo(String str, int i, UserHandle userHandle) {
        boolean equals = Process.myUserHandle().equals(userHandle);
        if (!equals && i == 0) {
            List<f> activityList = getActivityList(str, userHandle);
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
        Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.fromParts("package", componentName.getPackageName(), null));
        intent.setFlags(276856832);
        this.mContext.startActivity(intent, null);
    }

    @Override // com.android.launcher3.compat.i
    public synchronized void a(i.a aVar) {
        if (aVar != null) {
            if (!this.mCallbacks.contains(aVar)) {
                this.mCallbacks.add(aVar);
                if (this.mCallbacks.size() == 1) {
                    oO();
                }
            }
        }
    }

    @Override // com.android.launcher3.compat.i
    public synchronized void b(i.a aVar) {
        this.mCallbacks.remove(aVar);
        if (this.mCallbacks.size() == 0) {
            oN();
        }
    }

    private void oN() {
        this.mContext.unregisterReceiver(this.St);
    }

    private void oO() {
        IntentFilter intentFilter = new IntentFilter("android.intent.action.PACKAGE_ADDED");
        intentFilter.addAction("android.intent.action.PACKAGE_REMOVED");
        intentFilter.addAction("android.intent.action.PACKAGE_CHANGED");
        intentFilter.addDataScheme("package");
        this.mContext.registerReceiver(this.St, intentFilter);
        IntentFilter intentFilter2 = new IntentFilter();
        intentFilter2.addAction("android.intent.action.EXTERNAL_APPLICATIONS_AVAILABLE");
        intentFilter2.addAction("android.intent.action.EXTERNAL_APPLICATIONS_UNAVAILABLE");
        this.mContext.registerReceiver(this.St, intentFilter2);
    }

    @Override // com.android.launcher3.compat.i
    public boolean g(String str, UserHandle userHandle) {
        return a(this.Sp, str, 0);
    }

    @Override // com.android.launcher3.compat.i
    public boolean d(ComponentName componentName, UserHandle userHandle) {
        try {
            ActivityInfo activityInfo = this.Sp.getActivityInfo(componentName, 0);
            if (activityInfo != null) {
                return activityInfo.isEnabled();
            }
            return false;
        } catch (PackageManager.NameNotFoundException unused) {
            return false;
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

    synchronized List<i.a> getCallbacks() {
        return new ArrayList(this.mCallbacks);
    }

    /* compiled from: LauncherAppsCompatV16.java */
    class a extends BroadcastReceiver {
        a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String action = intent.getAction();
            r oX = r.oX();
            if ("android.intent.action.PACKAGE_CHANGED".equals(action) || "android.intent.action.PACKAGE_REMOVED".equals(action) || "android.intent.action.PACKAGE_ADDED".equals(action)) {
                String schemeSpecificPart = intent.getData().getSchemeSpecificPart();
                boolean booleanExtra = intent.getBooleanExtra("android.intent.extra.REPLACING", false);
                if (schemeSpecificPart == null || schemeSpecificPart.length() == 0) {
                    return;
                }
                if ("android.intent.action.PACKAGE_CHANGED".equals(action)) {
                    Iterator<i.a> it = j.this.getCallbacks().iterator();
                    while (it.hasNext()) {
                        it.next().onPackageChanged(schemeSpecificPart, oX.getUser());
                    }
                    return;
                }
                if ("android.intent.action.PACKAGE_REMOVED".equals(action)) {
                    if (booleanExtra) {
                        return;
                    }
                    Iterator<i.a> it2 = j.this.getCallbacks().iterator();
                    while (it2.hasNext()) {
                        it2.next().onPackageRemoved(schemeSpecificPart, oX.getUser());
                    }
                    return;
                }
                if ("android.intent.action.PACKAGE_ADDED".equals(action)) {
                    if (!booleanExtra) {
                        Iterator<i.a> it3 = j.this.getCallbacks().iterator();
                        while (it3.hasNext()) {
                            it3.next().onPackageAdded(schemeSpecificPart, oX.getUser());
                        }
                        return;
                    } else {
                        Iterator<i.a> it4 = j.this.getCallbacks().iterator();
                        while (it4.hasNext()) {
                            it4.next().onPackageChanged(schemeSpecificPart, oX.getUser());
                        }
                        return;
                    }
                }
                return;
            }
            if ("android.intent.action.EXTERNAL_APPLICATIONS_AVAILABLE".equals(action)) {
                boolean booleanExtra2 = intent.getBooleanExtra("android.intent.extra.REPLACING", !bf.Jw);
                String[] stringArrayExtra = intent.getStringArrayExtra("android.intent.extra.changed_package_list");
                Iterator<i.a> it5 = j.this.getCallbacks().iterator();
                while (it5.hasNext()) {
                    it5.next().onPackagesAvailable(stringArrayExtra, oX.getUser(), booleanExtra2);
                }
                return;
            }
            if ("android.intent.action.EXTERNAL_APPLICATIONS_UNAVAILABLE".equals(action)) {
                boolean booleanExtra3 = intent.getBooleanExtra("android.intent.extra.REPLACING", false);
                String[] stringArrayExtra2 = intent.getStringArrayExtra("android.intent.extra.changed_package_list");
                Iterator<i.a> it6 = j.this.getCallbacks().iterator();
                while (it6.hasNext()) {
                    it6.next().onPackagesUnavailable(stringArrayExtra2, oX.getUser(), booleanExtra3);
                }
            }
        }
    }

    public boolean a(PackageManager packageManager, String str, int i) {
        try {
            ApplicationInfo applicationInfo = packageManager.getApplicationInfo(str, i);
            if (applicationInfo != null) {
                return applicationInfo.enabled;
            }
            return false;
        } catch (PackageManager.NameNotFoundException unused) {
            return false;
        }
    }
}
