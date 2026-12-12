package com.android.launcher3.util;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.os.Process;
import android.util.Log;

/* loaded from: classes.dex */
public class ConfigMonitor extends BroadcastReceiver {
    private final float alP;
    private final Context mContext;
    private final int mDensity;

    public ConfigMonitor(Context context) {
        this.mContext = context;
        Configuration configuration = context.getResources().getConfiguration();
        this.alP = configuration.fontScale;
        this.mDensity = configuration.densityDpi;
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        Configuration configuration = context.getResources().getConfiguration();
        if (this.alP == configuration.fontScale && this.mDensity == configuration.densityDpi) {
            return;
        }
        Log.d("ConfigMonitor", "Configuration changed, restarting launcher");
        this.mContext.unregisterReceiver(this);
        Process.killProcess(Process.myPid());
    }

    public void sP() {
        this.mContext.registerReceiver(this, new IntentFilter("android.intent.action.CONFIGURATION_CHANGED"));
    }
}
