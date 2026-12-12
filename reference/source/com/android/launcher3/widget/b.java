package com.android.launcher3.widget;

import android.appwidget.AppWidgetHostView;
import android.os.Bundle;
import com.android.launcher3.LauncherAppWidgetProviderInfo;
import com.android.launcher3.av;
import com.android.launcher3.bf;
import com.android.launcher3.compat.r;

/* compiled from: PendingAddWidgetInfo.java */
/* loaded from: classes.dex */
public class b extends av {
    public LauncherAppWidgetProviderInfo aoC;
    public AppWidgetHostView aoD;
    public Bundle aoE = null;
    public int icon;
    public int previewImage;

    public b(LauncherAppWidgetProviderInfo launcherAppWidgetProviderInfo) {
        if (launcherAppWidgetProviderInfo.Cs) {
            this.ze = 5;
        } else {
            this.ze = 4;
        }
        this.aoC = launcherAppWidgetProviderInfo;
        this.yl = bf.Jv ? launcherAppWidgetProviderInfo.getUser() : r.oY();
        this.componentName = launcherAppWidgetProviderInfo.provider;
        this.previewImage = launcherAppWidgetProviderInfo.previewImage;
        this.icon = launcherAppWidgetProviderInfo.icon;
        this.spanX = launcherAppWidgetProviderInfo.spanX;
        this.spanY = launcherAppWidgetProviderInfo.spanY;
        this.zf = launcherAppWidgetProviderInfo.zf;
        this.zg = launcherAppWidgetProviderInfo.zg;
    }

    public WidgetAddFlowHandler pG() {
        return new WidgetAddFlowHandler(this.aoC);
    }
}
