package com.bumptech.glide.manager;

import android.annotation.SuppressLint;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.support.annotation.NonNull;
import android.util.Log;
import com.bumptech.glide.manager.c;
import def.rx;

/* compiled from: DefaultConnectivityMonitor.java */
/* loaded from: classes.dex */
final class e implements c {
    private static final String TAG = "ConnectivityMonitor";
    final c.a aGM;
    private boolean aGN;
    private final BroadcastReceiver aGO = new BroadcastReceiver() { // from class: com.bumptech.glide.manager.e.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(@NonNull Context context, Intent intent) {
            boolean z = e.this.isConnected;
            e.this.isConnected = e.this.bf(context);
            if (z != e.this.isConnected) {
                if (Log.isLoggable(e.TAG, 3)) {
                    Log.d(e.TAG, "connectivity changed, isConnected: " + e.this.isConnected);
                }
                e.this.aGM.bd(e.this.isConnected);
            }
        }
    };
    private final Context context;
    boolean isConnected;

    @Override // com.bumptech.glide.manager.i
    public void onDestroy() {
    }

    e(@NonNull Context context, @NonNull c.a aVar) {
        this.context = context.getApplicationContext();
        this.aGM = aVar;
    }

    private void sP() {
        if (this.aGN) {
            return;
        }
        this.isConnected = bf(this.context);
        try {
            this.context.registerReceiver(this.aGO, new IntentFilter("android.net.conn.CONNECTIVITY_CHANGE"));
            this.aGN = true;
        } catch (SecurityException e) {
            if (Log.isLoggable(TAG, 5)) {
                Log.w(TAG, "Failed to register", e);
            }
        }
    }

    private void unregister() {
        if (this.aGN) {
            this.context.unregisterReceiver(this.aGO);
            this.aGN = false;
        }
    }

    @SuppressLint({"MissingPermission"})
    boolean bf(@NonNull Context context) {
        try {
            NetworkInfo activeNetworkInfo = ((ConnectivityManager) rx.checkNotNull((ConnectivityManager) context.getSystemService("connectivity"))).getActiveNetworkInfo();
            return activeNetworkInfo != null && activeNetworkInfo.isConnected();
        } catch (RuntimeException e) {
            if (Log.isLoggable(TAG, 5)) {
                Log.w(TAG, "Failed to determine connectivity status when connectivity changed", e);
            }
            return true;
        }
    }

    @Override // com.bumptech.glide.manager.i
    public void onStart() {
        sP();
    }

    @Override // com.bumptech.glide.manager.i
    public void onStop() {
        unregister();
    }
}
