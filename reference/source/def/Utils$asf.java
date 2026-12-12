/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.asf
 * 原始类名 : Utils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/asf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.ActivityManager;
import android.app.Application;
import android.content.ContentResolver;
import android.content.Context;
import android.content.pm.PackageInfo;
import android.location.Location;
import android.net.NetworkInfo;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.SystemClock;
import android.support.v4.view.MotionEventCompat;
import android.telephony.CellLocation;
import android.telephony.TelephonyManager;
import android.telephony.gsm.GsmCellLocation;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import com.amap.api.fence.GeoFence;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.DPoint;
import com.autonavi.aps.amapapi.model.AMapLocationServer;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Random;
import org.json.JSONObject;

/* compiled from: Utils.java */
/* loaded from: classes3.dex */
public final class Utils {
    private static int a;
    private static String[] b;
    private static Hashtable<String, Long> bFv = new Hashtable<>();
    private static SimpleDateFormat bFw = null;
    private static String[] bFx = {"android.permission.ACCESS_COARSE_LOCATION", "android.permission.ACCESS_FINE_LOCATION"};

    public static byte[] R(byte[] bArr) {
        byte[] bArr2 = new byte[bArr.length + 1];
        bArr2[0] = 0;
        for (int i = 1; i <= bArr.length; i++) {
            bArr2[i] = bArr[bArr.length - i];
        }
        return bArr2;
    }

    public static float a(AMapLocation aMapLocation, AMapLocation aMapLocation2) {
        return d(new double[]{aMapLocation.getLatitude(), aMapLocation.getLongitude(), aMapLocation2.getLatitude(), aMapLocation2.getLongitude()});
    }

    public static float a(AMapLocation aMapLocation, List<GeoFence> list) {
        float f = Float.MAX_VALUE;
        if (aMapLocation != null && aMapLocation.getErrorCode() == 0 && list != null && !list.isEmpty()) {
            DPoint dPoint = new DPoint(aMapLocation.getLatitude(), aMapLocation.getLongitude());
            for (GeoFence geoFence : list) {
                float a2 = a(dPoint, geoFence.fG());
                if (a2 > geoFence.fH() && a2 < geoFence.fI()) {
                    return 0.0f;
                }
                if (a2 > geoFence.fI()) {
                    f = Math.min(f, a2 - geoFence.fI());
                }
                if (a2 < geoFence.fH()) {
                    f = Math.min(f, geoFence.fH() - a2);
                }
            }
        }
        return f;
    }

    private static float a(DPoint dPoint, DPoint dPoint2) {
        return d(new double[]{dPoint.getLatitude(), dPoint.getLongitude(), dPoint2.getLatitude(), dPoint2.getLongitude()});
    }

    public static float a(DPoint dPoint, List<DPoint> list) {
        float f = Float.MAX_VALUE;
        if (dPoint != null && list != null && !list.isEmpty()) {
            Iterator<DPoint> it = list.iterator();
            while (it.hasNext()) {
                f = Math.min(f, a(dPoint, it.next()));
            }
        }
        return f;
    }

    public static int a(int i) {
        return (i * 2) - 113;
    }

    public static int a(int i, int i2) {
        return new Random().nextInt((i2 - i) + 1) + i;
    }

    public static int a(boolean z, CellLocation cellLocation) {
        if (z || cellLocation == null) {
            return 0;
        }
        if (cellLocation instanceof GsmCellLocation) {
            return 1;
        }
        try {
            Class.forName("android.telephony.cdma.CdmaCellLocation");
            return 2;
        } catch (Throwable th) {
            asj.b(th, "Utils", "getCellLocT");
            return 0;
        }
    }

