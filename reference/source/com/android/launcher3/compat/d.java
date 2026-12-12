package com.android.launcher3.compat;

import android.annotation.TargetApi;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.os.Bundle;
import android.os.UserHandle;
import android.os.UserManager;
import android.support.annotation.Nullable;
import com.android.launcher3.LauncherAppWidgetProviderInfo;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* compiled from: AppWidgetManagerCompatVL.java */
@TargetApi(21)
/* loaded from: classes.dex */
class d extends b {
    private final UserManager Sm;

    d(Context context) {
        super(context);
        this.Sm = (UserManager) context.getSystemService("user");
    }

    @Override // com.android.launcher3.compat.b
    public List<AppWidgetProviderInfo> d(@Nullable com.android.launcher3.util.u uVar) {
        if (uVar == null) {
            ArrayList arrayList = new ArrayList();
            List<UserHandle> userProfiles = this.Sm.getUserProfiles();
            if (userProfiles != null) {
                Iterator<UserHandle> it = userProfiles.iterator();
                while (it.hasNext()) {
                    arrayList.addAll(this.Sl.getInstalledProvidersForProfile(it.next()));
                }
            }
            return arrayList;
        }
        ArrayList arrayList2 = new ArrayList(this.Sl.getInstalledProvidersForProfile(uVar.xA));
        Iterator it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            if (!((AppWidgetProviderInfo) it2.next()).provider.getPackageName().equals(uVar.mPackageName)) {
                it2.remove();
            }
        }
        return arrayList2;
    }

    @Override // com.android.launcher3.compat.b
    public boolean a(int i, AppWidgetProviderInfo appWidgetProviderInfo, Bundle bundle) {
        return this.Sl.bindAppWidgetIdIfAllowed(i, appWidgetProviderInfo.getProfile(), appWidgetProviderInfo.provider, bundle);
    }

    @Override // com.android.launcher3.compat.b
    public LauncherAppWidgetProviderInfo c(ComponentName componentName, UserHandle userHandle) {
        for (AppWidgetProviderInfo appWidgetProviderInfo : d(new com.android.launcher3.util.u(componentName.getPackageName(), userHandle))) {
            if (appWidgetProviderInfo.provider.equals(componentName)) {
                return LauncherAppWidgetProviderInfo.a(this.mContext, appWidgetProviderInfo);
            }
        }
        return null;
    }

    @Override // com.android.launcher3.compat.b
    public HashMap<com.android.launcher3.util.b, AppWidgetProviderInfo> oK() {
        HashMap<com.android.launcher3.util.b, AppWidgetProviderInfo> hashMap = new HashMap<>();
        for (UserHandle userHandle : this.Sm.getUserProfiles()) {
            for (AppWidgetProviderInfo appWidgetProviderInfo : this.Sl.getInstalledProvidersForProfile(userHandle)) {
                hashMap.put(new com.android.launcher3.util.b(appWidgetProviderInfo.provider, userHandle), appWidgetProviderInfo);
            }
        }
        return hashMap;
    }

    @Override // com.android.launcher3.compat.b
    public r a(LauncherAppWidgetProviderInfo launcherAppWidgetProviderInfo) {
        if (launcherAppWidgetProviderInfo.Cs) {
            return r.oX();
        }
        return r.c(launcherAppWidgetProviderInfo.getProfile());
    }
}
