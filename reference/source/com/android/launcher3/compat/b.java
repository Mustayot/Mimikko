package com.android.launcher3.compat;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.os.Bundle;
import android.os.UserHandle;
import android.support.annotation.Nullable;
import com.android.launcher3.LauncherAppWidgetProviderInfo;
import com.android.launcher3.bf;
import java.util.HashMap;
import java.util.List;

/* compiled from: AppWidgetManagerCompat.java */
/* loaded from: classes.dex */
public abstract class b {
    private static final Object Sj = new Object();
    private static b Sk;
    final AppWidgetManager Sl;
    final Context mContext;

    public abstract r a(LauncherAppWidgetProviderInfo launcherAppWidgetProviderInfo);

    public abstract boolean a(int i, AppWidgetProviderInfo appWidgetProviderInfo, Bundle bundle);

    public abstract LauncherAppWidgetProviderInfo c(ComponentName componentName, UserHandle userHandle);

    public abstract List<AppWidgetProviderInfo> d(@Nullable com.android.launcher3.util.u uVar);

    public abstract HashMap<com.android.launcher3.util.b, AppWidgetProviderInfo> oK();

    public static b am(Context context) {
        b bVar;
        synchronized (Sj) {
            if (Sk == null) {
                if (bf.Jq) {
                    Sk = new e(context.getApplicationContext());
                } else if (bf.Jv) {
                    Sk = new d(context.getApplicationContext());
                } else {
                    Sk = new c(context.getApplicationContext());
                }
            }
            bVar = Sk;
        }
        return bVar;
    }

    b(Context context) {
        this.mContext = context;
        this.Sl = AppWidgetManager.getInstance(context);
    }

    public AppWidgetProviderInfo getAppWidgetInfo(int i) {
        return this.Sl.getAppWidgetInfo(i);
    }

    public LauncherAppWidgetProviderInfo aU(int i) {
        AppWidgetProviderInfo appWidgetInfo = getAppWidgetInfo(i);
        if (appWidgetInfo == null) {
            return null;
        }
        return LauncherAppWidgetProviderInfo.a(this.mContext, appWidgetInfo);
    }
}
