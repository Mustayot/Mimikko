package com.mimikko.servant.receivers;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.WifiManager;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import com.mimikko.mimikkoui.servant_library.enums.StreamType;
import com.mimikko.mimikkoui.servant_library.utils.b;
import com.mimikko.servant.utils.f;
import def.beo;
import def.bgl;
import def.bjo;
import def.yt;
import def.yw;
import java.lang.ref.WeakReference;
import java.util.Calendar;
import java.util.Objects;
import java.util.concurrent.TimeUnit;

/* loaded from: classes2.dex */
public class NetworkReceiver extends BroadcastReceiver {
    private static final String TAG = NetworkReceiver.class.getCanonicalName();
    public static final int dim = -1;
    public static final int din = 0;
    public static final int dio = 1;
    private static final String dip = "home_wifi_last_time";
    private static final int diq = 1;
    private yw cjt;
    private final WeakReference<Context> dir;
    private int diu;
    private yt<Long> dix;
    private int dis = -1;
    private String dit = "";
    private String div = "";
    private Runnable diw = new a();
    private Handler handler = new Handler(Looper.getMainLooper());
    f dil = f.ayX();

    public NetworkReceiver(Context context) {
        this.dir = new WeakReference<>(context);
        this.cjt = bjo.gH(context);
        this.dix = this.cjt.b(dip, (Long) 0L);
    }

    public void register(Context context) {
        NetworkInfo activeNetworkInfo;
        try {
            context.registerReceiver(this, getFilter());
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            if (connectivityManager != null && (activeNetworkInfo = connectivityManager.getActiveNetworkInfo()) != null && activeNetworkInfo.isAvailable()) {
                int type = activeNetworkInfo.getType();
                if (type == 1) {
                    this.dis = 0;
                    this.dit = gZ(context);
                } else if (type == 0) {
                    this.dis = 1;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            bgl.e(TAG, "register", e);
        }
    }

    public void unregister(Context context) {
        context.unregisterReceiver(this);
    }

    private IntentFilter getFilter() {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.net.conn.CONNECTIVITY_CHANGE");
        return intentFilter;
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (this.dil.ayZ()) {
            return;
        }
        this.diu = ha(context);
        if (this.diu == 0) {
            this.div = gZ(context);
        }
        this.handler.removeCallbacks(this.diw);
        this.handler.postDelayed(this.diw, 500L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean jG(String str) {
        Long l = this.dix.get();
        return Calendar.getInstance().getTimeInMillis() - (l != null ? l.longValue() : 0L) >= TimeUnit.HOURS.toMillis(1L) && jH(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean jH(String str) {
        String str2;
        try {
            str2 = this.cjt.B("home_wifi_ssid", "").get();
        } catch (Exception e) {
            e.printStackTrace();
            str2 = null;
        }
        return Objects.equals(str, str2);
    }

    private String gZ(Context context) {
        WifiManager wifiManager = (WifiManager) context.getApplicationContext().getSystemService("wifi");
        String ssid = wifiManager != null ? wifiManager.getConnectionInfo().getSSID() : null;
        return ssid != null ? ssid.replaceFirst("^\"(.*?)\"$", "$1") : ssid;
    }

    private int ha(Context context) {
        NetworkInfo activeNetworkInfo;
        ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
        if (connectivityManager != null && (activeNetworkInfo = connectivityManager.getActiveNetworkInfo()) != null && activeNetworkInfo.isConnected()) {
            String typeName = activeNetworkInfo.getTypeName();
            if (typeName.equalsIgnoreCase("WIFI")) {
                return 0;
            }
            if (typeName.equalsIgnoreCase("MOBILE")) {
                return 1;
            }
        }
        return -1;
    }

    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (NetworkReceiver.this.dir.get() == null) {
                return;
            }
            Context context = (Context) NetworkReceiver.this.dir.get();
            if (NetworkReceiver.this.dis == -1) {
                if (NetworkReceiver.this.diu == 0) {
                    if (NetworkReceiver.this.jG(NetworkReceiver.this.div)) {
                        b.doOrder(context, beo.cMs, StreamType.STREAM_MUSIC.getType(), true ^ NetworkReceiver.this.dil.isMute());
                    } else {
                        b.doOrder(context, beo.cMq, StreamType.STREAM_MUSIC.getType(), NetworkReceiver.this.dil.azg());
                    }
                } else if (NetworkReceiver.this.diu == 1) {
                    b.doOrder(context, beo.cMo, StreamType.STREAM_MUSIC.getType(), NetworkReceiver.this.dil.azg());
                } else {
                    b.doOrder(context, beo.cMp, StreamType.STREAM_MUSIC.getType(), NetworkReceiver.this.dil.azg());
                }
            } else if (NetworkReceiver.this.dis == 1) {
                if (NetworkReceiver.this.diu == 0) {
                    Log.i(NetworkReceiver.TAG, "currentType == NETWORKTYPE_WIFI");
                    if (NetworkReceiver.this.jG(NetworkReceiver.this.div)) {
                        b.doOrder(context, beo.cMs, StreamType.STREAM_MUSIC.getType(), true ^ NetworkReceiver.this.dil.isMute());
                    } else {
                        b.doOrder(context, beo.cMq, StreamType.STREAM_MUSIC.getType(), NetworkReceiver.this.dil.azg());
                    }
                } else if (NetworkReceiver.this.diu == -1) {
                    b.doOrder(context, beo.cMp, StreamType.STREAM_MUSIC.getType(), NetworkReceiver.this.dil.azg());
                }
            } else if (NetworkReceiver.this.dis == 0) {
                if (NetworkReceiver.this.diu != -1) {
                    if (NetworkReceiver.this.diu == 1) {
                        b.doOrder(context, beo.cMo, StreamType.STREAM_MUSIC.getType(), NetworkReceiver.this.dil.azg());
                    }
                } else {
                    b.doOrder(context, beo.cMr, StreamType.STREAM_MUSIC.getType(), NetworkReceiver.this.dil.azg());
                }
                if (NetworkReceiver.this.diu != 0 && NetworkReceiver.this.jH(NetworkReceiver.this.dit)) {
                    try {
                        NetworkReceiver.this.dix.GK().accept(Long.valueOf(Calendar.getInstance().getTimeInMillis()));
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }
            NetworkReceiver.this.dis = NetworkReceiver.this.diu;
            NetworkReceiver.this.dit = NetworkReceiver.this.div;
        }
    }
}
