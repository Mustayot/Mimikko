package com.android.launcher3.widget;

import android.appwidget.AppWidgetHostView;
import android.content.Context;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Handler;
import android.view.View;
import com.android.launcher3.AppWidgetResizeFrame;
import com.android.launcher3.Launcher;
import com.android.launcher3.LauncherAppWidgetProviderInfo;
import com.android.launcher3.aa;
import com.android.launcher3.dragndrop.DragLayer;
import com.android.launcher3.dragndrop.b;
import com.android.launcher3.m;

/* compiled from: WidgetHostViewLoader.java */
/* loaded from: classes.dex */
public class d implements b.a {
    private static final boolean LOGD = false;
    private static final String TAG = "WidgetHostViewLoader";
    final b aoX;
    final View mView;
    Launcher pD;
    Runnable aoV = null;
    private Runnable aoW = null;
    int aoY = -1;
    Handler mHandler = new Handler();

    public d(Launcher launcher, View view) {
        this.pD = launcher;
        this.mView = view;
        this.aoX = (b) view.getTag();
    }

    @Override // com.android.launcher3.dragndrop.b.a
    public void a(m.a aVar, com.android.launcher3.dragndrop.d dVar) {
        ty();
    }

    @Override // com.android.launcher3.dragndrop.b.a
    public void hk() {
        this.pD.jC().b(this);
        this.mHandler.removeCallbacks(this.aoW);
        this.mHandler.removeCallbacks(this.aoV);
        if (this.aoY != -1) {
            this.pD.jx().deleteAppWidgetId(this.aoY);
            this.aoY = -1;
        }
        if (this.aoX.aoD != null) {
            this.pD.jq().removeView(this.aoX.aoD);
            this.pD.jx().deleteAppWidgetId(this.aoX.aoD.getAppWidgetId());
            this.aoX.aoD = null;
        }
    }

    private boolean ty() {
        final LauncherAppWidgetProviderInfo launcherAppWidgetProviderInfo = this.aoX.aoC;
        if (launcherAppWidgetProviderInfo.Cs) {
            return false;
        }
        final Bundle a = a(this.pD, this.aoX);
        if (this.aoX.pG().pH()) {
            this.aoX.aoE = a;
            return false;
        }
        this.aoW = new Runnable() { // from class: com.android.launcher3.widget.d.1
            @Override // java.lang.Runnable
            public void run() {
                d.this.aoY = d.this.pD.jx().allocateAppWidgetId();
                if (com.android.launcher3.compat.b.am(d.this.pD).a(d.this.aoY, launcherAppWidgetProviderInfo, a)) {
                    d.this.mHandler.post(d.this.aoV);
                }
            }
        };
        this.aoV = new Runnable() { // from class: com.android.launcher3.widget.d.2
            @Override // java.lang.Runnable
            public void run() {
                if (d.this.aoY == -1) {
                    return;
                }
                AppWidgetHostView a2 = d.this.pD.jx().a((Context) d.this.pD, d.this.aoY, launcherAppWidgetProviderInfo);
                d.this.aoX.aoD = a2;
                d.this.aoY = -1;
                a2.setVisibility(4);
                int[] a3 = d.this.pD.jt().a((aa) d.this.aoX, false, true);
                DragLayer.LayoutParams layoutParams = new DragLayer.LayoutParams(a3[0], a3[1]);
                layoutParams.y = 0;
                layoutParams.x = 0;
                layoutParams.VK = true;
                a2.setLayoutParams(layoutParams);
                d.this.pD.jq().addView(a2);
                d.this.mView.setTag(d.this.aoX);
            }
        };
        this.mHandler.post(this.aoW);
        return true;
    }

    public static Bundle a(Context context, b bVar) {
        Rect rect = new Rect();
        AppWidgetResizeFrame.a(context, bVar.spanX, bVar.spanY, rect);
        Rect defaultPaddingForWidget = AppWidgetHostView.getDefaultPaddingForWidget(context, bVar.componentName, null);
        float f = context.getResources().getDisplayMetrics().density;
        int i = (int) ((defaultPaddingForWidget.left + defaultPaddingForWidget.right) / f);
        int i2 = (int) ((defaultPaddingForWidget.top + defaultPaddingForWidget.bottom) / f);
        Bundle bundle = new Bundle();
        bundle.putInt("appWidgetMinWidth", rect.left - i);
        bundle.putInt("appWidgetMinHeight", rect.top - i2);
        bundle.putInt("appWidgetMaxWidth", rect.right - i);
        bundle.putInt("appWidgetMaxHeight", rect.bottom - i2);
        return bundle;
    }
}
