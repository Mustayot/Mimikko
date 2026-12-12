package com.android.launcher3.qsb;

import android.appwidget.AppWidgetHostView;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewDebug;
import android.view.ViewGroup;
import android.widget.RemoteViews;
import com.android.launcher3.Launcher;
import com.android.launcher3.ba;

/* loaded from: classes.dex */
public class QsbWidgetHostView extends AppWidgetHostView {

    @ViewDebug.ExportedProperty(category = "launcher")
    private int BT;

    public QsbWidgetHostView(Context context) {
        super(context);
    }

    @Override // android.appwidget.AppWidgetHostView
    public void updateAppWidget(RemoteViews remoteViews) {
        this.BT = getResources().getConfiguration().orientation;
        super.updateAppWidget(remoteViews);
    }

    public boolean ab(int i) {
        return this.BT != i;
    }

    @Override // android.appwidget.AppWidgetHostView, android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        try {
            super.onLayout(z, i, i2, i3, i4);
        } catch (RuntimeException unused) {
            post(new Runnable() { // from class: com.android.launcher3.qsb.QsbWidgetHostView.1
                @Override // java.lang.Runnable
                public void run() {
                    QsbWidgetHostView.this.updateAppWidget(new RemoteViews(QsbWidgetHostView.this.getAppWidgetInfo().provider.getPackageName(), 0));
                }
            });
        }
    }

    @Override // android.appwidget.AppWidgetHostView
    protected View getErrorView() {
        return d(this);
    }

    public static View d(ViewGroup viewGroup) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(ba.m.qsb_default_view, viewGroup, false);
        inflate.findViewById(ba.j.btn_qsb_search).setOnClickListener(new View.OnClickListener() { // from class: com.android.launcher3.qsb.QsbWidgetHostView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Launcher.S(view.getContext()).startSearch("", false, null, true);
            }
        });
        return inflate;
    }
}
