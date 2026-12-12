/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.asv
 * 原始类名 : DeviceInfo
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/asv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.TrafficStats;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.Environment;
import android.provider.Settings;
import android.telephony.CellLocation;
import android.telephony.TelephonyManager;
import android.telephony.cdma.CdmaCellLocation;
import android.telephony.gsm.GsmCellLocation;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.WindowManager;
import java.io.File;
import java.io.IOException;
import java.util.List;
import javax.xml.parsers.SAXParserFactory;
import org.xml.sax.Attributes;
import org.xml.sax.SAXException;
import org.xml.sax.helpers.DefaultHandler;

/* compiled from: DeviceInfo.java */
/* loaded from: classes3.dex */
public final class DeviceInfo {
    private static String a = "";
    private static boolean b = false;
    private static String c = "";
    private static String d = "";
    private static String e = "";
    private static String f = "";

    /* compiled from: DeviceInfo.java */
    static class R extends DefaultHandler {
        a() {
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public final void characters(char[] cArr, int i, int i2) throws SAXException {
            if (asv.b) {
                String unused = asv.a = new String(cArr, i, i2);
            }
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public final void endElement(String str, String str2, String str3) throws SAXException {
            boolean unused = asv.b = false;
        }

        @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
        public final void startElement(String str, String str2, String str3, Attributes attributes) throws SAXException {
            if (str2.equals("string") && "UTDID".equals(attributes.getValue("name"))) {
                boolean unused = asv.b = true;
            }
        }
    }

    public static String a(Context context) {
        try {
            return cf(context);
        } catch (Throwable th) {
            th.printStackTrace();
            return "";
        }
    }

    private static List<ScanResult> a(List<ScanResult> list) {
        int size = list.size();
        for (int i = 0; i < size - 1; i++) {
            for (int i2 = 1; i2 < size - i; i2++) {
                int i3 = i2 - 1;
                if (list.get(i3).level > list.get(i2).level) {
                    ScanResult scanResult = list.get(i3);
                    list.set(i3, list.get(i2));
                    list.set(i2, scanResult);
                }
            }
        }
        return list;
    }

    public static void a() {
        try {
            if (Build.VERSION.SDK_INT > 14) {
                TrafficStats.class.getDeclaredMethod("setThreadStatsTag", Integer.TYPE).invoke(null, 40964);
            }
        } catch (Throwable th) {
            atb.b(th, "DeviceInfo", "setTraficTag");
        }
    }

    private static boolean a(Context context, String str) {
        return context != null && context.checkCallingOrSelfPermission(str) == 0;
    }

    public static String b(Context context) {
        try {
            String r = r(context);
            if (r != null && r.length() >= 5) {
                return r.substring(3, 5);
            }
            return "";
        } catch (Throwable th) {
            th.printStackTrace();
            return "";
        }
    }

    public static int c(Context context) {
        try {
            return ci(context);
        } catch (Throwable th) {
            th.printStackTrace();
            return -1;
        }
    }

    public static int ca(Context context) {
        try {
            return cg(context);
        } catch (Throwable th) {
            th.printStackTrace();
            return -1;
        }
    }

    static String[] cb(Context context) {
        try {
        } catch (Throwable th) {
            atb.b(th, "DeviceInfo", "cellInfo");
        }
        if (a(context, "android.permission.READ_PHONE_STATE") && a(context, "android.permission.ACCESS_COARSE_LOCATION")) {
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
            if (telephonyManager == null) {
                return new String[]{"", ""};
            }
            CellLocation cellLocation = telephonyManager.getCellLocation();
            if (cellLocation instanceof GsmCellLocation) {
                GsmCellLocation gsmCellLocation = (GsmCellLocation) cellLocation;
                int cid = gsmCellLocation.getCid();
                return new String[]{gsmCellLocation.getLac() + "||" + cid, "gsm"};
            }
            if (cellLocation instanceof CdmaCellLocation) {
                CdmaCellLocation cdmaCellLocation = (CdmaCellLocation) cellLocation;
                return new String[]{cdmaCellLocation.getSystemId() + "||" + cdmaCellLocation.getNetworkId() + "||" + cdmaCellLocation.getBaseStationId(), "cdma"};
            }
            return new String[]{"", ""};
        }
        return new String[]{"", ""};
    }

    public static int cc(Context context) {
        try {
            return ci(context);
        } catch (Throwable th) {
            atb.b(th, "DeviceInfo", "getNetWorkType");
            return -1;
        }
    }

    public static int cd(Context context) {
        try {
            return cg(context);
        } catch (Throwable th) {
            atb.b(th, "DeviceInfo", "getActiveNetWorkType");
            return -1;
        }
    }

    public static NetworkInfo ce(Context context) {
        ConnectivityManager ch;
        if (a(context, "android.permission.ACCESS_NETWORK_STATE") && (ch = ch(context)) != null) {
            return ch.getActiveNetworkInfo();
        }
        return null;
    }

    private static String cf(Context context) {
        if (!a(context, "android.permission.READ_PHONE_STATE")) {
            return null;
        }
        TelephonyManager cj = cj(context);
        if (cj == null) {
            return "";
        }
        String simOperatorName = cj.getSimOperatorName();
        return TextUtils.isEmpty(simOperatorName) ? cj.getNetworkOperatorName() : simOperatorName;
    }

    private static int cg(Context context) {
        ConnectivityManager ch;
        NetworkInfo activeNetworkInfo;
        if (context == null || !a(context, "android.permission.ACCESS_NETWORK_STATE") || (ch = ch(context)) == null || (activeNetworkInfo = ch.getActiveNetworkInfo()) == null) {
            return -1;
        }
        return activeNetworkInfo.getType();
    }

    private static ConnectivityManager ch(Context context) {
        return (ConnectivityManager) context.getSystemService("connectivity");
    }

    private static int ci(Context context) {
        TelephonyManager cj;
        if (a(context, "android.permission.READ_PHONE_STATE") && (cj = cj(context)) != null) {
            return cj.getNetworkType();
        }
        return -1;
    }

    private static TelephonyManager cj(Context context) {
        return (TelephonyManager) context.getSystemService("phone");
    }

    public static String e(Context context) {
        try {
            return t(context);
        } catch (Throwable th) {
            th.printStackTrace();
            return "";
        }
    }

    public static String f(Context context) {
        try {
        } catch (Throwable th) {
            atb.b(th, "DeviceInfo", "getUTDID");
        }
        if (a != null && !"".equals(a)) {
            return a;
        }
        if (a(context, "android.permission.WRITE_SETTINGS")) {
            a = Settings.System.getString(context.getContentResolver(), "mqBRboGZkQPcAkyk");
        }
        if (a != null && !"".equals(a)) {
            return a;
        }
        try {
            if ("mounted".equals(Environment.getExternalStorageState())) {
                File file = new File(Environment.getExternalStorageDirectory().getAbsolutePath() + "/.UTSystemConfig/Global/Alvin2.xml");
                if (file.exists()) {
                    SAXParserFactory.newInstance().newSAXParser().parse(file, new R());
                }
            }
        } catch (IOException e2) {
            e2.printStackTrace();
        } catch (Throwable th2) {
            atb.b(th2, "DeviceInfo", "getUTDID");
        }
        return a == null ? "" : a;
    }

    static String g(Context context) {
        WifiManager wifiManager;
        if (context == null) {
            return "";
        }
        try {
            return (a(context, "android.permission.ACCESS_WIFI_STATE") && (wifiManager = (WifiManager) context.getSystemService("wifi")) != null && wifiManager.isWifiEnabled()) ? wifiManager.getConnectionInfo().getBSSID() : "";
        } catch (Throwable th) {
            atb.b(th, "DeviceInfo", "getWifiMacs");
            return "";
        }
    }

    static String h(Context context) {
        StringBuilder sb = new StringBuilder();
        if (context != null) {
            try {
            } catch (Throwable th) {
                atb.b(th, "DeviceInfo", "getWifiMacs");
            }
            if (a(context, "android.permission.ACCESS_WIFI_STATE")) {
                WifiManager wifiManager = (WifiManager) context.getSystemService("wifi");
                if (wifiManager == null) {
                    return "";
                }
                if (wifiManager.isWifiEnabled()) {
                    List<ScanResult> scanResults = wifiManager.getScanResults();
                    if (scanResults != null && scanResults.size() != 0) {
                        List<ScanResult> a2 = a(scanResults);
                        boolean z = true;
                        for (int i = 0; i < a2.size() && i < 7; i++) {
                            ScanResult scanResult = a2.get(i);
                            if (z) {
                                z = false;
                            } else {
                                sb.append(";");
                            }
                            sb.append(scanResult.BSSID);
                        }
                    }
                    return sb.toString();
                }
                return sb.toString();
            }
        }
        return sb.toString();
    }

    public static String i(Context context) {
        try {
        } catch (Throwable th) {
            atb.b(th, "DeviceInfo", "getDeviceMac");
        }
        if ((c == null || "".equals(c)) && a(context, "android.permission.ACCESS_WIFI_STATE")) {
            WifiManager wifiManager = (WifiManager) context.getSystemService("wifi");
            if (wifiManager == null) {
                return "";
            }
            c = wifiManager.getConnectionInfo().getMacAddress();
            return c;
        }
        return c;
    }

    static String k(Context context) {
        TelephonyManager cj;
        try {
            if (!a(context, "android.permission.READ_PHONE_STATE") || (cj = cj(context)) == null) {
                return "";
            }
            String networkOperator = cj.getNetworkOperator();
            if (!TextUtils.isEmpty(networkOperator) && networkOperator.length() >= 3) {
                return networkOperator.substring(3);
            }
            return "";
        } catch (Throwable th) {
            atb.b(th, "DeviceInfo", "getMNC");
            return "";
        }
    }

    static String o(Context context) {
        try {
            NetworkInfo ce = ce(context);
            if (ce == null) {
                return null;
            }
            return ce.getExtraInfo();
        } catch (Throwable th) {
            atb.b(th, "DeviceInfo", "getNetworkExtraInfo");
            return null;
        }
    }

    static String p(Context context) {
        StringBuilder sb;
        try {
        } catch (Throwable th) {
            atb.b(th, "DeviceInfo", "getReslution");
        }
        if (d != null && !"".equals(d)) {
            return d;
        }
        DisplayMetrics displayMetrics = new DisplayMetrics();
        WindowManager windowManager = (WindowManager) context.getSystemService("window");
        if (windowManager == null) {
            return "";
        }
        windowManager.getDefaultDisplay().getMetrics(displayMetrics);
        int i = displayMetrics.widthPixels;
        int i2 = displayMetrics.heightPixels;
        if (i2 > i) {
            sb = new StringBuilder();
            sb.append(i);
            sb.append(ckn.ANY_MARKER);
            sb.append(i2);
        } else {
            sb = new StringBuilder();
            sb.append(i2);
            sb.append(ckn.ANY_MARKER);
            sb.append(i);
        }
        d = sb.toString();
        return d;
    }

    public static String q(Context context) {
        try {
        } catch (Throwable th) {
            atb.b(th, "DeviceInfo", "getDeviceID");
        }
        if ((e == null || "".equals(e)) && a(context, "android.permission.READ_PHONE_STATE")) {
            TelephonyManager cj = cj(context);
            if (cj == null) {
                return "";
            }
            String deviceId = cj.getDeviceId();
            e = deviceId;
            if (deviceId == null) {
                e = "";
            }
            return e;
        }
        return e;
    }

    public static String r(Context context) {
        try {
            return t(context);
        } catch (Throwable th) {
            atb.b(th, "DeviceInfo", "getSubscriberId");
            return "";
        }
    }

    static String s(Context context) {
        try {
            return cf(context);
        } catch (Throwable th) {
            atb.b(th, "DeviceInfo", "getNetworkOperatorName");
            return "";
        }
    }

    private static String t(Context context) {
        if ((f == null || "".equals(f)) && a(context, "android.permission.READ_PHONE_STATE")) {
            TelephonyManager cj = cj(context);
            if (cj == null) {
                return "";
            }
            String subscriberId = cj.getSubscriberId();
            f = subscriberId;
            if (subscriberId == null) {
                f = "";
            }
            return f;
        }
        return f;
    }
}
