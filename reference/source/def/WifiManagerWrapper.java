/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.arm
 * 原始类名 : WifiManagerWrapper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/arm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentResolver;
import android.content.Context;
import android.net.ConnectivityManager;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiConfiguration;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.text.TextUtils;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.UserCardPresenter;
import com.tencent.sonic.sdk.SonicSession;
import java.util.List;

/* compiled from: WifiManagerWrapper.java */
/* loaded from: classes3.dex */
public final class WifiManagerWrapper {
    private Context b;
    private WifiManager bEQ;
    private long c = 0;
    private String d = "startScanActive";
    private String e = "isScanAlwaysAvailable";
    private String f = null;

    public arm(Context context, WifiManager wifiManager) {
        this.bEQ = wifiManager;
        this.b = context;
    }

    public static boolean a(WifiInfo wifiInfo) {
        return (wifiInfo == null || TextUtils.isEmpty(wifiInfo.getSSID()) || !asf.b(wifiInfo.getBSSID())) ? false : true;
    }

    public final WifiInfo Wr() {
        try {
            if (this.bEQ != null) {
                return this.bEQ.getConnectionInfo();
            }
            return null;
        } catch (Throwable th) {
            asj.b(th, "WifiManagerWrapper", "getConnectionInfo");
            return null;
        }
    }

    public final List<ScanResult> a() {
        if (this.bEQ != null) {
            try {
                List<ScanResult> scanResults = this.bEQ.getScanResults();
                this.f = null;
                return scanResults;
            } catch (SecurityException e) {
                this.f = e.getMessage();
            } catch (Throwable th) {
                this.f = null;
                asj.b(th, "WifiManagerWrapper", "getScanResults");
            }
        }
        return null;
    }

    public final void a(boolean z) {
        Context context = this.b;
        if (this.bEQ == null || context == null || !z || asf.c() <= 17) {
            return;
        }
        ContentResolver contentResolver = context.getContentResolver();
        try {
            if (((Integer) aqh.a("android.provider.Settings$Global", "getInt", new Object[]{contentResolver, "wifi_scan_always_enabled"}, (Class<?>[]) new Class[]{ContentResolver.class, String.class})).intValue() == 0) {
                aqh.a("android.provider.Settings$Global", "putInt", new Object[]{contentResolver, "wifi_scan_always_enabled", 1}, (Class<?>[]) new Class[]{ContentResolver.class, String.class, Integer.TYPE});
            }
        } catch (Throwable th) {
            asj.b(th, "WifiManagerWrapper", "enableWifiAlwaysScan");
        }
    }

    public final boolean b(ConnectivityManager connectivityManager) {
        WifiManager wifiManager = this.bEQ;
        if (wifiManager == null) {
            return false;
        }
        try {
            if (asf.b(connectivityManager.getActiveNetworkInfo()) == 1) {
                return a(wifiManager.getConnectionInfo());
            }
            return false;
        } catch (Throwable th) {
            asj.b(th, "WifiManagerWrapper", "wifiAccess");
            return false;
        }
    }

    public final int c() {
        if (this.bEQ != null) {
            return this.bEQ.getWifiState();
        }
        return 4;
    }

    public final boolean d() {
        if (asf.b() - this.c < UserCardPresenter.cxy || this.bEQ == null) {
            return false;
        }
        this.c = asf.b();
        return this.bEQ.startScan();
    }

    public final boolean e() {
        try {
        } catch (Throwable th) {
            asj.b(th, "WifiManagerWrapper", "startScanActive");
        }
        return String.valueOf(aqh.f(this.bEQ, this.d, new Object[0])).equals(SonicSession.OFFLINE_MODE_TRUE);
    }

    public final boolean f() {
        boolean z;
        WifiManager wifiManager = this.bEQ;
        if (wifiManager == null) {
            return false;
        }
        try {
            z = wifiManager.isWifiEnabled();
        } catch (Throwable th) {
            asj.b(th, "WifiManagerWrapper", "wifiEnabled1");
            z = false;
        }
        if (!z && asf.c() > 17) {
            try {
                return String.valueOf(aqh.f(wifiManager, this.e, new Object[0])).equals(SonicSession.OFFLINE_MODE_TRUE);
            } catch (Throwable th2) {
                asj.b(th2, "WifiManagerWrapper", "wifiEnabled");
            }
        }
        return z;
    }

    public final String g() {
        return this.f;
    }

    public final List<WifiConfiguration> h() {
        if (this.bEQ != null) {
            return this.bEQ.getConfiguredNetworks();
        }
        return null;
    }
}
