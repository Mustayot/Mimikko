package com.tencent.bugly.crashreport.common.info;

import android.content.Context;
import android.content.pm.PackageManager;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.Environment;
import android.os.Process;
import android.os.StatFs;
import android.provider.Settings;
import android.support.v4.os.EnvironmentCompat;
import android.telephony.TelephonyManager;
import com.tencent.bugly.proguard.an;
import com.tencent.bugly.proguard.ap;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import def.atp;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.UnsupportedEncodingException;
import java.lang.reflect.Method;
import java.net.NetworkInterface;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Locale;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class b {
    private static final String[] a = {"/su", "/su/bin/su", "/sbin/su", "/data/local/xbin/su", "/data/local/bin/su", "/data/local/su", "/system/xbin/su", "/system/bin/su", "/system/sd/xbin/su", "/system/bin/failsafe/su", "/system/bin/cufsdosck", "/system/xbin/cufsdosck", "/system/bin/cufsmgr", "/system/xbin/cufsmgr", "/system/bin/cufaevdd", "/system/xbin/cufaevdd", "/system/bin/conbb", "/system/xbin/conbb"};
    private static final String[] b = {"com.ami.duosupdater.ui", "com.ami.launchmetro", "com.ami.syncduosservices", "com.bluestacks.home", "com.bluestacks.windowsfilemanager", "com.bluestacks.settings", "com.bluestacks.bluestackslocationprovider", "com.bluestacks.appsettings", "com.bluestacks.bstfolder", "com.bluestacks.BstCommandProcessor", "com.bluestacks.s2p", "com.bluestacks.setup", "com.kaopu001.tiantianserver", "com.kpzs.helpercenter", "com.kaopu001.tiantianime", "com.android.development_settings", "com.android.development", "com.android.customlocale2", "com.genymotion.superuser", "com.genymotion.clipboardproxy", "com.uc.xxzs.keyboard", "com.uc.xxzs", "com.blue.huang17.agent", "com.blue.huang17.launcher", "com.blue.huang17.ime", "com.microvirt.guide", "com.microvirt.market", "com.microvirt.memuime", "cn.itools.vm.launcher", "cn.itools.vm.proxy", "cn.itools.vm.softkeyboard", "cn.itools.avdmarket", "com.syd.IME", "com.bignox.app.store.hd", "com.bignox.launcher", "com.bignox.app.phone", "com.bignox.app.noxservice", "com.android.noxpush", "com.haimawan.push", "me.haima.helpcenter", "com.windroy.launcher", "com.windroy.superuser", "com.windroy.launcher", "com.windroy.ime", "com.android.flysilkworm", "com.android.emu.inputservice", "com.tiantian.ime", "com.microvirt.launcher", "me.le8.androidassist", "com.vphone.helper", "com.vphone.launcher", "com.duoyi.giftcenter.giftcenter"};
    private static final String[] c = {"/sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq", "/system/lib/libc_malloc_debug_qemu.so", "/sys/qemu_trace", "/system/bin/qemu-props", "/dev/socket/qemud", "/dev/qemu_pipe", "/dev/socket/baseband_genyd", "/dev/socket/genyd"};
    private static String d = null;
    private static String e = null;

    public static String a() {
        try {
            return Build.MODEL;
        } catch (Throwable th) {
            if (an.a(th)) {
                return CommonNetImpl.FAIL;
            }
            th.printStackTrace();
            return CommonNetImpl.FAIL;
        }
    }

    public static String b() {
        try {
            return Build.VERSION.RELEASE;
        } catch (Throwable th) {
            if (an.a(th)) {
                return CommonNetImpl.FAIL;
            }
            th.printStackTrace();
            return CommonNetImpl.FAIL;
        }
    }

    public static int c() {
        try {
            return Build.VERSION.SDK_INT;
        } catch (Throwable th) {
            if (an.a(th)) {
                return -1;
            }
            th.printStackTrace();
            return -1;
        }
    }

    public static String a(Context context) {
        String str = null;
        if (context == null) {
            return null;
        }
        if (!AppInfo.a(context, "android.permission.READ_PHONE_STATE")) {
            an.d("no READ_PHONE_STATE permission to get IMEI", new Object[0]);
            return null;
        }
        try {
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
            if (telephonyManager == null) {
                return null;
            }
            String deviceId = telephonyManager.getDeviceId();
            if (deviceId == null) {
                return deviceId;
            }
            try {
                return deviceId.toLowerCase();
            } catch (Throwable unused) {
                str = deviceId;
                an.a("Failed to get IMEI.", new Object[0]);
                return str;
            }
        } catch (Throwable unused2) {
        }
    }

    public static String b(Context context) {
        String str = null;
        if (context == null) {
            return null;
        }
        if (!AppInfo.a(context, "android.permission.READ_PHONE_STATE")) {
            an.d("no READ_PHONE_STATE permission to get IMSI", new Object[0]);
            return null;
        }
        try {
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
            if (telephonyManager == null) {
                return null;
            }
            String subscriberId = telephonyManager.getSubscriberId();
            if (subscriberId == null) {
                return subscriberId;
            }
            try {
                return subscriberId.toLowerCase();
            } catch (Throwable unused) {
                str = subscriberId;
                an.a("Failed to get IMSI.", new Object[0]);
                return str;
            }
        } catch (Throwable unused2) {
        }
    }

    public static String c(Context context) {
        String str = CommonNetImpl.FAIL;
        if (context == null) {
            return CommonNetImpl.FAIL;
        }
        try {
            String string = Settings.Secure.getString(context.getContentResolver(), SocializeProtocolConstants.PROTOCOL_KEY_ANDROID_ID);
            if (string == null) {
                return "null";
            }
            try {
                return string.toLowerCase();
            } catch (Throwable th) {
                str = string;
                th = th;
                if (an.a(th)) {
                    return str;
                }
                an.a("Failed to get Android ID.", new Object[0]);
                return str;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:33:0x0065  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String d(Context context) {
        WifiInfo connectionInfo;
        String str = CommonNetImpl.FAIL;
        if (context == null) {
            return CommonNetImpl.FAIL;
        }
        try {
            WifiManager wifiManager = (WifiManager) context.getSystemService("wifi");
            if (wifiManager != null && (connectionInfo = wifiManager.getConnectionInfo()) != null) {
                String macAddress = connectionInfo.getMacAddress();
                if (macAddress != null) {
                    try {
                        if (macAddress.equals("02:00:00:00:00:00")) {
                        }
                        str = macAddress;
                    } catch (Throwable th) {
                        th = th;
                        str = macAddress;
                        if (!an.a(th)) {
                            th.printStackTrace();
                        }
                        if (str == null) {
                        }
                        an.c("MAC address: %s", str);
                        return str.toLowerCase();
                    }
                }
                String b2 = ap.b(context, "wifi.interface");
                an.c("MAC interface: %s", b2);
                NetworkInterface byName = NetworkInterface.getByName(b2);
                if (byName == null) {
                    byName = NetworkInterface.getByName("wlan0");
                }
                if (byName == null) {
                    byName = NetworkInterface.getByName("eth0");
                }
                if (byName != null) {
                    str = ap.e(byName.getHardwareAddress());
                }
                str = macAddress;
            }
        } catch (Throwable th2) {
            th = th2;
        }
        if (str == null) {
            str = "null";
        }
        an.c("MAC address: %s", str);
        return str.toLowerCase();
    }

    /* JADX WARN: Unreachable blocks removed: 1, instructions: 1 */
    public static String e(Context context) {
        if (context == null) {
            return CommonNetImpl.FAIL;
        }
        try {
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
            if (telephonyManager == null) {
                return CommonNetImpl.FAIL;
            }
            String simSerialNumber = telephonyManager.getSimSerialNumber();
            return simSerialNumber == null ? "null" : simSerialNumber;
        } catch (Throwable unused) {
            an.a("Failed to get SIM serial number.", new Object[0]);
            return CommonNetImpl.FAIL;
        }
    }

    public static String d() {
        try {
            return Build.SERIAL;
        } catch (Throwable unused) {
            an.a("Failed to get hardware serial number.", new Object[0]);
            return CommonNetImpl.FAIL;
        }
    }

    public static boolean e() {
        try {
            return Environment.getExternalStorageState().equals("mounted");
        } catch (Throwable th) {
            if (an.a(th)) {
                return false;
            }
            th.printStackTrace();
            return false;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:4:0x0052, code lost:
    
        r0 = java.lang.System.getProperty("os.arch");
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String a(Context context, boolean z) {
        String str = null;
        if (z) {
            try {
                String b2 = ap.b(context, "ro.product.cpu.abilist");
                if (ap.a(b2) || b2.equals(CommonNetImpl.FAIL)) {
                    b2 = ap.b(context, "ro.product.cpu.abi");
                }
                if (!ap.a(b2) && !b2.equals(CommonNetImpl.FAIL)) {
                    an.b(b.class, "ABI list: " + b2, new Object[0]);
                    str = b2.split(",")[0];
                }
            } catch (Throwable th) {
                if (an.a(th)) {
                    return CommonNetImpl.FAIL;
                }
                th.printStackTrace();
                return CommonNetImpl.FAIL;
            }
        }
        return "" + str;
    }

    public static long f() {
        try {
            StatFs statFs = new StatFs(Environment.getDataDirectory().getPath());
            return statFs.getBlockCount() * statFs.getBlockSize();
        } catch (Throwable th) {
            if (!an.a(th)) {
                th.printStackTrace();
            }
            return -1L;
        }
    }

    public static long g() {
        try {
            StatFs statFs = new StatFs(Environment.getDataDirectory().getPath());
            return statFs.getAvailableBlocks() * statFs.getBlockSize();
        } catch (Throwable th) {
            if (!an.a(th)) {
                th.printStackTrace();
            }
            return -1L;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r0v16 */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r0v5, types: [java.io.BufferedReader] */
    public static long h() {
        FileReader fileReader;
        Throwable th;
        Throwable th2;
        BufferedReader bufferedReader;
        ?? r0 = "/proc/meminfo";
        try {
            try {
                fileReader = new FileReader("/proc/meminfo");
            } catch (Throwable th3) {
                th = th3;
            }
            try {
                bufferedReader = new BufferedReader(fileReader, 2048);
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        try {
                            bufferedReader.close();
                        } catch (IOException e2) {
                            if (!an.a(e2)) {
                                e2.printStackTrace();
                            }
                        }
                        try {
                            fileReader.close();
                        } catch (IOException e3) {
                            if (!an.a(e3)) {
                                e3.printStackTrace();
                            }
                        }
                        return -1L;
                    }
                    long parseLong = Long.parseLong(readLine.split(":\\s+", 2)[1].toLowerCase().replace("kb", "").trim()) * 1024;
                    try {
                        bufferedReader.close();
                    } catch (IOException e4) {
                        if (!an.a(e4)) {
                            e4.printStackTrace();
                        }
                    }
                    try {
                        fileReader.close();
                    } catch (IOException e5) {
                        if (!an.a(e5)) {
                            e5.printStackTrace();
                        }
                    }
                    return parseLong;
                } catch (Throwable th4) {
                    th2 = th4;
                    if (!an.a(th2)) {
                        th2.printStackTrace();
                    }
                    if (bufferedReader != null) {
                        try {
                            bufferedReader.close();
                        } catch (IOException e6) {
                            if (!an.a(e6)) {
                                e6.printStackTrace();
                            }
                        }
                    }
                    if (fileReader == null) {
                        return -2L;
                    }
                    try {
                        fileReader.close();
                        return -2L;
                    } catch (IOException e7) {
                        if (an.a(e7)) {
                            return -2L;
                        }
                        e7.printStackTrace();
                        return -2L;
                    }
                }
            } catch (Throwable th5) {
                th = th5;
                r0 = 0;
                if (r0 != 0) {
                    try {
                        r0.close();
                    } catch (IOException e8) {
                        if (!an.a(e8)) {
                            e8.printStackTrace();
                        }
                    }
                }
                if (fileReader != null) {
                    try {
                        fileReader.close();
                    } catch (IOException e9) {
                        if (!an.a(e9)) {
                            e9.printStackTrace();
                        }
                    }
                }
                throw th;
            }
        } catch (Throwable th6) {
            fileReader = null;
            th = th6;
            r0 = 0;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r0v18 */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5, types: [java.io.BufferedReader] */
    public static long i() {
        FileReader fileReader;
        Throwable th;
        BufferedReader bufferedReader;
        Throwable th2;
        ?? r0 = "/proc/meminfo";
        try {
            try {
                fileReader = new FileReader("/proc/meminfo");
            } catch (Throwable th3) {
                th2 = th3;
            }
            try {
                bufferedReader = new BufferedReader(fileReader, 2048);
                try {
                    bufferedReader.readLine();
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        try {
                            bufferedReader.close();
                        } catch (IOException e2) {
                            if (!an.a(e2)) {
                                e2.printStackTrace();
                            }
                        }
                        try {
                            fileReader.close();
                        } catch (IOException e3) {
                            if (!an.a(e3)) {
                                e3.printStackTrace();
                            }
                        }
                        return -1L;
                    }
                    long parseLong = (Long.parseLong(readLine.split(":\\s+", 2)[1].toLowerCase().replace("kb", "").trim()) * 1024) + 0;
                    String readLine2 = bufferedReader.readLine();
                    if (readLine2 == null) {
                        try {
                            bufferedReader.close();
                        } catch (IOException e4) {
                            if (!an.a(e4)) {
                                e4.printStackTrace();
                            }
                        }
                        try {
                            fileReader.close();
                        } catch (IOException e5) {
                            if (!an.a(e5)) {
                                e5.printStackTrace();
                            }
                        }
                        return -1L;
                    }
                    long parseLong2 = parseLong + (Long.parseLong(readLine2.split(":\\s+", 2)[1].toLowerCase().replace("kb", "").trim()) * 1024);
                    String readLine3 = bufferedReader.readLine();
                    if (readLine3 == null) {
                        try {
                            bufferedReader.close();
                        } catch (IOException e6) {
                            if (!an.a(e6)) {
                                e6.printStackTrace();
                            }
                        }
                        try {
                            fileReader.close();
                        } catch (IOException e7) {
                            if (!an.a(e7)) {
                                e7.printStackTrace();
                            }
                        }
                        return -1L;
                    }
                    long parseLong3 = parseLong2 + (Long.parseLong(readLine3.split(":\\s+", 2)[1].toLowerCase().replace("kb", "").trim()) * 1024);
                    try {
                        bufferedReader.close();
                    } catch (IOException e8) {
                        if (!an.a(e8)) {
                            e8.printStackTrace();
                        }
                    }
                    try {
                        fileReader.close();
                    } catch (IOException e9) {
                        if (!an.a(e9)) {
                            e9.printStackTrace();
                        }
                    }
                    return parseLong3;
                } catch (Throwable th4) {
                    th = th4;
                    if (!an.a(th)) {
                        th.printStackTrace();
                    }
                    if (bufferedReader != null) {
                        try {
                            bufferedReader.close();
                        } catch (IOException e10) {
                            if (!an.a(e10)) {
                                e10.printStackTrace();
                            }
                        }
                    }
                    if (fileReader == null) {
                        return -2L;
                    }
                    try {
                        fileReader.close();
                        return -2L;
                    } catch (IOException e11) {
                        if (an.a(e11)) {
                            return -2L;
                        }
                        e11.printStackTrace();
                        return -2L;
                    }
                }
            } catch (Throwable th5) {
                th = th5;
                bufferedReader = null;
            }
        } catch (Throwable th6) {
            fileReader = null;
            th = th6;
            bufferedReader = null;
        }
    }

    public static long j() {
        if (!e()) {
            return 0L;
        }
        try {
            StatFs statFs = new StatFs(Environment.getExternalStorageDirectory().getPath());
            return statFs.getBlockCount() * statFs.getBlockSize();
        } catch (Throwable th) {
            if (an.a(th)) {
                return -2L;
            }
            th.printStackTrace();
            return -2L;
        }
    }

    public static long k() {
        if (!e()) {
            return 0L;
        }
        try {
            StatFs statFs = new StatFs(Environment.getExternalStorageDirectory().getPath());
            return statFs.getAvailableBlocks() * statFs.getBlockSize();
        } catch (Throwable th) {
            if (an.a(th)) {
                return -2L;
            }
            th.printStackTrace();
            return -2L;
        }
    }

    public static String l() {
        try {
            return Locale.getDefault().getCountry();
        } catch (Throwable th) {
            if (an.a(th)) {
                return CommonNetImpl.FAIL;
            }
            th.printStackTrace();
            return CommonNetImpl.FAIL;
        }
    }

    public static String m() {
        try {
            return Build.BRAND;
        } catch (Throwable th) {
            if (an.a(th)) {
                return CommonNetImpl.FAIL;
            }
            th.printStackTrace();
            return CommonNetImpl.FAIL;
        }
    }

    public static String f(Context context) {
        TelephonyManager telephonyManager;
        String str;
        try {
            NetworkInfo activeNetworkInfo = ((ConnectivityManager) context.getSystemService("connectivity")).getActiveNetworkInfo();
            if (activeNetworkInfo == null) {
                return null;
            }
            if (activeNetworkInfo.getType() != 1) {
                if (activeNetworkInfo.getType() == 0 && (telephonyManager = (TelephonyManager) context.getSystemService("phone")) != null) {
                    int networkType = telephonyManager.getNetworkType();
                    switch (networkType) {
                        case 1:
                            str = "GPRS";
                            break;
                        case 2:
                            str = "EDGE";
                            break;
                        case 3:
                            str = "UMTS";
                            break;
                        case 4:
                            str = "CDMA";
                            break;
                        case 5:
                            str = "EVDO_0";
                            break;
                        case 6:
                            str = "EVDO_A";
                            break;
                        case 7:
                            str = "1xRTT";
                            break;
                        case 8:
                            str = "HSDPA";
                            break;
                        case 9:
                            str = "HSUPA";
                            break;
                        case 10:
                            str = "HSPA";
                            break;
                        case 11:
                            str = "iDen";
                            break;
                        case 12:
                            str = "EVDO_B";
                            break;
                        case 13:
                            str = "LTE";
                            break;
                        case 14:
                            str = "eHRPD";
                            break;
                        case 15:
                            str = "HSPA+";
                            break;
                        default:
                            str = "MOBILE(" + networkType + ")";
                            break;
                    }
                } else {
                    return EnvironmentCompat.MEDIA_UNKNOWN;
                }
            } else {
                str = "WIFI";
            }
            return str;
        } catch (Exception e2) {
            if (an.a(e2)) {
                return EnvironmentCompat.MEDIA_UNKNOWN;
            }
            e2.printStackTrace();
            return EnvironmentCompat.MEDIA_UNKNOWN;
        }
    }

    public static String g(Context context) {
        String b2 = ap.b(context, "ro.miui.ui.version.name");
        if (!ap.a(b2) && !b2.equals(CommonNetImpl.FAIL)) {
            return "XiaoMi/MIUI/" + b2;
        }
        String b3 = ap.b(context, "ro.build.version.emui");
        if (!ap.a(b3) && !b3.equals(CommonNetImpl.FAIL)) {
            return "HuaWei/EMOTION/" + b3;
        }
        String b4 = ap.b(context, "ro.lenovo.series");
        if (!ap.a(b4) && !b4.equals(CommonNetImpl.FAIL)) {
            return "Lenovo/VIBE/" + ap.b(context, "ro.build.version.incremental");
        }
        String b5 = ap.b(context, "ro.build.nubia.rom.name");
        if (!ap.a(b5) && !b5.equals(CommonNetImpl.FAIL)) {
            return "Zte/NUBIA/" + b5 + "_" + ap.b(context, "ro.build.nubia.rom.code");
        }
        String b6 = ap.b(context, "ro.meizu.product.model");
        if (!ap.a(b6) && !b6.equals(CommonNetImpl.FAIL)) {
            return "Meizu/FLYME/" + ap.b(context, "ro.build.display.id");
        }
        String b7 = ap.b(context, "ro.build.version.opporom");
        if (!ap.a(b7) && !b7.equals(CommonNetImpl.FAIL)) {
            return "Oppo/COLOROS/" + b7;
        }
        String b8 = ap.b(context, "ro.vivo.os.build.display.id");
        if (!ap.a(b8) && !b8.equals(CommonNetImpl.FAIL)) {
            return "vivo/FUNTOUCH/" + b8;
        }
        String b9 = ap.b(context, "ro.aa.romver");
        if (!ap.a(b9) && !b9.equals(CommonNetImpl.FAIL)) {
            return "htc/" + b9 + atp.bKk + ap.b(context, "ro.build.description");
        }
        String b10 = ap.b(context, "ro.lewa.version");
        if (!ap.a(b10) && !b10.equals(CommonNetImpl.FAIL)) {
            return "tcl/" + b10 + atp.bKk + ap.b(context, "ro.build.display.id");
        }
        String b11 = ap.b(context, "ro.gn.gnromvernumber");
        if (!ap.a(b11) && !b11.equals(CommonNetImpl.FAIL)) {
            return "amigo/" + b11 + atp.bKk + ap.b(context, "ro.build.display.id");
        }
        String b12 = ap.b(context, "ro.build.tyd.kbstyle_version");
        if (!ap.a(b12) && !b12.equals(CommonNetImpl.FAIL)) {
            return "dido/" + b12;
        }
        return ap.b(context, "ro.build.fingerprint") + atp.bKk + ap.b(context, "ro.build.rom.id");
    }

    public static String h(Context context) {
        return ap.b(context, "ro.board.platform");
    }

    public static boolean n() {
        boolean z;
        String[] strArr = a;
        int length = strArr.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                z = false;
                break;
            }
            if (new File(strArr[i]).exists()) {
                z = true;
                break;
            }
            i++;
        }
        return (Build.TAGS != null && Build.TAGS.contains("test-keys")) || z;
    }

    /* JADX WARN: Removed duplicated region for block: B:24:0x00aa A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:33:0x009e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String o() {
        BufferedReader bufferedReader;
        Throwable th;
        BufferedReader bufferedReader2;
        try {
            StringBuilder sb = new StringBuilder();
            if (new File("/sys/block/mmcblk0/device/type").exists()) {
                bufferedReader = new BufferedReader(new FileReader("/sys/block/mmcblk0/device/type"));
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine != null) {
                        sb.append(readLine);
                    }
                    bufferedReader.close();
                } catch (Throwable unused) {
                    if (bufferedReader != null) {
                    }
                    return null;
                }
            } else {
                bufferedReader = null;
            }
            sb.append(",");
            if (new File("/sys/block/mmcblk0/device/name").exists()) {
                bufferedReader2 = new BufferedReader(new FileReader("/sys/block/mmcblk0/device/name"));
                try {
                    String readLine2 = bufferedReader2.readLine();
                    if (readLine2 != null) {
                        sb.append(readLine2);
                    }
                    bufferedReader2.close();
                    bufferedReader = bufferedReader2;
                } catch (Throwable th2) {
                    th = th2;
                    bufferedReader = bufferedReader2;
                    if (bufferedReader != null) {
                        try {
                            bufferedReader.close();
                        } catch (IOException e2) {
                            an.a(e2);
                        }
                    }
                    throw th;
                }
            }
            sb.append(",");
            if (new File("/sys/block/mmcblk0/device/cid").exists()) {
                bufferedReader2 = new BufferedReader(new FileReader("/sys/block/mmcblk0/device/cid"));
                String readLine3 = bufferedReader2.readLine();
                if (readLine3 != null) {
                    sb.append(readLine3);
                }
                bufferedReader = bufferedReader2;
            }
            String sb2 = sb.toString();
            if (bufferedReader != null) {
                try {
                    bufferedReader.close();
                } catch (IOException e3) {
                    an.a(e3);
                }
            }
            return sb2;
        } catch (Throwable unused2) {
            bufferedReader = null;
        }
    }

    public static String i(Context context) {
        StringBuilder sb = new StringBuilder();
        String b2 = ap.b(context, "ro.genymotion.version");
        if (b2 != null) {
            sb.append("ro.genymotion.version");
            sb.append("|");
            sb.append(b2);
            sb.append("\n");
        }
        String b3 = ap.b(context, "androVM.vbox_dpi");
        if (b3 != null) {
            sb.append("androVM.vbox_dpi");
            sb.append("|");
            sb.append(b3);
            sb.append("\n");
        }
        String b4 = ap.b(context, "qemu.sf.fake_camera");
        if (b4 != null) {
            sb.append("qemu.sf.fake_camera");
            sb.append("|");
            sb.append(b4);
        }
        return sb.toString();
    }

    /* JADX WARN: Removed duplicated region for block: B:49:0x00b1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String j(Context context) {
        BufferedReader bufferedReader;
        Throwable th;
        Throwable th2;
        String readLine;
        StringBuilder sb = new StringBuilder();
        if (d == null) {
            d = ap.b(context, "ro.secure");
        }
        if (d != null) {
            sb.append("ro.secure");
            sb.append("|");
            sb.append(d);
            sb.append("\n");
        }
        if (e == null) {
            e = ap.b(context, "ro.debuggable");
        }
        if (e != null) {
            sb.append("ro.debuggable");
            sb.append("|");
            sb.append(e);
            sb.append("\n");
        }
        try {
            bufferedReader = new BufferedReader(new FileReader("/proc/self/status"));
            do {
                try {
                    try {
                        readLine = bufferedReader.readLine();
                        if (readLine == null) {
                            break;
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        an.a(th);
                        if (bufferedReader != null) {
                            try {
                                bufferedReader.close();
                            } catch (IOException e2) {
                                an.a(e2);
                            }
                        }
                        return sb.toString();
                    }
                } catch (Throwable th4) {
                    th2 = th4;
                    if (bufferedReader != null) {
                        try {
                            bufferedReader.close();
                        } catch (IOException e3) {
                            an.a(e3);
                        }
                    }
                    throw th2;
                }
            } while (!readLine.startsWith("TracerPid:"));
            if (readLine != null) {
                String trim = readLine.substring("TracerPid:".length()).trim();
                sb.append("tracer_pid");
                sb.append("|");
                sb.append(trim);
            }
            String sb2 = sb.toString();
            try {
                bufferedReader.close();
            } catch (IOException e4) {
                an.a(e4);
            }
            return sb2;
        } catch (Throwable th5) {
            bufferedReader = null;
            th = th5;
        }
    }

    public static String k(Context context) {
        BufferedReader bufferedReader;
        StringBuilder sb = new StringBuilder();
        BufferedReader bufferedReader2 = null;
        try {
            try {
                if (new File("/sys/class/power_supply/ac/online").exists()) {
                    bufferedReader = new BufferedReader(new FileReader("/sys/class/power_supply/ac/online"));
                    try {
                        String readLine = bufferedReader.readLine();
                        if (readLine != null) {
                            sb.append("ac_online");
                            sb.append("|");
                            sb.append(readLine);
                        }
                        bufferedReader.close();
                        bufferedReader2 = bufferedReader;
                    } catch (Throwable th) {
                        th = th;
                        bufferedReader2 = bufferedReader;
                        if (bufferedReader2 != null) {
                            try {
                                bufferedReader2.close();
                            } catch (IOException e2) {
                                an.a(e2);
                            }
                        }
                        throw th;
                    }
                }
                sb.append("\n");
                if (new File("/sys/class/power_supply/usb/online").exists()) {
                    BufferedReader bufferedReader3 = new BufferedReader(new FileReader("/sys/class/power_supply/usb/online"));
                    String readLine2 = bufferedReader3.readLine();
                    if (readLine2 != null) {
                        sb.append("usb_online");
                        sb.append("|");
                        sb.append(readLine2);
                    }
                    bufferedReader3.close();
                    bufferedReader2 = bufferedReader3;
                }
                sb.append("\n");
                if (new File("/sys/class/power_supply/battery/capacity").exists()) {
                    bufferedReader = new BufferedReader(new FileReader("/sys/class/power_supply/battery/capacity"));
                    String readLine3 = bufferedReader.readLine();
                    if (readLine3 != null) {
                        sb.append("battery_capacity");
                        sb.append("|");
                        sb.append(readLine3);
                    }
                    bufferedReader.close();
                    bufferedReader2 = bufferedReader;
                }
            } catch (IOException e3) {
                an.a(e3);
            }
        } catch (Throwable th2) {
            th = th2;
        }
        if (bufferedReader2 != null) {
            bufferedReader2.close();
        }
        return sb.toString();
    }

    public static String l(Context context) {
        StringBuilder sb = new StringBuilder();
        String b2 = ap.b(context, "gsm.sim.state");
        if (b2 != null) {
            sb.append("gsm.sim.state");
            sb.append("|");
            sb.append(b2);
        }
        sb.append("\n");
        String b3 = ap.b(context, "gsm.sim.state2");
        if (b3 != null) {
            sb.append("gsm.sim.state2");
            sb.append("|");
            sb.append(b3);
        }
        return sb.toString();
    }

    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:35:0x0030 -> B:13:0x0047). Please report as a decompilation issue!!! */
    public static long m(Context context) {
        BufferedReader bufferedReader;
        float f = 0.0f;
        BufferedReader bufferedReader2 = null;
        try {
            try {
                try {
                    bufferedReader = new BufferedReader(new FileReader("/proc/uptime"));
                } catch (Throwable unused) {
                }
            } catch (Throwable th) {
                th = th;
            }
        } catch (IOException e2) {
            an.a(e2);
        }
        try {
            String readLine = bufferedReader.readLine();
            if (readLine != null) {
                f = (System.currentTimeMillis() / 1000) - Float.parseFloat(readLine.split(" ")[0]);
            }
            bufferedReader.close();
        } catch (Throwable unused2) {
            bufferedReader2 = bufferedReader;
            an.a("Failed to get boot time of device.", new Object[0]);
            if (bufferedReader2 != null) {
                bufferedReader2.close();
            }
            return (long) f;
        }
        return (long) f;
    }

    public static boolean n(Context context) {
        return (o(context) == null && p() == null) ? false : true;
    }

    public static String o(Context context) {
        PackageManager packageManager = context.getPackageManager();
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < b.length; i++) {
            try {
                packageManager.getPackageInfo(b[i], 1);
                arrayList.add(Integer.valueOf(i));
            } catch (PackageManager.NameNotFoundException unused) {
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        return arrayList.toString();
    }

    public static String p() {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < c.length; i++) {
            if (i == 0) {
                if (!new File(c[i]).exists()) {
                    arrayList.add(Integer.valueOf(i));
                }
            } else if (new File(c[i]).exists()) {
                arrayList.add(Integer.valueOf(i));
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        return arrayList.toString();
    }

    public static boolean p(Context context) {
        return (((q(context) | r()) | s()) | q()) > 0;
    }

    public static int q() {
        try {
            Method method = Class.forName("android.app.ActivityManagerNative").getMethod("getDefault", new Class[0]);
            method.setAccessible(true);
            return method.invoke(null, new Object[0]).getClass().getName().startsWith("$Proxy") ? 256 : 0;
        } catch (Exception unused) {
            return 256;
        }
    }

    public static int q(Context context) {
        int i;
        PackageManager packageManager = context.getPackageManager();
        try {
            packageManager.getInstallerPackageName("de.robv.android.xposed.installer");
            i = 1;
        } catch (Exception unused) {
            i = 0;
        }
        try {
            packageManager.getInstallerPackageName("com.saurik.substrate");
            return i | 2;
        } catch (Exception unused2) {
            return i;
        }
    }

    public static int r() {
        try {
            throw new Exception("detect hook");
        } catch (Exception e2) {
            int i = 0;
            int i2 = 0;
            for (StackTraceElement stackTraceElement : e2.getStackTrace()) {
                if (stackTraceElement.getClassName().equals("de.robv.android.xposed.XposedBridge") && stackTraceElement.getMethodName().equals("main")) {
                    i |= 4;
                }
                if (stackTraceElement.getClassName().equals("de.robv.android.xposed.XposedBridge") && stackTraceElement.getMethodName().equals("handleHookedMethod")) {
                    i |= 8;
                }
                if (stackTraceElement.getClassName().equals("com.saurik.substrate.MS$2") && stackTraceElement.getMethodName().equals("invoked")) {
                    i |= 16;
                }
                if (stackTraceElement.getClassName().equals("com.android.internal.os.ZygoteInit") && (i2 = i2 + 1) == 2) {
                    i |= 32;
                }
            }
            return i;
        }
    }

    public static int s() {
        BufferedReader bufferedReader;
        IOException e2;
        UnsupportedEncodingException e3;
        FileNotFoundException e4;
        int i = 0;
        BufferedReader bufferedReader2 = null;
        try {
        } catch (Throwable th) {
            th = th;
        }
        try {
            try {
                HashSet hashSet = new HashSet();
                bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream("/proc/" + Process.myPid() + "/maps"), "utf-8"));
                while (true) {
                    try {
                        String readLine = bufferedReader.readLine();
                        if (readLine == null) {
                            break;
                        }
                        if (readLine.endsWith(".so") || readLine.endsWith(".jar")) {
                            hashSet.add(readLine.substring(readLine.lastIndexOf(" ") + 1));
                        }
                    } catch (FileNotFoundException e5) {
                        e4 = e5;
                        e4.printStackTrace();
                        if (bufferedReader != null) {
                            bufferedReader.close();
                        }
                        return i;
                    } catch (UnsupportedEncodingException e6) {
                        e3 = e6;
                        e3.printStackTrace();
                        if (bufferedReader != null) {
                            bufferedReader.close();
                        }
                        return i;
                    } catch (IOException e7) {
                        e2 = e7;
                        e2.printStackTrace();
                        if (bufferedReader != null) {
                            bufferedReader.close();
                        }
                        return i;
                    }
                }
                Iterator it = hashSet.iterator();
                while (it.hasNext()) {
                    Object next = it.next();
                    if (((String) next).toLowerCase().contains("xposed")) {
                        i |= 64;
                    }
                    if (((String) next).contains("com.saurik.substrate")) {
                        i |= 128;
                    }
                }
                bufferedReader.close();
            } catch (IOException e8) {
                e8.printStackTrace();
            }
        } catch (FileNotFoundException e9) {
            bufferedReader = null;
            e4 = e9;
        } catch (UnsupportedEncodingException e10) {
            bufferedReader = null;
            e3 = e10;
        } catch (IOException e11) {
            bufferedReader = null;
            e2 = e11;
        } catch (Throwable th2) {
            th = th2;
            if (0 != 0) {
                try {
                    bufferedReader2.close();
                } catch (IOException e12) {
                    e12.printStackTrace();
                }
            }
            throw th;
        }
        return i;
    }
}
