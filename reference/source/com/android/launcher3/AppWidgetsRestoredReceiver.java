package com.android.launcher3;

import android.appwidget.AppWidgetManager;
import android.content.BroadcastReceiver;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.os.Handler;
import android.support.annotation.WorkerThread;
import android.util.Log;
import com.android.launcher3.al;
import com.android.launcher3.util.d;
import def.hj;

/* loaded from: classes.dex */
public class AppWidgetsRestoredReceiver extends BroadcastReceiver {
    private static final String TAG = "AWRestoredReceiver";

    @Override // android.content.BroadcastReceiver
    public void onReceive(final Context context, Intent intent) {
        if ("android.appwidget.action.APPWIDGET_HOST_RESTORED".equals(intent.getAction())) {
            int intExtra = intent.getIntExtra("hostId", 0);
            Log.d(TAG, "Widget ID map received for host:" + intExtra);
            if (intExtra != 1024) {
                return;
            }
            final int[] intArrayExtra = intent.getIntArrayExtra("appWidgetOldIds");
            final int[] intArrayExtra2 = intent.getIntArrayExtra("appWidgetIds");
            if (intArrayExtra.length == intArrayExtra2.length) {
                final BroadcastReceiver.PendingResult goAsync = goAsync();
                new Handler(LauncherModel.lf()).postAtFrontOfQueue(new Runnable() { // from class: com.android.launcher3.AppWidgetsRestoredReceiver.1
                    @Override // java.lang.Runnable
                    public void run() {
                        AppWidgetsRestoredReceiver.a(context, intArrayExtra, intArrayExtra2);
                        goAsync.finish();
                    }
                });
            } else {
                Log.e(TAG, "Invalid host restored received");
            }
        }
    }

    @WorkerThread
    static void a(Context context, int[] iArr, int[] iArr2) {
        ae aeVar = new ae(context);
        if (!hj.aK(context)) {
            Log.e(TAG, "Skipping widget ID remap as DB already in use");
            for (int i : iArr2) {
                Log.d(TAG, "Deleting widgetId: " + i);
                aeVar.deleteAppWidgetId(i);
            }
            return;
        }
        ContentResolver contentResolver = context.getContentResolver();
        AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(context);
        for (int i2 = 0; i2 < iArr.length; i2++) {
            Log.i(TAG, "Widget state restore id " + iArr[i2] + " => " + iArr2[i2]);
            int i3 = com.android.launcher3.model.i.a(appWidgetManager.getAppWidgetInfo(iArr2[i2])) ? 4 : 2;
            String[] strArr = {Integer.toString(iArr[i2])};
            if (new com.android.launcher3.util.d(context, new d.a("appWidgetId=? and (restored & 1) = 1", strArr)).a(al.d.EH, Integer.valueOf(iArr2[i2])).a(al.d.RESTORED, Integer.valueOf(i3)).commit() == 0) {
                Cursor query = contentResolver.query(al.d.CONTENT_URI, new String[]{al.d.EH}, "appWidgetId=?", strArr, null);
                try {
                    if (!query.moveToFirst()) {
                        aeVar.deleteAppWidgetId(iArr2[i2]);
                    }
                } finally {
                    query.close();
                }
            }
        }
        ad kv = ad.kv();
        if (kv != null) {
            kv.kx().la();
        }
    }
}