    public static long a() {
        return System.currentTimeMillis();
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x00d9  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00dc  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static List<DPoint> a(List<DPoint> list, float f) {
        double longitude;
        double latitude;
        double d;
        double d2;
        double a2;
        if (list == null) {
            return null;
        }
        if (list.size() <= 2) {
            return list;
        }
        ArrayList arrayList = new ArrayList();
        DPoint dPoint = list.get(0);
        int i = 1;
        DPoint dPoint2 = list.get(list.size() - 1);
        double d3 = 0.0d;
        double d4 = 0.0d;
        int i2 = 1;
        int i3 = 0;
        while (i2 < list.size() - i) {
            DPoint dPoint3 = list.get(i2);
            double longitude2 = dPoint3.getLongitude() - dPoint.getLongitude();
            double latitude2 = dPoint3.getLatitude() - dPoint.getLatitude();
            double longitude3 = dPoint2.getLongitude() - dPoint.getLongitude();
            double latitude3 = dPoint2.getLatitude() - dPoint.getLatitude();
            double d5 = ((longitude2 * longitude3) + (latitude2 * latitude3)) / ((longitude3 * longitude3) + (latitude3 * latitude3));
            if (d5 < d3 || (dPoint.getLongitude() == dPoint2.getLongitude() && dPoint.getLatitude() == dPoint2.getLatitude())) {
                longitude = dPoint.getLongitude();
                latitude = dPoint.getLatitude();
            } else if (d5 > 1.0d) {
                longitude = dPoint2.getLongitude();
                latitude = dPoint2.getLatitude();
            } else {
                double longitude4 = dPoint.getLongitude() + (longitude3 * d5);
                d = dPoint.getLatitude() + (d5 * latitude3);
                d2 = longitude4;
                DPoint dPoint4 = dPoint;
                int i4 = i3;
                a2 = a(new DPoint(dPoint3.getLatitude(), dPoint3.getLongitude()), new DPoint(d, d2));
                if (a2 <= d4) {
                    d4 = a2;
                    i3 = i2;
                } else {
                    i3 = i4;
                }
                i2++;
                dPoint = dPoint4;
                i = 1;
                d3 = 0.0d;
            }
            d2 = longitude;
            d = latitude;
            DPoint dPoint42 = dPoint;
            int i42 = i3;
            a2 = a(new DPoint(dPoint3.getLatitude(), dPoint3.getLongitude()), new DPoint(d, d2));
            if (a2 <= d4) {
            }
            i2++;
            dPoint = dPoint42;
            i = 1;
            d3 = 0.0d;
        }
        DPoint dPoint5 = dPoint;
        int i5 = i3;
        if (d4 < f) {
            arrayList.add(dPoint5);
            arrayList.add(dPoint2);
            return arrayList;
        }
        List<DPoint> a3 = a(list.subList(0, i5 + 1), f);
        List<DPoint> a4 = a(list.subList(i5, list.size()), f);
        arrayList.addAll(a3);
        arrayList.remove(arrayList.size() - 1);
        arrayList.addAll(a4);
        return arrayList;
    }

    public static synchronized void a(Context context, int i) {
        synchronized (asf.class) {
            if (context == null) {
                return;
            }
            try {
                apn apnVar = new DBOperation(context, apn.V(art.class), j());
                arp arpVar = new ConfigVersionInfo();
                arpVar.a(i);
                apnVar.a(arpVar, "_id=1");
            } catch (Throwable th) {
                asj.b(th, "Utils", "getDBConfigVersion");
            }
        }
    }

    public static void a(String str, int i, String str2, String... strArr) {
        Log.i("fenceErrLog", "===========================================");
        Log.i("fenceErrLog", "              " + str + "                ");
        Log.i("fenceErrLog", "===========================================");
        Log.i("fenceErrLog", "errorCode:" + i);
        Log.i("fenceErrLog", "错误信息:" + str2);
        if (strArr != null && strArr.length > 0) {
            for (String str3 : strArr) {
                Log.i("fenceErrLog", str3);
            }
        }
        Log.i("fenceErrLog", "===========================================");
    }

    private static boolean a(double d, double d2, double d3, double d4, double d5, double d6) {
        return Math.abs(((d3 - d) * (d6 - d2)) - ((d5 - d) * (d4 - d2))) < 1.0E-9d && (d - d3) * (d - d5) <= 0.0d && (d2 - d4) * (d2 - d6) <= 0.0d;
    }

    public static synchronized boolean a(long j, long j2) {
        boolean z;
        synchronized (asf.class) {
            z = false;
            if (bFw == null) {
                try {
                    bFw = new SimpleDateFormat("yyyyMMddHH", Locale.CHINA);
                } catch (Throwable th) {
                    asj.b(th, "Utils", "isSameDay part1");
                }
            } else {
                bFw.applyPattern("yyyyMMddHH");
            }
            try {
                if (bFw != null) {
                    z = bFw.format(Long.valueOf(j)).equals(bFw.format(Long.valueOf(j2)));
                }
            } catch (Throwable th2) {
                asj.b(th2, "Utils", "isSameHour");
            }
        }
        return z;
    }

    public static boolean a(Context context) {
        if (context == null) {
            return false;
        }
        try {
            return c() < 17 ? c(context, "android.provider.Settings$System") : c(context, "android.provider.Settings$Global");
        } catch (Throwable unused) {
            return false;
        }
    }

    public static boolean a(Location location, int i) {
        Bundle extras = location.getExtras();
        if ((extras != null ? extras.getInt("satellites") : 0) <= 0) {
            return true;
        }
        return i == 0 && location.getAltitude() == 0.0d && location.getBearing() == 0.0f && location.getSpeed() == 0.0f;
    }

    public static boolean a(GeoFence geoFence, int i) {
        boolean z = false;
        if ((i & 1) == 1) {
            try {
                if (geoFence.getStatus() == 1) {
                    z = true;
                }
            } catch (Throwable th) {
                asj.b(th, "Utils", "remindStatus");
                return z;
            }
        }
        if ((i & 2) == 2 && geoFence.getStatus() == 2) {
            z = true;
        }
        if ((i & 4) != 4) {
            return z;
        }
        if (geoFence.getStatus() == 3) {
            return true;
        }
        return z;
    }

    /* JADX WARN: Code restructure failed: missing block: B:71:0x0142, code lost:
    
        if ((r24 % 2) != 0) goto L28;
     */
    /* JADX WARN: Removed duplicated region for block: B:22:0x0148 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:26:0x002d A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:63:0x013b  */
    /* JADX WARN: Removed duplicated region for block: B:64:0x013c A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static boolean a(AMapLocation aMapLocation, GeoFence geoFence) {
        boolean z;
        boolean z2;
        boolean z3;
        try {
        } catch (Throwable th) {
            th = th;
            z = false;
        }
        if (c(aMapLocation) && geoFence != null && geoFence.fD() != null && !geoFence.fD().isEmpty()) {
            switch (geoFence.getType()) {
                case 0:
                case 2:
                    DPoint fG = geoFence.fG();
                    if (d(new double[]{fG.getLatitude(), fG.getLongitude(), aMapLocation.getLatitude(), aMapLocation.getLongitude()}) <= geoFence.getRadius()) {
                        return true;
                    }
                    break;
                case 1:
                case 3:
                    z = false;
                    for (List<DPoint> list : geoFence.fD()) {
                        try {
                            double longitude = aMapLocation.getLongitude();
                            double latitude = aMapLocation.getLatitude();
                            double latitude2 = aMapLocation.getLatitude();
                            if (list.size() >= 3) {
                                if (!list.get(0).equals(list.get(list.size() - 1))) {
                                    list.add(list.get(0));
                                }
                                int i = 0;
                                int i2 = 0;
                                while (true) {
                                    if (i >= list.size() - 1) {
                                        break;
                                    } else {
                                        double longitude2 = list.get(i).getLongitude();
                                        double latitude3 = list.get(i).getLatitude();
                                        int i3 = i + 1;
                                        double longitude3 = list.get(i3).getLongitude();
                                        double latitude4 = list.get(i3).getLatitude();
                                        if (!a(longitude, latitude, longitude2, latitude3, longitude3, latitude4)) {
                                            double d = latitude4 - latitude3;
                                            if (Math.abs(d) >= 1.0E-9d) {
                                                if (a(longitude2, latitude3, longitude, latitude, 180.0d, latitude2)) {
                                                    if (latitude3 <= latitude4) {
                                                    }
                                                    i2++;
                                                } else if (!a(longitude3, latitude4, longitude, latitude, 180.0d, latitude2)) {
                                                    double d2 = longitude3 - longitude2;
                                                    double d3 = latitude2 - latitude;
                                                    double d4 = 180.0d - longitude;
                                                    double d5 = (d2 * d3) - (d * d4);
                                                    if (d5 != 0.0d) {
                                                        double d6 = latitude3 - latitude;
                                                        double d7 = longitude2 - longitude;
                                                        double d8 = ((d4 * d6) - (d3 * d7)) / d5;
                                                        double d9 = ((d6 * d2) - (d7 * d)) / d5;
                                                        if (d8 >= 0.0d && d8 <= 1.0d && d9 >= 0.0d && d9 <= 1.0d) {
                                                            z3 = true;
                                                            if (!z3) {
                                                                i2++;
                                                            }
                                                        }
                                                    }
                                                    z3 = false;
                                                    if (!z3) {
                                                    }
                                                } else if (latitude4 > latitude3) {
                                                    i2++;
                                                }
                                            }
                                            i = i3;
                                        }
                                    }
                                }
                                z2 = true;
                                if (!z2) {
                                    z = true;
                                }
                            }
                            z2 = false;
                            if (!z2) {
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            asj.b(th, "Utils", "isInGeoFence");
                            return z;
                        }
                    }
                    return z;
            }
        }
        return false;
    }

    public static boolean a(String str) {
        if (TextUtils.isEmpty(str) || !TextUtils.isDigitsOnly(str)) {
            return false;
        }
        return ",111,123,134,199,202,204,206,208,212,213,214,216,218,219,220,222,225,226,228,230,231,232,234,235,238,240,242,244,246,247,248,250,255,257,259,260,262,266,268,270,272,274,276,278,280,282,283,284,286,288,289,290,292,293,294,295,297,302,308,310,311,312,313,314,315,316,310,330,332,334,338,340,342,344,346,348,350,352,354,356,358,360,362,363,364,365,366,368,370,372,374,376,400,401,402,404,405,406,410,412,413,414,415,416,417,418,419,420,421,422,424,425,426,427,428,429,430,431,432,434,436,437,438,440,441,450,452,454,455,456,457,466,467,470,472,502,505,510,514,515,520,525,528,530,534,535,536,537,539,540,541,542,543,544,545,546,547,548,549,550,551,552,553,555,560,598,602,603,604,605,606,607,608,609,610,611,612,613,614,615,616,617,618,619,620,621,622,623,624,625,626,627,628,629,630,631,632,633,634,635,636,637,638,639,640,641,642,643,645,646,647,648,649,650,651,652,653,654,655,657,659,665,702,704,706,708,710,712,714,716,722,724,730,732,734,736,738,740,742,744,746,748,750,850,901,".contains("," + str + ",");
    }

    public static byte[] a(byte[] bArr) {
        try {
            return asy.b(bArr);
        } catch (Throwable th) {
            asj.b(th, "Utils", "gz");
            return null;
        }
    }

    public static String[] a(TelephonyManager telephonyManager) {
        int i;
        String networkOperator = telephonyManager != null ? telephonyManager.getNetworkOperator() : null;
        String[] strArr = {"0", "0"};
        if (!TextUtils.isEmpty(networkOperator) && TextUtils.isDigitsOnly(networkOperator) && networkOperator.length() > 4) {
            strArr[0] = networkOperator.substring(0, 3);
            char[] charArray = networkOperator.substring(3).toCharArray();
            int i2 = 0;
            while (i2 < charArray.length && Character.isDigit(charArray[i2])) {
                i2++;
            }
            strArr[1] = networkOperator.substring(3, i2 + 3);
        }
        try {
            i = Integer.parseInt(strArr[0]);
        } catch (Throwable th) {
            asj.b(th, "Utils", "getMccMnc");
            i = 0;
        }
        if (i == 0) {
            strArr[0] = "0";
        }
        if (strArr[0].equals("0") || strArr[1].equals("0")) {
            return (strArr[0].equals("0") && strArr[1].equals("0") && b != null) ? b : strArr;
        }
        b = strArr;
        return strArr;
    }

    public static DPoint af(List<DPoint> list) {
        DPoint dPoint = new DPoint();
        if (list == null) {
            return dPoint;
        }
        try {
            double d = 0.0d;
            double d2 = 0.0d;
            for (DPoint dPoint2 : list) {
                d += dPoint2.getLatitude();
                d2 += dPoint2.getLongitude();
            }
            double size = list.size();
            Double.isNaN(size);
            double w = w(d / size);
            double size2 = list.size();
            Double.isNaN(size2);
            return new DPoint(w, w(d2 / size2));
        } catch (Throwable th) {
            asj.b(th, "GeoFenceUtil", "getPolygonCenter");
            return dPoint;
        }
    }

    public static float au(float f) {
        double d = f;
        Double.isNaN(d);
        double d2 = (long) (d * 100.0d);
        Double.isNaN(d2);
        return (float) (d2 / 100.0d);
    }

    public static double b(double d) {
        double d2 = (long) (d * 1000000.0d);
        Double.isNaN(d2);
        return d2 / 1000000.0d;
    }

    public static float b(DPoint dPoint, List<DPoint> list) {
        float f = Float.MIN_VALUE;
        if (dPoint != null && list != null && !list.isEmpty()) {
            Iterator<DPoint> it = list.iterator();
            while (it.hasNext()) {
                f = Math.max(f, a(dPoint, it.next()));
            }
        }
        return f;
    }

    public static int b(NetworkInfo networkInfo) {
        if (networkInfo != null && networkInfo.isAvailable() && networkInfo.isConnected()) {
            return networkInfo.getType();
        }
        return -1;
    }

    public static long b() {
        return SystemClock.elapsedRealtime();
    }

    public static synchronized String b(int i) {
        String str;
        synchronized (asf.class) {
            str = "其他错误";
            switch (i) {
                case 0:
                    str = "success";
                    break;
                case 1:
                    str = "重要参数为空";
                    break;
                case 2:
                    str = "WIFI信息不足";
                    break;
                case 3:
                    str = "请求参数获取出现异常";
                    break;
                case 4:
                    str = "网络连接异常";
                    break;
                case 5:
                    str = "解析数据异常";
                    break;
                case 6:
                    str = "定位结果错误";
                    break;
                case 7:
                    str = "KEY错误";
                    break;
                case 8:
                    str = "其他错误";
                    break;
                case 9:
                    str = "初始化异常";
                    break;
                case 10:
                    str = "定位服务启动失败";
                    break;
                case 11:
                    str = "错误的基站信息，请检查是否插入SIM卡";
                    break;
                case 12:
                    str = "缺少定位权限";
                    break;
                case 13:
                    str = "网络定位失败，请检查设备是否插入sim卡，是否开启移动网络或开启了wifi模块";
                    break;
                case 14:
                    str = "GPS 定位失败，由于设备当前 GPS 状态差,建议持设备到相对开阔的露天场所再次尝试";
                    break;
                case 15:
                    str = "当前返回位置为模拟软件返回，请关闭模拟软件，或者在option中设置允许模拟";
                    break;
            }
        }
        return str;
    }

    public static String b(Context context) {
        PackageInfo packageInfo;
        if (!TextUtils.isEmpty(asj.d)) {
            return asj.d;
        }
        if (context == null) {
            return null;
        }
        try {
            packageInfo = context.getPackageManager().getPackageInfo(context.getApplicationContext().getPackageName(), 64);
        } catch (Throwable th) {
            asj.b(th, "Utils", "getAppName part");
            packageInfo = null;
        }
        try {
            if (TextUtils.isEmpty(null)) {
                asj.e = null;
            }
        } catch (Throwable th2) {
            asj.b(th2, "Utils", "getAppName");
        }
        StringBuilder sb = new StringBuilder();
        if (packageInfo != null) {
            CharSequence loadLabel = packageInfo.applicationInfo != null ? packageInfo.applicationInfo.loadLabel(context.getPackageManager()) : null;
            if (loadLabel != null) {
                sb.append(loadLabel.toString());
            }
            if (!TextUtils.isEmpty(packageInfo.versionName)) {
                sb.append(packageInfo.versionName);
            }
        }
        String c = asr.c(context);
        if (!TextUtils.isEmpty(c)) {
            sb.append(",");
            sb.append(c);
        }
        if (!TextUtils.isEmpty(null)) {
            sb.append(",");
            sb.append((String) null);
        }
        String sb2 = sb.toString();
        asj.d = sb2;
        return sb2;
    }

    public static String b(TelephonyManager telephonyManager) {
        return asj.bGk.get(telephonyManager != null ? telephonyManager.getNetworkType() : 0, "UNKWN");
    }

    public static String b(byte[] bArr) {
        return asy.T(bArr);
    }

    public static boolean b(AMapLocation aMapLocation, GeoFence geoFence) {
        boolean z = true;
        try {
            if (!a(aMapLocation, geoFence)) {
                if (geoFence.getStatus() != 2) {
                    try {
                        geoFence.setStatus(2);
                        geoFence.l(-1L);
                    } catch (Throwable th) {
                        th = th;
                        asj.b(th, "Utils", "isFenceStatusChanged");
                        return z;
                    }
                }
                z = false;
            } else if (geoFence.fF() == -1) {
                if (geoFence.getStatus() != 1) {
                    geoFence.l(SystemClock.elapsedRealtime());
                    geoFence.setStatus(1);
                }
                z = false;
            } else {
                if (geoFence.getStatus() != 3 && SystemClock.elapsedRealtime() - geoFence.fF() > 600000) {
                    geoFence.setStatus(3);
                }
                z = false;
            }
        } catch (Throwable th2) {
            th = th2;
            z = false;
        }
        return z;
    }

    public static boolean b(String str) {
        return (TextUtils.isEmpty(str) || str.equals("00:00:00:00:00:00") || str.contains(" :")) ? false : true;
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x002e, code lost:
    
        if (r2.importance == 100) goto L12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x0030, code lost:
    
        return true;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static boolean bR(Context context) {
        try {
            Iterator<ActivityManager.RunningAppProcessInfo> it = ((ActivityManager) context.getSystemService("activity")).getRunningAppProcesses().iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                ActivityManager.RunningAppProcessInfo next = it.next();
                if (next.processName.equals(context.getPackageName())) {
                    break;
                }
            }
            return false;
        } catch (Throwable th) {
            asj.b(th, "Utils", "isApplicationBroughtToBackground");
            return true;
        }
    }

    public static byte[] bU(long j) {
        byte[] bArr = new byte[8];
        for (int i = 0; i < bArr.length; i++) {
            bArr[i] = (byte) ((j >> (i << 3)) & 255);
        }
        return bArr;
    }

    public static NetworkInfo bX(Context context) {
        try {
            return asv.ce(context);
        } catch (Throwable th) {
            asj.b(th, "Utils", "getNetWorkInfo");
            return null;
        }
    }

    public static synchronized int bY(Context context) {
        int i;
        synchronized (asf.class) {
            i = -1;
            try {
                List g = new DBOperation(context, apn.V(art.class), j()).g("_id=1", arp.class);
                if (g != null && g.size() > 0) {
                    i = ((arp) g.get(0)).a();
                }
            } catch (Throwable th) {
                asj.b(th, "Utils", "getDBConfigVersion");
            }
        }
        return i;
    }

    public static double c(double d) {
        double d2 = (long) (d * 100.0d);
        Double.isNaN(d2);
        return d2 / 100.0d;
    }

    public static int c() {
        try {
            try {
                return ((Integer) aqh.O("android.os.Build$VERSION", "SDK_INT")).intValue();
            } catch (Throwable unused) {
                return Integer.parseInt(aqh.O("android.os.Build$VERSION", "SDK").toString());
            }
        } catch (Throwable unused2) {
            return 0;
        }
    }

    public static int c(int i) {
        int i2;
        switch (i) {
            case 10000:
                i2 = 0;
                break;
            case com.mimikko.mimikkoui.task.f.cPr /* 10001 */:
            case com.mimikko.mimikkoui.task.f.cPs /* 10002 */:
            case 10007:
            case 10008:
            case 10009:
            case 10012:
            case 10013:
                i2 = 7;
                break;
            case 10003:
            case 10004:
            case 10005:
            case 10006:
            case 10010:
            case 10011:
            case 10014:
            case 10015:
            case 10016:
            case 10017:
                i2 = 4;
                break;
            default:
                switch (i) {
                    case 20000:
                    case 20001:
                    case 20002:
                        i2 = 1;
                        break;
                    case 20003:
                    default:
                        i2 = 8;
                        break;
                }
        }
        if (i2 != 0) {
            a("添加围栏失败", i2, "searchErrCode is " + i2, new String[0]);
        }
        return i2;
    }

    public static String c(String str) {
        return o(str, 0);
    }

    private static boolean c(Context context, String str) throws Throwable {
        return ((Integer) aqh.a(str, "getInt", new Object[]{context.getContentResolver(), ((String) aqh.O(str, "AIRPLANE_MODE_ON")).toString()}, (Class<?>[]) new Class[]{ContentResolver.class, String.class})).intValue() == 1;
    }

    public static boolean c(AMapLocation aMapLocation) {
        if (aMapLocation != null && aMapLocation.getErrorCode() == 0) {
            return d(aMapLocation);
        }
        return false;
    }

    public static byte[] c(String str, byte[] bArr) {
        return d(Integer.parseInt(str), (byte[]) null);
    }

    public static float d(double[] dArr) {
        if (dArr.length != 4) {
            return 0.0f;
        }
        float[] fArr = new float[1];
        Location.distanceBetween(dArr[0], dArr[1], dArr[2], dArr[3], fArr);
        return fArr[0];
    }

    public static String d() {
        return Build.MODEL;
    }

    public static String d(String str) {
        if (str == null || str.length() == 0) {
            return "";
        }
        try {
            return new String(Base64.decode(str, 0), "UTF-8");
        } catch (Throwable th) {
            asj.b(th, "Utils", "base642Str");
            return null;
        }
    }

    public static boolean d(AMapLocation aMapLocation) {
        double longitude = aMapLocation.getLongitude();
        double latitude = aMapLocation.getLatitude();
        return !(longitude == 0.0d && latitude == 0.0d) && longitude <= 180.0d && latitude <= 90.0d && longitude >= -180.0d && latitude >= -90.0d;
    }

    public static byte[] d(int i, byte[] bArr) {
        if (bArr == null || bArr.length < 2) {
            bArr = new byte[2];
        }
        bArr[0] = (byte) (i & 255);
        bArr[1] = (byte) ((i & MotionEventCompat.ACTION_POINTER_INDEX_MASK) >> 8);
        return bArr;
    }

    public static byte[] d(String str, byte[] bArr) {
        return e(Integer.parseInt(str), null);
    }

    public static String e() {
        return Build.VERSION.RELEASE;
    }

    public static boolean e(AMapLocationServer aMapLocationServer) {
        if (aMapLocationServer == null || aMapLocationServer.c().equals("8") || aMapLocationServer.c().equals("5") || aMapLocationServer.c().equals("6")) {
            return false;
        }
        return d(aMapLocationServer);
    }

    public static byte[] e(int i, byte[] bArr) {
        if (bArr == null || bArr.length < 4) {
            bArr = new byte[4];
        }
        for (int i2 = 0; i2 < bArr.length; i2++) {
            bArr[i2] = (byte) (i >> (i2 << 3));
        }
        return bArr;
    }

    public static boolean f() {
        return a(0, 1) == 1;
    }

    public static synchronized boolean f(Context context) {
        boolean z;
        int i;
        synchronized (asf.class) {
            z = false;
            if (Build.VERSION.SDK_INT < 23 || context.getApplicationInfo().targetSdkVersion < 23) {
                for (String str : bFx) {
                    if (context.checkCallingOrSelfPermission(str) != 0) {
                        break;
                    }
                }
                z = true;
            } else {
                Application application = (Application) context;
                for (String str2 : bFx) {
                    try {
                        i = aqh.g(application.getBaseContext(), "checkSelfPermission", str2);
                    } catch (Throwable unused) {
                        i = 0;
                    }
                    if (i != 0) {
                        break;
                    }
                }
                z = true;
            }
        }
        return z;
    }

    public static boolean f(JSONObject jSONObject, String str) {
        return asy.f(jSONObject, str);
    }

    public static void g() {
        bFv.clear();
    }

    public static String h() {
        try {
            return asw.a("S128DF1572465B890OE3F7A13167KLEI".getBytes("UTF-8")).substring(20);
        } catch (Throwable unused) {
            return "";
        }
    }

    public static byte[] h(byte[] bArr, int i, int i2) {
        byte[] bArr2 = new byte[16];
        System.arraycopy(bArr, 10, bArr2, 0, Math.min(26, bArr.length) - 10);
        return bArr2;
    }

    public static boolean i() {
        return "mounted".equals(Environment.getExternalStorageState());
    }

    public static String j() {
        if (!i()) {
            return null;
        }
        return Environment.getExternalStorageDirectory().getAbsolutePath() + File.separator + "amap" + File.separator + "openamaplocationsdk" + File.separator;
    }

    private static String o(String str, int i) {
        byte[] bArr;
        try {
            bArr = str.getBytes("UTF-8");
        } catch (Throwable th) {
            asj.b(th, "Utils", "str2Base64");
            bArr = null;
        }
        return Base64.encodeToString(bArr, 0);
    }

    public static synchronized boolean s(long j, long j2) {
        boolean z;
        synchronized (asf.class) {
            z = false;
            if (bFw == null) {
                try {
                    bFw = new SimpleDateFormat("yyyyMMdd", Locale.CHINA);
                } catch (Throwable th) {
                    asj.b(th, "Utils", "isSameDay part1");
                }
            } else {
                bFw.applyPattern("yyyyMMdd");
            }
            try {
                if (bFw != null) {
                    z = bFw.format(Long.valueOf(j)).equals(bFw.format(Long.valueOf(j2)));
                }
            } catch (Throwable th2) {
                asj.b(th2, "Utils", "isSameDay");
            }
        }
        return z;
    }

    public static synchronized boolean t(long j, long j2) {
        synchronized (asf.class) {
            if (!s(j, j2)) {
                return false;
            }
            Calendar calendar = Calendar.getInstance(Locale.CHINA);
            calendar.setTimeInMillis(j);
            int i = calendar.get(11);
            calendar.setTimeInMillis(j2);
            int i2 = calendar.get(11);
            boolean z = true;
            if (i <= 12 ? i2 > 12 : i2 <= 12) {
                z = false;
            }
            return z;
        }
    }

    public static double w(double d) {
        double d2 = (long) (d * 1000000.0d);
        Double.isNaN(d2);
        return d2 / 1000000.0d;
    }

    public static Object w(Context context, String str) {
        if (context == null) {
            return null;
        }
        try {
            return context.getApplicationContext().getSystemService(str);
        } catch (Throwable th) {
            asj.b(th, "Utils", "getServ");
            return null;
        }
    }

    public static synchronized boolean x(Context context, String str) {
        boolean z;
        synchronized (asf.class) {
            z = false;
            try {
                if (context.getPackageManager().getPackageInfo(str, 0) != null) {
                    z = true;
                }
            } catch (Throwable unused) {
            }
        }
        return z;
    }
}
