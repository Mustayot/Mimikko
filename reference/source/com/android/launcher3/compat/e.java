package com.android.launcher3.compat;

import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.support.annotation.Nullable;
import java.util.List;

/* compiled from: AppWidgetManagerCompatVO.java */
/* loaded from: classes.dex */
class e extends d {
    e(Context context) {
        super(context);
    }

    @Override // com.android.launcher3.compat.d, com.android.launcher3.compat.b
    public List<AppWidgetProviderInfo> d(@Nullable com.android.launcher3.util.u uVar) {
        if (uVar == null) {
            return super.d(null);
        }
        return this.Sl.getInstalledProvidersForPackage(uVar.mPackageName, uVar.xA);
    }
}
