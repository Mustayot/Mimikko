/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.arc
 * 原始类名 : APS
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/arc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiConfiguration;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.SystemClock;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import com.autonavi.aps.amapapi.model.AMapLocationServer;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.UserCardPresenter;
import com.mimikko.servant.service.ServantControllerService;
import com.mimikko.servant.utils.ResumeUtils;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import com.umeng.socialize.sina.params.ShareRequestParam;
import def.ConnectionServiceManager;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Timer;
import java.util.TimerTask;
import java.util.TreeMap;
import org.json.JSONObject;

/* compiled from: APS.java */
@SuppressLint({"NewApi"})
/* loaded from: classes3.dex */
public final class APS {
    private static boolean bEg = false;
    private static int bEi = -1;
    private static long bEj = 0;
    private static long bEk = 0;
    private static int bEl = -1;
    private static long w;
    private static volatile long x;
    private ard bDQ;
    private volatile Context e = null;
    private ConnectivityManager bDu = null;
    private volatile arm bDv = null;
    private volatile arl bDw = null;
    private ArrayList<ScanResult> i = new ArrayList<>();
    private volatile ArrayList<ScanResult> bCd = new ArrayList<>();
    private HashMap<String, ArrayList<ScanResult>> bDx = new HashMap<>();
    private ArrayList<a> l = new ArrayList<>();
    private ArrayList<a> bDy = new ArrayList<>();
    Object a = new Object();
    private c bDz = null;
    private volatile WifiInfo bDA = null;
    private JSONObject bDB = null;
    private volatile AMapLocationServer bDC = null;
    private volatile long r = 0;
    private long s = 0;
    private long t = 0;
    private volatile boolean u = false;
    private boolean v = false;
    private int y = 0;
    private volatile String z = "00:00:00:00:00:00";
    private ary bDD = null;
    private volatile Timer bDE = null;
    private volatile TimerTask bDF = null;
    private int bDG = 0;
    private Object bDH = null;
    private volatile Object bDI = null;
    private boolean bDJ = false;
    private boolean bDK = false;
    private String I = null;
    private String J = null;
    private long bDL = 0;
    private volatile long bDM = 0;
    private volatile String M = null;
    private ark bDN = null;
    private arv bDO = null;
    private StringBuilder bDP = new StringBuilder();
    volatile int b = -1;
    private boolean R = false;
    private boolean S = true;
    private boolean T = true;
    private volatile boolean U = true;
    private boolean V = false;
    private boolean bDR = false;
    Object c = new Object();
    private String X = "com.data.carrier_v4.CollectorManager";
    private String Y = "com.autonavi.aps.amapapi.offline.Off";
    private BluetoothAdapter bDS = null;
    private boolean bDT = false;
    private b bDU = null;
    private boolean ac = false;
    private boolean ad = false;
    private boolean bDV = false;
    private volatile boolean bDW = false;
    private boolean bDX = false;
    private int bDY = 12;
    private boolean bDZ = false;
    private StringBuilder bEa = null;
    private StringBuilder bEb = null;
    private String al = null;
    private TreeMap<Integer, ScanResult> bEc = null;
    private boolean bEd = true;
    boolean d = true;
    private boolean bEe = false;
    private boolean bEf = true;
    private ard.a bEh = new ConnectionServiceManager.a(this);
    private String aw = null;
    private String ax = null;
    private StringBuilder bEm = null;
    private boolean bEn = false;
    private Map<String, String> bEo = new HashMap();

    /* compiled from: APS.java */
    public static class R implements Comparable<a> {
        public String a;
        public byte[] b;
        public String c;
        public String d;
        public int e;
        public int f;
        public String g;
        public long h;
        public int i = 0;
        private String j;

        public a(String str, String str2, byte[] bArr, String str3, int i, int i2, int i3, int i4, long j) {
            this.a = null;
            this.j = null;
            this.b = null;
            this.c = null;
            this.d = null;
            this.e = 0;
            this.f = 0;
            this.g = null;
            this.h = 0L;
            this.a = str;
            this.j = str2;
            this.b = bArr;
            this.c = Integer.toHexString(i).trim().toUpperCase(Locale.CHINA);
            if (this.c.length() < 4) {
                this.c += "00000";
                this.c = this.c.substring(0, 4);
            }
            this.d = Integer.toHexString(i2).trim().toUpperCase(Locale.CHINA);
            if (this.d.length() < 4) {
                this.d += "00000";
                this.d = this.d.substring(0, 4);
            }
            this.e = i3;
            this.f = i4;
            this.h = j;
            this.g = str3;
        }

        @Override // java.lang.Comparable
        public final /* bridge */ /* synthetic */ int compareTo(a aVar) {
            a aVar2 = aVar;
            if (this.f < aVar2.f) {
                return 1;
            }
            return (this.f == aVar2.f || this.f <= aVar2.f) ? 0 : -1;
        }

        public final String toString() {
            return "name = " + this.j + ",uuid = " + this.a + ",major = " + this.c + ",minor = " + this.d + ",TxPower = " + this.e + ",rssi = " + this.f + ",time = " + this.h;
        }
    }

    /* compiled from: APS.java */
    @SuppressLint({"NewApi"})
    class ArchTaskExecutor implements BluetoothAdapter.LeScanCallback {
        b() {
        }

        @Override // android.bluetooth.BluetoothAdapter.LeScanCallback
        public final void onLeScan(BluetoothDevice bluetoothDevice, int i, byte[] bArr) {
            try {
                a a = arc.this.a(bluetoothDevice, i, bArr);
                synchronized (arc.this.a) {
                    int i2 = 0;
                    while (i2 < arc.this.l.size()) {
                        a aVar = (a) arc.this.l.get(i2);
                        if (aVar.g.equals(a.g)) {
                            arc.this.l.remove(aVar);
                            arc.this.l.add(a);
                            return;
                        } else {
                            if (asf.b() - aVar.h > 3000) {
                                arc.this.l.remove(aVar);
                                i2--;
                            }
                            i2++;
                        }
                    }
                    arc.this.l.add(a);
                }
            } catch (Throwable th) {
                asj.b(th, "APS", "onLeScan");
            }
        }
    }

    /* compiled from: APS.java */
    class DefaultTaskExecutor extends BroadcastReceiver {
        private c() {
        }

        /* synthetic */ c(arc arcVar, byte b) {
            this();
        }

        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            String action;
            int i;
            arc arcVar;
            if (context == null || intent == null) {
                return;
            }
            try {
                action = intent.getAction();
            } catch (Throwable th) {
                asj.b(th, "APS", "onReceive");
            }
            if (TextUtils.isEmpty(action)) {
                return;
            }
            arm armVar = arc.this.bDv;
            if (action.equals("android.net.wifi.SCAN_RESULTS")) {
                if (armVar != null && asf.b() - arc.x > UserCardPresenter.cxy) {
                    List<ScanResult> list = null;
                    try {
                        list = armVar.a();
                    } catch (Throwable th2) {
                        asj.b(th2, "APS", "onReceive part1");
                    }
                    if (list == null) {
                        synchronized (arc.this.c) {
                            arc.this.bCd.clear();
                        }
                        return;
                    } else {
                        synchronized (arc.this.c) {
                            arc.this.bCd.clear();
                            arc.this.bCd.addAll(list);
                            long unused = arc.x = asf.b();
                        }
                        return;
                    }
                }
                return;
            }
            if (!action.equals("android.net.wifi.WIFI_STATE_CHANGED")) {
                if (action.equals("android.intent.action.SCREEN_ON")) {
                    arc.this.d = true;
                    return;
                }
                if (action.equals("android.intent.action.SCREEN_OFF")) {
                    arc.this.d = false;
                    if (arc.this.bDH != null) {
                        arc.this.v();
                        return;
                    }
                    return;
                }
                if (!action.equals("android.intent.action.AIRPLANE_MODE") && action.equals("android.net.conn.CONNECTIVITY_CHANGE") && arc.this.Wb()) {
                    arc.a(arc.this, true, 2);
                    return;
                }
                return;
            }
            if (arc.this.bDv == null) {
                return;
            }
            try {
                i = armVar.c();
            } catch (Throwable th3) {
                asj.b(th3, "APS", "onReceive part");
                i = 4;
            }
            if (arc.this.bCd == null) {
                arc.this.bCd = new ArrayList();
            }
            if (i == 4) {
                arc.this.p();
                return;
            }
            switch (i) {
                case 0:
                    arcVar = arc.this;
                    break;
                case 1:
                    arcVar = arc.this;
                    break;
                default:
                    return;
            }
            arcVar.p();
            return;
            asj.b(th, "APS", "onReceive");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean VY() {
        return this.bDH != null;
    }

    private void VZ() {
        if (VY() && VY() && w() > 0) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void Wa() {
        if (this.bDF != null) {
            this.bDF.cancel();
            this.bDF = null;
        }
        if (this.bDE != null) {
            this.bDE.cancel();
            this.bDE.purge();
            this.bDE = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean Wb() {
        if (this.bDv == null || this.bDu == null) {
            return false;
        }
        return this.bDv.b(this.bDu);
    }

    private void Wd() {
        try {
            this.M = null;
            this.bDC = null;
            b((JSONObject) null);
            this.bDM = 0L;
            this.r = 0L;
            arf.Wg().b();
        } catch (Throwable th) {
            asj.b(th, "APS", "cleanCache");
        }
    }

    private boolean We() {
        return arz.f() && this.bDI != null && arz.Wz();
    }

    private AMapLocationServer a(String str, String str2, JSONObject jSONObject, Context context, String str3) {
        Object obj;
        try {
            if (We()) {
                int i = 0;
                try {
                    obj = aqh.f(this.bDI, "getPureOfflineLocation", str, str2, jSONObject, str3);
                    i = 1;
                } catch (Throwable unused) {
                    obj = null;
                }
                if (!this.bDX) {
                    this.bDX = true;
                    asc.c(context, "OffLocation", i);
                }
                AMapLocationServer aMapLocationServer = new AMapLocationServer("");
                aMapLocationServer.b(new JSONObject((String) obj));
                return aMapLocationServer;
            }
        } catch (Throwable unused2) {
        }
        return null;
    }

    private String a(byte[] bArr) {
        if (bArr == null || bArr.length <= 24) {
            return "";
        }
        if (bArr[0] != 2 || bArr[1] != 1 || ((bArr[2] != 5 && bArr[2] != 6) || bArr[3] != 23)) {
            if (bArr[0] != 2 || bArr[1] != 1 || bArr[2] != 6 || bArr[3] != 22 || bArr[5] != -88 || bArr[6] != 1 || bArr[7] != 32) {
                return "";
            }
            try {
                byte[] b2 = arn.b(asf.h(bArr, 10, 26), new byte[]{-1, -15, 55, 33, 4, 21, com.umeng.commonsdk.proguard.ar.n, 20, -85, 9, 0, 2, -91, -43, -59, -75});
                if (b2 == null) {
                    return "";
                }
                StringBuffer stringBuffer = new StringBuffer();
                for (int i = 0; i < 8; i++) {
                    stringBuffer.append(String.format("%02X", Byte.valueOf(b2[i])));
                }
                return stringBuffer.toString();
            } catch (Throwable unused) {
                return "";
            }
        }
        byte[] bArr2 = new byte[16];
        System.arraycopy(bArr, 9, bArr2, 0, 16);
        StringBuffer stringBuffer2 = new StringBuffer();
        for (byte b3 : bArr2) {
            stringBuffer2.append(String.format("%02X", Byte.valueOf(b3)));
        }
        String stringBuffer3 = stringBuffer2.toString();
        String str = this.bEo.get(stringBuffer3);
        if (str != null) {
            return str;
        }
        byte[] a2 = arn.a(asf.R(bArr2), new BigInteger("8021267762677846189778330391499"), new BigInteger("49549924105414102803086139689747"));
        if (a2 == null || a2.length < 8) {
            return "";
        }
        StringBuffer stringBuffer4 = new StringBuffer();
        for (int i2 = 6; i2 > 0; i2--) {
            stringBuffer4.append(String.format("%02X", Byte.valueOf(a2[i2])));
        }
        String stringBuffer5 = stringBuffer4.toString();
        this.bEo.put(stringBuffer3, stringBuffer5);
        return stringBuffer5;
    }

    /* JADX WARN: Removed duplicated region for block: B:83:0x0187 A[Catch: all -> 0x018c, TRY_LEAVE, TryCatch #3 {, blocks: (B:3:0x0001, B:5:0x0007, B:8:0x000d, B:9:0x001c, B:13:0x0064, B:15:0x0076, B:17:0x007a, B:19:0x0086, B:21:0x008e, B:24:0x0097, B:26:0x00ad, B:28:0x00b3, B:31:0x00a6, B:32:0x00c0, B:34:0x00c8, B:35:0x00cc, B:37:0x00d8, B:38:0x00de, B:40:0x00eb, B:42:0x00f9, B:45:0x010c, B:49:0x0117, B:52:0x012c, B:56:0x0135, B:59:0x013b, B:63:0x0145, B:65:0x014b, B:72:0x0162, B:76:0x016a, B:78:0x016e, B:80:0x0174, B:81:0x0181, B:83:0x0187, B:94:0x006c, B:97:0x0029, B:99:0x002f, B:101:0x0015), top: B:2:0x0001, inners: #2 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private synchronized StringBuilder a(StringBuilder sb, boolean z) {
        boolean z2;
        arl arlVar = this.bDw;
        if (this.u) {
            arlVar.h();
        }
        if (sb == null) {
            sb = new StringBuilder(700);
        } else {
            sb.delete(0, sb.length());
        }
        int e = arlVar.e();
        ArrayList<ark> b2 = arlVar.b();
        if (e == 1) {
            for (int i = 1; i < b2.size(); i++) {
                sb.append(bkm.dbu);
                sb.append(b2.get(i).b);
                sb.append("|");
                sb.append(b2.get(i).c);
                sb.append("|");
                sb.append(b2.get(i).d);
            }
        }
        if (((!z && TextUtils.isEmpty(this.z)) || this.z.equals("00:00:00:00:00:00")) && this.bDA != null) {
            this.z = this.bDA.getMacAddress();
            if (this.e != null && !TextUtils.isEmpty(this.z)) {
                SharedPreferences sharedPreferences = this.e.getSharedPreferences("pref", 0);
                String str = null;
                try {
                    str = asw.a(this.z.getBytes("UTF-8"));
                } catch (Throwable th) {
                    asj.b(th, "APS", "setSmac");
                }
                if (!TextUtils.isEmpty(str)) {
                    sharedPreferences.edit().putString("smac", str).commit();
                }
            }
            if (TextUtils.isEmpty(this.z)) {
                this.z = "00:00:00:00:00:00";
            }
        }
        arm armVar = this.bDv;
        String bssid = arm.a(this.bDA) ? this.bDA.getBSSID() : "";
        this.bDZ = false;
        int size = this.i.size();
        boolean z3 = false;
        boolean z4 = false;
        for (int i2 = 0; i2 < size; i2++) {
            String str2 = this.i.get(i2).BSSID;
            if (!this.ac && !"<unknown ssid>".equals(this.i.get(i2).SSID)) {
                z3 = true;
            }
            String str3 = "nb";
            if (bssid.equals(str2)) {
                str3 = com.umeng.commonsdk.proguard.g.P;
                z4 = true;
            }
            sb.append(String.format(Locale.US, "#%s,%s", str2, str3));
        }
        if (this.i.size() == 0) {
            z3 = true;
        }
        if (!this.ac && !z3) {
            List<WifiConfiguration> h = this.bDv.h();
            int i3 = 0;
            z2 = false;
            while (h != null) {
                try {
                    if (i3 >= h.size()) {
                        break;
                    }
                    if (sb.toString().contains(h.get(i3).BSSID)) {
                        z2 = true;
                    }
                    i3++;
                } catch (Throwable unused) {
                }
            }
            if (!this.ac && !z3 && !z2) {
                this.bDZ = true;
            }
            if (!z4 && !TextUtils.isEmpty(bssid)) {
                sb.append(bkm.dbu);
                sb.append(bssid);
                sb.append(",access");
            }
            if (sb.length() > 0) {
                sb.deleteCharAt(0);
            }
        }
        z2 = false;
        if (!this.ac) {
            this.bDZ = true;
        }
        if (!z4) {
            sb.append(bkm.dbu);
            sb.append(bssid);
            sb.append(",access");
        }
        if (sb.length() > 0) {
        }
        return sb;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0062 A[Catch: Throwable -> 0x0026, TRY_ENTER, TRY_LEAVE, TryCatch #3 {Throwable -> 0x0026, blocks: (B:42:0x001b, B:16:0x0062, B:21:0x0090, B:22:0x0092, B:24:0x009b, B:26:0x00a1, B:29:0x00a5, B:31:0x00a9, B:37:0x0050, B:10:0x002b, B:19:0x0074), top: B:41:0x001b, inners: #0, #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x009b A[Catch: Throwable -> 0x0026, TryCatch #3 {Throwable -> 0x0026, blocks: (B:42:0x001b, B:16:0x0062, B:21:0x0090, B:22:0x0092, B:24:0x009b, B:26:0x00a1, B:29:0x00a5, B:31:0x00a9, B:37:0x0050, B:10:0x002b, B:19:0x0074), top: B:41:0x001b, inners: #0, #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:31:0x00a9 A[Catch: Throwable -> 0x0026, TRY_LEAVE, TryCatch #3 {Throwable -> 0x0026, blocks: (B:42:0x001b, B:16:0x0062, B:21:0x0090, B:22:0x0092, B:24:0x009b, B:26:0x00a1, B:29:0x00a5, B:31:0x00a9, B:37:0x0050, B:10:0x002b, B:19:0x0074), top: B:41:0x001b, inners: #0, #2 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static /* synthetic */ void a(arc arcVar, int i) {
        Object obj;
        if (arcVar.VY() && arz.t()) {
            int i2 = 674234367;
            switch (i) {
                case 0:
                default:
                    i2 = 70254591;
                    try {
                        Object obj2 = arcVar.bDH;
                        JSONObject jSONObject = new JSONObject();
                        jSONObject.put(atc.a, 1);
                        jSONObject.put(com.umeng.commonsdk.proguard.g.am, i2);
                        jSONObject.put("u", 1);
                        aqh.f(obj2, "callBackWrapData", jSONObject.toString());
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                    try {
                        obj = aqh.f(arcVar.bDH, "getReportDate", new Object[0]);
                    } catch (Throwable unused) {
                        obj = null;
                    }
                    if (obj != null) {
                        String a2 = arcVar.bDO.a((byte[]) obj, arcVar.e, "http://cgicol.amap.com/collection/writedata?ver=v1.0_ali&", false);
                        if (arcVar.VY()) {
                            try {
                                arcVar.bDG = ((Integer) aqh.f(arcVar.bDH, "setUploadResult", a2, Integer.valueOf(i2))).intValue();
                            } catch (Throwable unused2) {
                                arcVar.bDG = 3;
                            }
                        }
                    }
                    arcVar.VZ();
                    if (!arcVar.VY() && arcVar.w() == 0) {
                        arcVar.Wa();
                        break;
                    } else if (arcVar.bDG >= 3) {
                        arcVar.Wa();
                        break;
                    }
                    break;
                case 1:
                    Object obj22 = arcVar.bDH;
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put(atc.a, 1);
                    jSONObject2.put(com.umeng.commonsdk.proguard.g.am, i2);
                    jSONObject2.put("u", 1);
                    aqh.f(obj22, "callBackWrapData", jSONObject2.toString());
                    obj = aqh.f(arcVar.bDH, "getReportDate", new Object[0]);
                    if (obj != null) {
                    }
                    arcVar.VZ();
                    if (!arcVar.VY()) {
                        break;
                    }
                    if (arcVar.bDG >= 3) {
                    }
                    break;
                case 2:
                    try {
                        if (arcVar.Wb()) {
                            i2 = 2083520511;
                        }
                        Object obj222 = arcVar.bDH;
                        JSONObject jSONObject22 = new JSONObject();
                        jSONObject22.put(atc.a, 1);
                        jSONObject22.put(com.umeng.commonsdk.proguard.g.am, i2);
                        jSONObject22.put("u", 1);
                        aqh.f(obj222, "callBackWrapData", jSONObject22.toString());
                        obj = aqh.f(arcVar.bDH, "getReportDate", new Object[0]);
                        if (obj != null) {
                        }
                        arcVar.VZ();
                        if (!arcVar.VY()) {
                        }
                        if (arcVar.bDG >= 3) {
                        }
                    } catch (Throwable th2) {
                        asj.b(th2, "APS", CommonNetImpl.UP);
                        return;
                    }
                    break;
            }
        }
    }

    static /* synthetic */ void a(arc arcVar, boolean z, int i) {
        if (arcVar.VY()) {
            if (!arz.t()) {
                arcVar.Wa();
                return;
            }
            if (arcVar.bDF == null) {
                final int i2 = 2;
                arcVar.bDF = new TimerTask() { // from class: def.arc.1
                    @Override // java.util.TimerTask, java.lang.Runnable
                    public final void run() {
                        try {
                            Thread.currentThread().setPriority(1);
                            long b2 = asf.b() - arc.this.t;
                            if (arc.this.VY() && arc.this.w() == 0) {
                                arc.this.Wa();
                            }
                            if (b2 < ResumeUtils.dka) {
                                return;
                            }
                            if (arc.this.Wb()) {
                                arc.a(arc.this, i2);
                            } else {
                                arc.this.Wa();
                            }
                        } catch (Throwable th) {
                            asj.b(th, "APS", "timerTaskU run");
                        }
                    }
                };
            }
            if (arcVar.bDE == null) {
                arcVar.bDE = new Timer("T-U", false);
                arcVar.bDE.schedule(arcVar.bDF, FloatBallView.cfW, FloatBallView.cfW);
            }
        }
    }

    private void a(String str) {
        try {
            if (We()) {
                try {
                    aqh.f(this.bDI, str, new Object[0]);
                } catch (Throwable unused) {
                }
                if (this.e == null) {
                }
            } else if (this.bDI != null) {
                aqh.f(this.bDI, "stopOff", new Object[0]);
                this.bDW = false;
            }
        } catch (Throwable unused2) {
        }
    }

    private static boolean a(int i) {
        int i2;
        try {
            i2 = WifiManager.calculateSignalLevel(i, 20);
        } catch (ArithmeticException e) {
            asj.b(e, "APS", "wifiSigFine");
            i2 = 20;
        }
        return i2 > 0;
    }

    private void b(JSONObject jSONObject) {
        try {
            if (We()) {
                aqh.f(this.bDI, "setLastLoc", jSONObject);
            }
        } catch (Throwable unused) {
        }
    }

    private void b(boolean z) {
        this.bDO = arv.bT(this.e);
        if (this.bDu == null) {
            this.bDu = (ConnectivityManager) asf.w(this.e, "connectivity");
        }
        this.bDD = new Req();
    }

    private void c(Context context) {
        try {
            if (this.e != null) {
                return;
            }
            this.e = context.getApplicationContext();
            arz.bV(this.e);
            asf.b(this.e);
            if (this.bDv == null) {
                WifiManager wifiManager = (WifiManager) asf.w(this.e, "wifi");
                Context context2 = this.e;
                JSONObject jSONObject = this.bDB;
                this.bDv = new WifiManagerWrapper(context2, wifiManager);
            }
            if (this.bDw == null) {
                Context context3 = this.e;
                JSONObject jSONObject2 = this.bDB;
                this.bDw = new CgiManager(context3);
            }
        } catch (Throwable th) {
            asj.b(th, "APS", "initBase");
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:59:0x0188 A[Catch: all -> 0x021f, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x0005, B:6:0x0010, B:8:0x002a, B:11:0x003f, B:12:0x0042, B:13:0x01b0, B:14:0x01aa, B:15:0x01b5, B:17:0x01bb, B:19:0x01c3, B:20:0x01d1, B:24:0x0048, B:26:0x004e, B:28:0x009b, B:32:0x00ab, B:33:0x00ae, B:35:0x00b4, B:37:0x00ba, B:39:0x00fd, B:43:0x010d, B:45:0x0111, B:47:0x011a, B:51:0x0128, B:53:0x0133, B:55:0x013b, B:56:0x0141, B:57:0x017a, B:59:0x0188, B:60:0x019a, B:62:0x01a2, B:64:0x0146, B:66:0x014e, B:68:0x015a, B:69:0x015f, B:71:0x0175, B:73:0x0030, B:75:0x0034, B:78:0x01e6, B:82:0x01f9, B:84:0x0201, B:87:0x0205, B:90:0x0212, B:93:0x021a, B:97:0x000b), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:60:0x019a A[Catch: all -> 0x021f, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x0005, B:6:0x0010, B:8:0x002a, B:11:0x003f, B:12:0x0042, B:13:0x01b0, B:14:0x01aa, B:15:0x01b5, B:17:0x01bb, B:19:0x01c3, B:20:0x01d1, B:24:0x0048, B:26:0x004e, B:28:0x009b, B:32:0x00ab, B:33:0x00ae, B:35:0x00b4, B:37:0x00ba, B:39:0x00fd, B:43:0x010d, B:45:0x0111, B:47:0x011a, B:51:0x0128, B:53:0x0133, B:55:0x013b, B:56:0x0141, B:57:0x017a, B:59:0x0188, B:60:0x019a, B:62:0x01a2, B:64:0x0146, B:66:0x014e, B:68:0x015a, B:69:0x015f, B:71:0x0175, B:73:0x0030, B:75:0x0034, B:78:0x01e6, B:82:0x01f9, B:84:0x0201, B:87:0x0205, B:90:0x0212, B:93:0x021a, B:97:0x000b), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x014e A[Catch: all -> 0x021f, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x0005, B:6:0x0010, B:8:0x002a, B:11:0x003f, B:12:0x0042, B:13:0x01b0, B:14:0x01aa, B:15:0x01b5, B:17:0x01bb, B:19:0x01c3, B:20:0x01d1, B:24:0x0048, B:26:0x004e, B:28:0x009b, B:32:0x00ab, B:33:0x00ae, B:35:0x00b4, B:37:0x00ba, B:39:0x00fd, B:43:0x010d, B:45:0x0111, B:47:0x011a, B:51:0x0128, B:53:0x0133, B:55:0x013b, B:56:0x0141, B:57:0x017a, B:59:0x0188, B:60:0x019a, B:62:0x01a2, B:64:0x0146, B:66:0x014e, B:68:0x015a, B:69:0x015f, B:71:0x0175, B:73:0x0030, B:75:0x0034, B:78:0x01e6, B:82:0x01f9, B:84:0x0201, B:87:0x0205, B:90:0x0212, B:93:0x021a, B:97:0x000b), top: B:2:0x0001 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private synchronized String cu(boolean z) {
        boolean z2;
        StringBuilder sb;
        String str;
        StringBuilder sb2;
        String str2;
        StringBuilder sb3;
        String str3;
        String str4;
        if (this.u) {
            this.bDw.h();
        } else {
            this.bDw.j();
        }
        String str5 = "";
        this.bDA = this.bDv.Wr();
        int e = this.bDw.e();
        ArrayList<ark> b2 = this.bDw.b();
        if ((b2 != null && !b2.isEmpty()) || (this.i != null && !this.i.isEmpty())) {
            switch (e) {
                case 0:
                    if (this.i.isEmpty()) {
                        arm armVar = this.bDv;
                        if (!arm.a(this.bDA)) {
                            z2 = false;
                            arm armVar2 = this.bDv;
                            if (arm.a(this.bDA) || !this.i.isEmpty()) {
                                if (this.i.size() == 1) {
                                    this.bDY = 2;
                                    arm armVar3 = this.bDv;
                                    if (!arm.a(this.bDA)) {
                                        sb = this.bDP;
                                        str = "⊗ access wifi & around wifi 1";
                                    } else if (this.bDA.getBSSID().equals(this.i.get(0).BSSID)) {
                                        sb = this.bDP;
                                        str = "same access wifi & around wifi 1";
                                    }
                                }
                                String format = String.format(Locale.US, "#%s#", "network");
                                if (!z2) {
                                    if (!"network".equals("network")) {
                                        str5 = format;
                                        break;
                                    } else {
                                        str5 = "";
                                        this.bDY = 2;
                                        sb2 = this.bDP;
                                        str2 = "is network & no wifi";
                                        sb2.append(str2);
                                        break;
                                    }
                                } else {
                                    str5 = format + "wifi";
                                    break;
                                }
                            } else {
                                this.bDY = 2;
                                sb = this.bDP;
                                str = "⊗ around wifi(s) & has access wifi";
                            }
                            sb.append(str);
                            z2 = false;
                            String format2 = String.format(Locale.US, "#%s#", "network");
                            if (!z2) {
                            }
                        }
                    }
                    z2 = true;
                    arm armVar22 = this.bDv;
                    if (arm.a(this.bDA)) {
                    }
                    if (this.i.size() == 1) {
                    }
                    String format22 = String.format(Locale.US, "#%s#", "network");
                    if (!z2) {
                    }
                case 1:
                    if (!b2.isEmpty()) {
                        ark arkVar = b2.get(0);
                        sb3 = new StringBuilder();
                        sb3.append(arkVar.a);
                        sb3.append(bkm.dbu);
                        sb3.append(arkVar.b);
                        sb3.append(bkm.dbu);
                        sb3.append(arkVar.c);
                        sb3.append(bkm.dbu);
                        sb3.append(arkVar.d);
                        sb3.append(bkm.dbu);
                        sb3.append("network");
                        sb3.append(bkm.dbu);
                        if (this.i.isEmpty()) {
                            arm armVar4 = this.bDv;
                            if (!arm.a(this.bDA)) {
                                str3 = "cgi";
                                sb3.append(str3);
                                str5 = sb3.toString();
                                break;
                            }
                        }
                        str3 = "cgiwifi";
                        sb3.append(str3);
                        str5 = sb3.toString();
                    }
                    break;
                case 2:
                    if (!b2.isEmpty()) {
                        ark arkVar2 = b2.get(0);
                        sb3 = new StringBuilder();
                        sb3.append(arkVar2.a);
                        sb3.append(bkm.dbu);
                        sb3.append(arkVar2.b);
                        sb3.append(bkm.dbu);
                        sb3.append(arkVar2.g);
                        sb3.append(bkm.dbu);
                        sb3.append(arkVar2.h);
                        sb3.append(bkm.dbu);
                        sb3.append(arkVar2.i);
                        sb3.append(bkm.dbu);
                        sb3.append("network");
                        sb3.append(bkm.dbu);
                        if (this.i.isEmpty()) {
                            arm armVar5 = this.bDv;
                            if (!arm.a(this.bDA)) {
                                str4 = "cgi";
                                sb3.append(str4);
                                str5 = sb3.toString();
                                break;
                            }
                        }
                        str4 = "cgiwifi";
                        sb3.append(str4);
                        str5 = sb3.toString();
                    }
                    break;
                default:
                    this.bDY = 11;
                    sb2 = this.bDP;
                    str2 = "get cgi failure";
                    sb2.append(str2);
                    break;
            }
            if (!TextUtils.isEmpty(str5)) {
                if (!str5.startsWith(bkm.dbu)) {
                    str5 = bkm.dbu + str5;
                }
                str5 = asf.h() + str5;
            }
            return str5;
        }
        String k = this.bDw.k();
        String g = this.bDv.g();
        if (k == null && g == null) {
            if (!asf.f(this.e)) {
                this.bDY = 12;
                return "";
            }
            this.bDP.append("⊗ lstCgi & ⊗ wifis");
            this.bDY = 13;
            return "";
        }
        this.bDY = 12;
        StringBuilder sb4 = this.bDP;
        if (k == null) {
            k = g;
        }
        sb4.append(k);
        return "";
    }

    private void d(Context context) {
        try {
            if (arz.Wz() && this.bDI == null && !this.bDV) {
                ast P = asj.P("OfflineLocation", com.daasuu.ei.a.VERSION_NAME);
                this.bDV = asc.b(context, P);
                if (!this.bDV) {
                    this.bDV = true;
                    return;
                }
                int i = 0;
                try {
                    this.bDI = aqb.a(context, P, this.Y, null, new Class[]{Context.class}, new Object[]{context});
                } catch (Throwable unused) {
                }
                if (this.bDI != null) {
                    i = 1;
                }
                asc.a(context, "OffLocation", i);
            }
        } catch (Throwable th) {
            asj.b(th, "APS", "initOffLocation");
        }
    }

    private boolean h() {
        try {
            if (this.bDS != null && this.bDS.isEnabled() && arz.WE()) {
                return asf.c() >= 18;
            }
            return false;
        } catch (Throwable unused) {
            return false;
        }
    }

    private void i() {
        try {
            if (asf.c() < 18 || this.bDS == null) {
                return;
            }
            if (this.bDU == null) {
                this.bDU = new ArchTaskExecutor();
            }
            if (this.bDT) {
                this.bDS.stopLeScan(this.bDU);
            }
            this.bDT = false;
            this.bDy.clear();
            this.l.clear();
        } catch (Throwable unused) {
        }
    }

    private void j() {
        try {
            if (We()) {
                aqh.f(this.bDI, "resetPureOfflineCache", new Object[0]);
            }
        } catch (Throwable unused) {
        }
    }

    private void k() {
        try {
            if (this.bDz == null) {
                this.bDz = new DefaultTaskExecutor(this, (byte) 0);
            }
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("android.net.wifi.WIFI_STATE_CHANGED");
            intentFilter.addAction("android.net.wifi.SCAN_RESULTS");
            intentFilter.addAction("android.intent.action.SCREEN_ON");
            intentFilter.addAction("android.intent.action.SCREEN_OFF");
            intentFilter.addAction("android.intent.action.AIRPLANE_MODE");
            intentFilter.addAction("android.net.conn.CONNECTIVITY_CHANGE");
            this.e.registerReceiver(this.bDz, intentFilter);
            q();
        } catch (Throwable th) {
            asj.b(th, "APS", "initBroadcastListener");
        }
    }

    private void l() {
        long b2 = asf.b();
        boolean z = false;
        if (!(this.bDv != null ? this.bDv.f() : false)) {
            this.bEd = false;
        } else if (w == 0 || (asf.b() - w >= UserCardPresenter.cxy && asf.b() - x >= com.mimikko.mimikkoui.servant_board_feature.widgets.b.cLm)) {
            z = true;
        }
        if (z || asf.b() - x > UserCardPresenter.cxy) {
            if (b2 - this.s >= ResumeUtils.dka) {
                synchronized (this.c) {
                    this.bCd.clear();
                }
            }
            q();
            if (b2 - this.s >= ResumeUtils.dka) {
                for (int i = 20; i > 0 && this.bCd.isEmpty(); i--) {
                    try {
                        Thread.sleep(150L);
                    } catch (Throwable unused) {
                    }
                }
            }
            synchronized (this.c) {
            }
        }
        if (!this.bCd.isEmpty() || this.bDv == null) {
            return;
        }
        x = asf.b();
        List<ScanResult> a2 = this.bDv.a();
        if (a2 != null) {
            synchronized (this.c) {
                this.bCd.addAll(a2);
            }
        }
    }

    private synchronized void m() {
        ArrayList<ScanResult> arrayList = this.i;
        ArrayList<ScanResult> arrayList2 = this.bCd;
        arrayList.clear();
        synchronized (this.c) {
            if (arrayList2 != null) {
                try {
                    if (arrayList2.size() > 0) {
                        arrayList.addAll(arrayList2);
                    }
                } finally {
                }
            }
        }
    }

    private synchronized void n() {
        ArrayList<a> arrayList = this.bDy;
        ArrayList<a> arrayList2 = this.l;
        arrayList.clear();
        synchronized (this.a) {
            if (arrayList2 != null) {
                try {
                    if (arrayList2.size() > 0) {
                        if (arrayList2.size() > 20) {
                            Collections.sort(arrayList2);
                        }
                        for (int i = 0; i < arrayList2.size(); i++) {
                            arrayList.add(arrayList2.get(i));
                            if (i >= 30) {
                                break;
                            }
                        }
                    }
                } finally {
                }
            }
        }
    }

    private synchronized void o() {
        String str;
        int i;
        if (this.i != null && !this.i.isEmpty()) {
            if (asf.b() - x > com.mimikko.mimikkoui.analytics.bugly.a.bRh) {
                p();
                this.i.clear();
            }
            boolean f = asf.f();
            if (asf.f(this.bDB, "nbssid")) {
                try {
                    if (this.bDB.getString("nbssid").equals("1")) {
                        f = true;
                    } else if (this.bDB.getString("nbssid").equals("0")) {
                        f = false;
                    }
                } catch (Throwable th) {
                    asj.b(th, "APS", "setWifiOrder part");
                }
            }
            if (this.bEc == null) {
                this.bEc = new TreeMap<>(Collections.reverseOrder());
            }
            this.bEc.clear();
            int size = this.i.size();
            for (int i2 = 0; i2 < size; i2++) {
                ScanResult scanResult = this.i.get(i2);
                if (asf.b(scanResult != null ? scanResult.BSSID : "") && (size <= 20 || a(scanResult.level))) {
                    if (TextUtils.isEmpty(scanResult.SSID)) {
                        str = "unkwn";
                    } else if (f) {
                        scanResult.SSID = scanResult.SSID.replace(ckn.ANY_MARKER, ".");
                        try {
                            i = scanResult.SSID.getBytes("UTF-8").length;
                        } catch (Throwable th2) {
                            asj.b(th2, "APS", "setWifiOrder");
                            i = 32;
                        }
                        if (i >= 32 && !"<unknown ssid>".equals(scanResult.SSID)) {
                            str = String.valueOf(i2);
                        }
                        this.bEc.put(Integer.valueOf((scanResult.level * 30) + i2), scanResult);
                    } else {
                        if (!"<unknown ssid>".equals(scanResult.SSID)) {
                            str = String.valueOf(i2);
                        }
                        this.bEc.put(Integer.valueOf((scanResult.level * 30) + i2), scanResult);
                    }
                    scanResult.SSID = str;
                    this.bEc.put(Integer.valueOf((scanResult.level * 30) + i2), scanResult);
                }
            }
            this.i.clear();
            Iterator<ScanResult> it = this.bEc.values().iterator();
            while (it.hasNext()) {
                this.i.add(it.next());
            }
            this.bEc.clear();
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(10:66|(9:227|(1:229)|69|70|71|72|(1:74)|75|(2:77|372))|68|69|70|71|72|(0)|75|(0)) */
    /* JADX WARN: Code restructure failed: missing block: B:226:0x0359, code lost:
    
        r13 = 32;
     */
    /* JADX WARN: Removed duplicated region for block: B:101:0x04d6 A[Catch: Throwable -> 0x0115, TryCatch #11 {Throwable -> 0x0115, blocks: (B:34:0x00e5, B:36:0x00ed, B:37:0x00f1, B:39:0x0108, B:41:0x0110, B:44:0x012c, B:46:0x0133, B:48:0x013b, B:52:0x0153, B:54:0x0159, B:55:0x015e, B:57:0x02d5, B:58:0x02da, B:59:0x02ed, B:61:0x02f2, B:63:0x02f8, B:64:0x030e, B:66:0x0318, B:69:0x0339, B:72:0x034b, B:75:0x035f, B:77:0x0370, B:78:0x0372, B:86:0x038c, B:87:0x038d, B:88:0x039e, B:92:0x03bc, B:93:0x03bf, B:94:0x03c6, B:96:0x03f2, B:98:0x03f8, B:99:0x0408, B:101:0x04d6, B:102:0x04de, B:211:0x03fc, B:218:0x03eb, B:219:0x03c2, B:224:0x03b2, B:230:0x038e, B:232:0x0397, B:233:0x0307, B:234:0x016b, B:236:0x01bb, B:238:0x01bf, B:240:0x01c5, B:241:0x01ec, B:242:0x0214, B:245:0x020b, B:246:0x022b, B:247:0x0294, B:249:0x029a, B:251:0x02c9, B:253:0x02d0, B:258:0x014c, B:261:0x0124, B:266:0x0101, B:273:0x00dd, B:263:0x00f9, B:43:0x011c, B:80:0x0373, B:82:0x0379, B:83:0x0389, B:213:0x03d0, B:215:0x03e0, B:221:0x03a8, B:268:0x00cf), top: B:29:0x00c5, inners: #0, #2, #3, #7, #9, #12 }] */
    /* JADX WARN: Removed duplicated region for block: B:109:0x0520 A[Catch: Throwable -> 0x076a, TRY_LEAVE, TryCatch #6 {Throwable -> 0x076a, blocks: (B:107:0x0508, B:109:0x0520), top: B:106:0x0508 }] */
    /* JADX WARN: Removed duplicated region for block: B:114:0x052f  */
    /* JADX WARN: Removed duplicated region for block: B:197:0x0766  */
    /* JADX WARN: Removed duplicated region for block: B:204:0x0525  */
    /* JADX WARN: Removed duplicated region for block: B:211:0x03fc A[Catch: Throwable -> 0x0115, TryCatch #11 {Throwable -> 0x0115, blocks: (B:34:0x00e5, B:36:0x00ed, B:37:0x00f1, B:39:0x0108, B:41:0x0110, B:44:0x012c, B:46:0x0133, B:48:0x013b, B:52:0x0153, B:54:0x0159, B:55:0x015e, B:57:0x02d5, B:58:0x02da, B:59:0x02ed, B:61:0x02f2, B:63:0x02f8, B:64:0x030e, B:66:0x0318, B:69:0x0339, B:72:0x034b, B:75:0x035f, B:77:0x0370, B:78:0x0372, B:86:0x038c, B:87:0x038d, B:88:0x039e, B:92:0x03bc, B:93:0x03bf, B:94:0x03c6, B:96:0x03f2, B:98:0x03f8, B:99:0x0408, B:101:0x04d6, B:102:0x04de, B:211:0x03fc, B:218:0x03eb, B:219:0x03c2, B:224:0x03b2, B:230:0x038e, B:232:0x0397, B:233:0x0307, B:234:0x016b, B:236:0x01bb, B:238:0x01bf, B:240:0x01c5, B:241:0x01ec, B:242:0x0214, B:245:0x020b, B:246:0x022b, B:247:0x0294, B:249:0x029a, B:251:0x02c9, B:253:0x02d0, B:258:0x014c, B:261:0x0124, B:266:0x0101, B:273:0x00dd, B:263:0x00f9, B:43:0x011c, B:80:0x0373, B:82:0x0379, B:83:0x0389, B:213:0x03d0, B:215:0x03e0, B:221:0x03a8, B:268:0x00cf), top: B:29:0x00c5, inners: #0, #2, #3, #7, #9, #12 }] */
    /* JADX WARN: Removed duplicated region for block: B:212:0x03d0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:219:0x03c2 A[Catch: Throwable -> 0x0115, TryCatch #11 {Throwable -> 0x0115, blocks: (B:34:0x00e5, B:36:0x00ed, B:37:0x00f1, B:39:0x0108, B:41:0x0110, B:44:0x012c, B:46:0x0133, B:48:0x013b, B:52:0x0153, B:54:0x0159, B:55:0x015e, B:57:0x02d5, B:58:0x02da, B:59:0x02ed, B:61:0x02f2, B:63:0x02f8, B:64:0x030e, B:66:0x0318, B:69:0x0339, B:72:0x034b, B:75:0x035f, B:77:0x0370, B:78:0x0372, B:86:0x038c, B:87:0x038d, B:88:0x039e, B:92:0x03bc, B:93:0x03bf, B:94:0x03c6, B:96:0x03f2, B:98:0x03f8, B:99:0x0408, B:101:0x04d6, B:102:0x04de, B:211:0x03fc, B:218:0x03eb, B:219:0x03c2, B:224:0x03b2, B:230:0x038e, B:232:0x0397, B:233:0x0307, B:234:0x016b, B:236:0x01bb, B:238:0x01bf, B:240:0x01c5, B:241:0x01ec, B:242:0x0214, B:245:0x020b, B:246:0x022b, B:247:0x0294, B:249:0x029a, B:251:0x02c9, B:253:0x02d0, B:258:0x014c, B:261:0x0124, B:266:0x0101, B:273:0x00dd, B:263:0x00f9, B:43:0x011c, B:80:0x0373, B:82:0x0379, B:83:0x0389, B:213:0x03d0, B:215:0x03e0, B:221:0x03a8, B:268:0x00cf), top: B:29:0x00c5, inners: #0, #2, #3, #7, #9, #12 }] */
    /* JADX WARN: Removed duplicated region for block: B:74:0x035d  */
    /* JADX WARN: Removed duplicated region for block: B:77:0x0370 A[Catch: Throwable -> 0x0115, TryCatch #11 {Throwable -> 0x0115, blocks: (B:34:0x00e5, B:36:0x00ed, B:37:0x00f1, B:39:0x0108, B:41:0x0110, B:44:0x012c, B:46:0x0133, B:48:0x013b, B:52:0x0153, B:54:0x0159, B:55:0x015e, B:57:0x02d5, B:58:0x02da, B:59:0x02ed, B:61:0x02f2, B:63:0x02f8, B:64:0x030e, B:66:0x0318, B:69:0x0339, B:72:0x034b, B:75:0x035f, B:77:0x0370, B:78:0x0372, B:86:0x038c, B:87:0x038d, B:88:0x039e, B:92:0x03bc, B:93:0x03bf, B:94:0x03c6, B:96:0x03f2, B:98:0x03f8, B:99:0x0408, B:101:0x04d6, B:102:0x04de, B:211:0x03fc, B:218:0x03eb, B:219:0x03c2, B:224:0x03b2, B:230:0x038e, B:232:0x0397, B:233:0x0307, B:234:0x016b, B:236:0x01bb, B:238:0x01bf, B:240:0x01c5, B:241:0x01ec, B:242:0x0214, B:245:0x020b, B:246:0x022b, B:247:0x0294, B:249:0x029a, B:251:0x02c9, B:253:0x02d0, B:258:0x014c, B:261:0x0124, B:266:0x0101, B:273:0x00dd, B:263:0x00f9, B:43:0x011c, B:80:0x0373, B:82:0x0379, B:83:0x0389, B:213:0x03d0, B:215:0x03e0, B:221:0x03a8, B:268:0x00cf), top: B:29:0x00c5, inners: #0, #2, #3, #7, #9, #12 }] */
    /* JADX WARN: Removed duplicated region for block: B:92:0x03bc A[Catch: Throwable -> 0x0115, TryCatch #11 {Throwable -> 0x0115, blocks: (B:34:0x00e5, B:36:0x00ed, B:37:0x00f1, B:39:0x0108, B:41:0x0110, B:44:0x012c, B:46:0x0133, B:48:0x013b, B:52:0x0153, B:54:0x0159, B:55:0x015e, B:57:0x02d5, B:58:0x02da, B:59:0x02ed, B:61:0x02f2, B:63:0x02f8, B:64:0x030e, B:66:0x0318, B:69:0x0339, B:72:0x034b, B:75:0x035f, B:77:0x0370, B:78:0x0372, B:86:0x038c, B:87:0x038d, B:88:0x039e, B:92:0x03bc, B:93:0x03bf, B:94:0x03c6, B:96:0x03f2, B:98:0x03f8, B:99:0x0408, B:101:0x04d6, B:102:0x04de, B:211:0x03fc, B:218:0x03eb, B:219:0x03c2, B:224:0x03b2, B:230:0x038e, B:232:0x0397, B:233:0x0307, B:234:0x016b, B:236:0x01bb, B:238:0x01bf, B:240:0x01c5, B:241:0x01ec, B:242:0x0214, B:245:0x020b, B:246:0x022b, B:247:0x0294, B:249:0x029a, B:251:0x02c9, B:253:0x02d0, B:258:0x014c, B:261:0x0124, B:266:0x0101, B:273:0x00dd, B:263:0x00f9, B:43:0x011c, B:80:0x0373, B:82:0x0379, B:83:0x0389, B:213:0x03d0, B:215:0x03e0, B:221:0x03a8, B:268:0x00cf), top: B:29:0x00c5, inners: #0, #2, #3, #7, #9, #12 }] */
    /* JADX WARN: Removed duplicated region for block: B:98:0x03f8 A[Catch: Throwable -> 0x0115, TryCatch #11 {Throwable -> 0x0115, blocks: (B:34:0x00e5, B:36:0x00ed, B:37:0x00f1, B:39:0x0108, B:41:0x0110, B:44:0x012c, B:46:0x0133, B:48:0x013b, B:52:0x0153, B:54:0x0159, B:55:0x015e, B:57:0x02d5, B:58:0x02da, B:59:0x02ed, B:61:0x02f2, B:63:0x02f8, B:64:0x030e, B:66:0x0318, B:69:0x0339, B:72:0x034b, B:75:0x035f, B:77:0x0370, B:78:0x0372, B:86:0x038c, B:87:0x038d, B:88:0x039e, B:92:0x03bc, B:93:0x03bf, B:94:0x03c6, B:96:0x03f2, B:98:0x03f8, B:99:0x0408, B:101:0x04d6, B:102:0x04de, B:211:0x03fc, B:218:0x03eb, B:219:0x03c2, B:224:0x03b2, B:230:0x038e, B:232:0x0397, B:233:0x0307, B:234:0x016b, B:236:0x01bb, B:238:0x01bf, B:240:0x01c5, B:241:0x01ec, B:242:0x0214, B:245:0x020b, B:246:0x022b, B:247:0x0294, B:249:0x029a, B:251:0x02c9, B:253:0x02d0, B:258:0x014c, B:261:0x0124, B:266:0x0101, B:273:0x00dd, B:263:0x00f9, B:43:0x011c, B:80:0x0373, B:82:0x0379, B:83:0x0389, B:213:0x03d0, B:215:0x03e0, B:221:0x03a8, B:268:0x00cf), top: B:29:0x00c5, inners: #0, #2, #3, #7, #9, #12 }] */
    @SuppressLint({"NewApi"})
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private AMapLocationServer p(boolean z, boolean z2) throws Exception {
        AMapLocationServer aMapLocationServer;
        String f;
        int a2;
        String str;
        String str2;
        String str3;
        arl arlVar;
        int d;
        int e;
        TelephonyManager Wm;
        ArrayList<ark> b2;
        ArrayList<ark> Wq;
        String str4;
        AMapLocationServer aMapLocationServer2;
        NetworkInfo networkInfo;
        String str5;
        String str6;
        String str7;
        String str8;
        arl arlVar2;
        String str9;
        boolean z3;
        ary aryVar;
        short s;
        AMapLocationServer aMapLocationServer3;
        aqw a3;
        String str10;
        byte[] bArr;
        int i;
        String sb;
        String str11;
        AMapLocationServer aMapLocationServer4 = new AMapLocationServer("");
        if (this.bDZ) {
            aMapLocationServer4.setErrorCode(15);
            this.bDZ = false;
            return aMapLocationServer4;
        }
        if (!z) {
            this.r = asf.b();
            if (this.e == null) {
                this.bDP.append("context is null");
                aMapLocationServer4.setErrorCode(1);
                aMapLocationServer4.aj(this.bDP.toString());
                return aMapLocationServer4;
            }
        }
        try {
            f = asr.f(this.e);
            a2 = asf.a(-32768, 32767);
            String str12 = "api_serverSDK_130905";
            String str13 = "S128DF1572465B890OE3F7A13167KLEI";
            if (this.bDD == null) {
                this.bDD = new Req();
            }
            if (!this.T) {
                str12 = "UC_nlp_20131029";
                str13 = "BKZCHMBBSSUK7U8GLUKHBB56CCFF78U";
            }
            str = str12;
            str2 = str13;
            if (this.bEa == null) {
                this.bEa = new StringBuilder();
                str3 = "";
            } else {
                str3 = "";
                this.bEa.delete(0, this.bEa.length());
            }
            if (this.bEb == null) {
                this.bEb = new StringBuilder();
            } else {
                this.bEb.delete(0, this.bEb.length());
            }
            arlVar = this.bDw;
            d = arlVar.d();
            e = arlVar.e();
            Wm = arlVar.Wm();
            b2 = arlVar.b();
            Wq = arlVar.Wq();
            str4 = e == 2 ? "1" : "0";
        } catch (Throwable th) {
            th = th;
            aMapLocationServer = aMapLocationServer4;
        }
        try {
            if (Wm != null) {
                if (TextUtils.isEmpty(asj.a)) {
                    try {
                        asj.a = asv.q(this.e);
                    } catch (Throwable th2) {
                        aMapLocationServer2 = aMapLocationServer4;
                        asj.b(th2, "APS", "getApsReq part4");
                    }
                }
                aMapLocationServer2 = aMapLocationServer4;
                if (TextUtils.isEmpty(asj.a)) {
                    asj.a = "888888888888888";
                }
                if (TextUtils.isEmpty(asj.b)) {
                    try {
                        asj.b = Wm.getSubscriberId();
                    } catch (Throwable th3) {
                        asj.b(th3, "APS", "getApsReq part2");
                    }
                }
                if (TextUtils.isEmpty(asj.b)) {
                    asj.b = "888888888888888";
                }
            } else {
                aMapLocationServer2 = aMapLocationServer4;
            }
            try {
                networkInfo = this.bDu.getActiveNetworkInfo();
            } catch (Throwable th4) {
                asj.b(th4, "APS", "getApsReq part");
                networkInfo = null;
            }
            if (asf.b(networkInfo) != -1) {
                String b3 = asf.b(Wm);
                if (this.bEd) {
                    arm armVar = this.bDv;
                    if (arm.a(this.bDA)) {
                        str6 = "2";
                        str5 = b3;
                    }
                }
                str6 = "1";
                str5 = b3;
            } else {
                this.bDA = null;
                str5 = str3;
                str6 = "";
            }
            if (b2.isEmpty()) {
                str7 = str6;
                str8 = str5;
                arlVar2 = arlVar;
                str9 = "";
            } else {
                StringBuilder sb2 = new StringBuilder();
                switch (e) {
                    case 1:
                        str7 = str6;
                        str8 = str5;
                        arlVar2 = arlVar;
                        a("resetCdmaData");
                        ark arkVar = b2.get(0);
                        sb2.delete(0, sb2.length());
                        sb2.append("<mcc>");
                        sb2.append(arkVar.a);
                        sb2.append("</mcc>");
                        sb2.append("<mnc>");
                        sb2.append(arkVar.b);
                        sb2.append("</mnc>");
                        sb2.append("<lac>");
                        sb2.append(arkVar.c);
                        sb2.append("</lac>");
                        sb2.append("<cellid>");
                        sb2.append(arkVar.d);
                        sb2.append("</cellid>");
                        sb2.append("<signal>");
                        sb2.append(arkVar.j);
                        sb2.append("</signal>");
                        sb = sb2.toString();
                        int i2 = 1;
                        while (i2 < b2.size()) {
                            ark arkVar2 = b2.get(i2);
                            StringBuilder sb3 = this.bEa;
                            String str14 = sb;
                            sb3.append(arkVar2.c);
                            sb3.append(",");
                            StringBuilder sb4 = this.bEa;
                            sb4.append(arkVar2.d);
                            sb4.append(",");
                            this.bEa.append(arkVar2.j);
                            if (i2 < b2.size() - 1) {
                                this.bEa.append(ckn.ANY_MARKER);
                            }
                            i2++;
                            sb = str14;
                        }
                        str11 = sb;
                        break;
                    case 2:
                        ark arkVar3 = b2.get(0);
                        arlVar2 = arlVar;
                        sb2.delete(0, sb2.length());
                        sb2.append("<mcc>");
                        sb2.append(arkVar3.a);
                        sb2.append("</mcc>");
                        sb2.append("<sid>");
                        sb2.append(arkVar3.g);
                        sb2.append("</sid>");
                        sb2.append("<nid>");
                        sb2.append(arkVar3.h);
                        sb2.append("</nid>");
                        sb2.append("<bid>");
                        sb2.append(arkVar3.i);
                        sb2.append("</bid>");
                        if (arkVar3.f <= 0 || arkVar3.e <= 0) {
                            str7 = str6;
                            str8 = str5;
                            a("resetCdmaData");
                        } else {
                            if (We()) {
                                str7 = str6;
                                str8 = str5;
                                aqh.f(this.bDI, "setCdmaLatLon", Integer.valueOf(arkVar3.e), Integer.valueOf(arkVar3.f));
                            } else {
                                str7 = str6;
                                str8 = str5;
                            }
                            sb2.append("<lon>");
                            sb2.append(arkVar3.f);
                            sb2.append("</lon>");
                            sb2.append("<lat>");
                            sb2.append(arkVar3.e);
                            sb2.append("</lat>");
                        }
                        sb2.append("<signal>");
                        sb2.append(arkVar3.j);
                        sb2.append("</signal>");
                        sb = sb2.toString();
                        str11 = sb;
                        break;
                    default:
                        str7 = str6;
                        str8 = str5;
                        arlVar2 = arlVar;
                        a("resetCdmaData");
                        str11 = "";
                        break;
                }
                sb2.delete(0, sb2.length());
                str9 = str11;
            }
            if ((d & 4) != 4 || Wq.isEmpty()) {
                this.bDD.z.clear();
            } else {
                this.bDD.z.clear();
                this.bDD.z.addAll(Wq);
            }
            arm armVar2 = this.bDv;
            if (arm.a(this.bDA)) {
                StringBuilder sb5 = this.bEb;
                sb5.append(this.bDA.getBSSID());
                sb5.append(",");
                int rssi = this.bDA.getRssi();
                if (rssi >= -128) {
                    if (rssi > 127) {
                    }
                    StringBuilder sb6 = this.bEb;
                    sb6.append(rssi);
                    sb6.append(",");
                    String ssid = this.bDA.getSSID();
                    i = this.bDA.getSSID().getBytes("UTF-8").length;
                    if (i >= 32) {
                        ssid = "unkwn";
                    }
                    this.bEb.append(ssid.replace(ckn.ANY_MARKER, "."));
                    if (this.i != null) {
                        synchronized (this.c) {
                            if (this.bDD.bFc != null) {
                                this.bDD.bFc.clear();
                                this.bDD.bFc.addAll(this.i);
                            }
                        }
                    }
                }
                rssi = 0;
                StringBuilder sb62 = this.bEb;
                sb62.append(rssi);
                sb62.append(",");
                String ssid2 = this.bDA.getSSID();
                i = this.bDA.getSSID().getBytes("UTF-8").length;
                if (i >= 32) {
                }
                this.bEb.append(ssid2.replace(ckn.ANY_MARKER, "."));
                if (this.i != null) {
                }
            } else {
                p();
                if (this.bDD.bFc != null) {
                    this.bDD.bFc.clear();
                }
            }
            try {
                try {
                    try {
                        if (asf.f(this.bDB, "reversegeo")) {
                            try {
                                z3 = this.bDB.getBoolean("reversegeo");
                            } catch (Throwable th5) {
                                asj.b(th5, "APS", "getApsReq part");
                            }
                            if (z3) {
                                aryVar = this.bDD;
                                s = 2;
                            } else {
                                aryVar = this.bDD;
                                s = 0;
                            }
                            aryVar.a = s;
                            if (asf.f(this.bDB, "multi")) {
                                try {
                                    if (this.bDB.getString("multi").equals("1")) {
                                        ary aryVar2 = this.bDD;
                                        aryVar2.a = (short) (aryVar2.a + 1);
                                    }
                                } catch (Throwable th6) {
                                    asj.b(th6, "APS", "getApsReq");
                                }
                            }
                            if (h()) {
                                this.bDy.clear();
                                this.bDD.bFd.clear();
                            } else {
                                n();
                            }
                            this.bDD.b = str;
                            this.bDD.c = str2;
                            this.bDD.d = asf.d();
                            this.bDD.e = "android" + asf.e();
                            this.bDD.f = asf.b(this.e);
                            this.bDD.g = str4;
                            this.bDD.h = "0";
                            this.bDD.i = "0";
                            this.bDD.j = "0";
                            this.bDD.k = "0";
                            this.bDD.l = "0";
                            this.bDD.m = f;
                            this.bDD.n = asj.a;
                            this.bDD.o = asj.b;
                            this.bDD.p = String.valueOf(a2);
                            this.bDD.q = this.z;
                            this.bDD.s = "3.2.0";
                            this.bDD.t = z();
                            this.bDD.r = "";
                            this.bDD.u = str8;
                            this.bDD.v = str7;
                            this.bDD.w = d;
                            this.bDD.x = str9;
                            this.bDD.y = this.bEa.toString();
                            this.bDD.A = arlVar2.l();
                            this.bDD.E = String.valueOf(asf.b() - x);
                            this.bDD.B = this.bEb.toString();
                            this.bDD.bFd = this.bDy;
                            if (TextUtils.isEmpty(this.al)) {
                                this.al = asv.f(this.e);
                            }
                            this.bDD.F = this.al;
                            this.bEa.delete(0, this.bEa.length());
                            this.bEb.delete(0, this.bEb.length());
                            arx arxVar = new Parser();
                            a3 = this.bDO.a(this.e, this.bDB, this.bDD.a(), asj.a(), z2);
                            int a4 = this.bDO.a();
                            if (a3 == null) {
                                bArr = a3.a;
                                str10 = a3.c;
                            } else {
                                str10 = "";
                                bArr = null;
                            }
                            long j = a4;
                            aMapLocationServer3 = aMapLocationServer2;
                            aMapLocationServer3.a(j);
                            if (!z) {
                                return aMapLocationServer3;
                            }
                            if (bArr == null || bArr.length == 0) {
                                aMapLocationServer3.setErrorCode(4);
                                this.bDP.append("please check the network");
                                if (!TextUtils.isEmpty(str10)) {
                                    this.bDP.append(" #csid:" + str10);
                                }
                                aMapLocationServer3.f(this.bEm.toString());
                                aMapLocationServer3.aj(this.bDP.toString());
                                return aMapLocationServer3;
                            }
                            String str15 = new String(bArr, "UTF-8");
                            if (str15.contains("\"status\":\"0\"")) {
                                AMapLocationServer a5 = arxVar.a(str15, this.e, a3);
                                a5.f(this.bEm.toString());
                                a5.a(j);
                                return a5;
                            }
                            byte[] a6 = arn.a(bArr);
                            if (a6 == null) {
                                aMapLocationServer3.setErrorCode(5);
                                this.bDP.append("decrypt response data error");
                                if (!TextUtils.isEmpty(str10)) {
                                    this.bDP.append(" #csid:" + str10);
                                }
                                aMapLocationServer3.aj(this.bDP.toString());
                                return aMapLocationServer3;
                            }
                            AMapLocationServer Q = arxVar.Q(a6);
                            if (Q == null) {
                                AMapLocationServer aMapLocationServer5 = new AMapLocationServer("");
                                aMapLocationServer5.setErrorCode(5);
                                this.bDP.append("location is null");
                                if (!TextUtils.isEmpty(str10)) {
                                    this.bDP.append(" #csid:" + str10);
                                }
                                aMapLocationServer5.aj(this.bDP.toString());
                                return aMapLocationServer5;
                            }
                            Q.f(this.bEm.toString());
                            try {
                                if (!"-1".equals(Q.c()) || Q.getAccuracy() > 5.0f) {
                                    i();
                                } else if (!this.bDT && h()) {
                                    if (this.bDU == null) {
                                        this.bDU = new ArchTaskExecutor();
                                    }
                                    this.bDS.startLeScan(this.bDU);
                                    this.bDT = true;
                                }
                            } catch (Throwable unused) {
                            }
                            Q.a(j);
                            if (Q.getErrorCode() != 0) {
                                if (!TextUtils.isEmpty(str10)) {
                                    Q.aj(Q.fT() + " #csid:" + str10);
                                }
                                return Q;
                            }
                            if (!asf.e(Q)) {
                                this.I = Q.a();
                                Q.setErrorCode(6);
                                StringBuilder sb7 = this.bDP;
                                StringBuilder sb8 = new StringBuilder("location faile retype:");
                                sb8.append(Q.c());
                                sb8.append(" rdesc:");
                                sb8.append(this.I != null ? this.I : "null");
                                sb7.append(sb8.toString());
                                if (!TextUtils.isEmpty(str10)) {
                                    this.bDP.append(" #csid:" + str10);
                                }
                                Q.f(this.bEm.toString());
                                Q.aj(this.bDP.toString());
                                return Q;
                            }
                            Q.vB();
                            if (Q.getErrorCode() == 0 && Q.fS() == 0) {
                                if ("-5".equals(Q.c()) || "1".equals(Q.c()) || "2".equals(Q.c()) || "14".equals(Q.c()) || "24".equals(Q.c()) || "-1".equals(Q.c())) {
                                    Q.F(5);
                                } else {
                                    Q.F(6);
                                }
                                this.bDP.append(Q.c());
                                if (!TextUtils.isEmpty(str10)) {
                                    this.bDP.append(" #csid:" + str10);
                                }
                                Q.aj(this.bDP.toString());
                            }
                            Q.A(this.T);
                            Q.a(this.S);
                            return Q;
                        }
                        aMapLocationServer3.a(j);
                        if (!z) {
                        }
                    } catch (Throwable th7) {
                        th = th7;
                        asj.b(th, "APS", "getApsLoc req");
                        aMapLocationServer3.setErrorCode(4);
                        aMapLocationServer3.f(this.bEm.toString());
                        this.bDP.append("please check the network");
                        aMapLocationServer3.aj(this.bDP.toString());
                        return aMapLocationServer3;
                    }
                    a3 = this.bDO.a(this.e, this.bDB, this.bDD.a(), asj.a(), z2);
                    int a42 = this.bDO.a();
                    if (a3 == null) {
                    }
                    long j2 = a42;
                    aMapLocationServer3 = aMapLocationServer2;
                } catch (Throwable th8) {
                    th = th8;
                    aMapLocationServer3 = aMapLocationServer2;
                }
            } catch (Throwable th9) {
                AMapLocationServer aMapLocationServer6 = aMapLocationServer2;
                asj.b(th9, "APS", "getApsLoc buildV4Dot2");
                aMapLocationServer6.setErrorCode(3);
                this.bDP.append("buildV4Dot2 error " + th9.getMessage());
                aMapLocationServer6.aj(this.bDP.toString());
                return aMapLocationServer6;
            }
            z3 = true;
            if (z3) {
            }
            aryVar.a = s;
            if (asf.f(this.bDB, "multi")) {
            }
            if (h()) {
            }
            this.bDD.b = str;
            this.bDD.c = str2;
            this.bDD.d = asf.d();
            this.bDD.e = "android" + asf.e();
            this.bDD.f = asf.b(this.e);
            this.bDD.g = str4;
            this.bDD.h = "0";
            this.bDD.i = "0";
            this.bDD.j = "0";
            this.bDD.k = "0";
            this.bDD.l = "0";
            this.bDD.m = f;
            this.bDD.n = asj.a;
            this.bDD.o = asj.b;
            this.bDD.p = String.valueOf(a2);
            this.bDD.q = this.z;
            this.bDD.s = "3.2.0";
            this.bDD.t = z();
            this.bDD.r = "";
            this.bDD.u = str8;
            this.bDD.v = str7;
            this.bDD.w = d;
            this.bDD.x = str9;
            this.bDD.y = this.bEa.toString();
            this.bDD.A = arlVar2.l();
            this.bDD.E = String.valueOf(asf.b() - x);
            this.bDD.B = this.bEb.toString();
            this.bDD.bFd = this.bDy;
            if (TextUtils.isEmpty(this.al)) {
            }
            this.bDD.F = this.al;
            this.bEa.delete(0, this.bEa.length());
            this.bEb.delete(0, this.bEb.length());
            arx arxVar2 = new Parser();
        } catch (Throwable th10) {
            th = th10;
            aMapLocationServer = aMapLocationServer2;
            this.bDP.append("get parames error:" + th.getMessage());
            aMapLocationServer.setErrorCode(3);
            aMapLocationServer.aj(this.bDP.toString());
            aMapLocationServer.f(this.bEm.toString());
            return aMapLocationServer;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void p() {
        this.bDA = null;
        synchronized (this.c) {
            this.bCd.clear();
            this.bDx.clear();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:19:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:9:0x0029 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void q() {
        Throwable th;
        boolean z;
        if (this.bEf) {
            if (this.bEe) {
                try {
                    z = this.bDv.e();
                    if (z) {
                        try {
                            w = asf.b();
                        } catch (Throwable th2) {
                            th = th2;
                            asj.b(th, "APS", "updateWifi part");
                            if (z) {
                            }
                        }
                    }
                } catch (Throwable th3) {
                    th = th3;
                    z = false;
                }
            } else {
                z = false;
            }
            if (z) {
                try {
                    if (this.bDv.d()) {
                        w = asf.b();
                    }
                } catch (Throwable th4) {
                    asj.b(th4, "APS", "updateWifi");
                }
            }
        }
    }

    private boolean s() {
        try {
            if (VY()) {
                return t();
            }
            return false;
        } catch (Throwable th) {
            asj.b(th, "APS", "collStarted");
            return false;
        }
    }

    private boolean t() {
        try {
            return ((Boolean) aqh.f(this.bDH, "isStarted", new Object[0])).booleanValue();
        } catch (Throwable unused) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void v() {
        if (VY() && s()) {
            asj.f = 20;
            try {
                aqh.f(this.bDH, "destroy", new Object[0]);
            } catch (Throwable th) {
                asj.b(th, "APS", "stop3rdCM");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int w() {
        try {
            return ((Integer) aqh.f(this.bDH, "getLeftUploadNum", new Object[0])).intValue();
        } catch (Throwable unused) {
            return 0;
        }
    }

    private String z() {
        try {
            if (this.bDH != null) {
                return (String) aqh.f(this.bDH, "getInnerString", ShareRequestParam.REQ_PARAM_VERSION);
            }
            return null;
        } catch (Throwable th) {
            asj.b(th, "APS", "getCollVer");
            return null;
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(12:13|(4:15|(1:22)|23|(7:25|(2:53|54)|27|28|(1:30)(2:49|(1:51))|31|(2:33|(5:36|(4:44|45|39|(1:43))|38|39|(2:41|43)))))|57|(4:59|(1:61)(1:210)|62|(3:64|65|(5:77|78|79|80|(9:82|(1:84)|85|(1:89)|91|(2:93|(3:95|96|97))|98|99|100)(21:102|103|(1:107)|109|(1:111)(1:204)|(15:115|116|(12:197|119|(2:121|(9:125|126|(1:192)(4:136|(2:138|(1:142))(1:191)|143|(3:145|146|147))|(1:149)(1:190)|150|(2:186|(2:188|185)(1:189))(2:154|(1:156)(2:184|185))|157|(1:183)(1:161)|(7:(7:179|(1:181)|169|(2:171|(1:173))|174|175|176)(1:182)|168|169|(0)|174|175|176)(7:165|(2:167|168)|169|(0)|174|175|176)))|193|126|(1:128)|192|(0)(0)|150|(1:152)|186|(0)(0))|118|119|(0)|193|126|(0)|192|(0)(0)|150|(0)|186|(0)(0))|203|116|(13:194|197|119|(0)|193|126|(0)|192|(0)(0)|150|(0)|186|(0)(0))|118|119|(0)|193|126|(0)|192|(0)(0)|150|(0)|186|(0)(0)))(5:69|(1:73)|74|75|76)))|211|65|(1:67)|77|78|79|80|(0)(0)) */
    /* JADX WARN: Code restructure failed: missing block: B:208:0x0147, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:209:0x0148, code lost:
    
        def.asj.b(r0, "APS", "getLocation");
     */
    /* JADX WARN: Removed duplicated region for block: B:102:0x01a0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:121:0x020c A[Catch: all -> 0x03de, TryCatch #5 {, blocks: (B:4:0x0003, B:6:0x000c, B:7:0x0017, B:9:0x001c, B:13:0x0038, B:15:0x0042, B:17:0x0049, B:19:0x004d, B:22:0x0052, B:23:0x0059, B:25:0x005d, B:54:0x0063, B:28:0x006c, B:30:0x0072, B:49:0x007c, B:51:0x0080, B:31:0x008b, B:33:0x0093, B:36:0x00a1, B:45:0x00a9, B:39:0x00cd, B:41:0x00d3, B:43:0x00db, B:48:0x00ba, B:57:0x00dd, B:59:0x00ed, B:61:0x00f5, B:67:0x010f, B:69:0x0117, B:71:0x011b, B:73:0x0127, B:74:0x012c, B:77:0x0130, B:79:0x0137, B:80:0x014f, B:82:0x015d, B:84:0x0161, B:87:0x0169, B:89:0x016d, B:91:0x0175, B:93:0x0179, B:95:0x0185, B:98:0x0189, B:103:0x01a0, B:105:0x01a6, B:107:0x01aa, B:109:0x01c6, B:111:0x01d2, B:113:0x01dc, B:116:0x01f0, B:119:0x0208, B:121:0x020c, B:126:0x0225, B:128:0x022b, B:132:0x0233, B:134:0x0237, B:136:0x0243, B:138:0x0254, B:140:0x025c, B:143:0x026b, B:145:0x0273, B:149:0x0287, B:150:0x0290, B:152:0x0294, B:154:0x029e, B:156:0x02aa, B:157:0x02cd, B:161:0x02f9, B:163:0x030b, B:165:0x0313, B:167:0x0322, B:168:0x0333, B:169:0x0364, B:171:0x0389, B:173:0x03a5, B:174:0x03cf, B:179:0x0339, B:181:0x0348, B:182:0x0353, B:184:0x02af, B:185:0x02b7, B:186:0x02ba, B:188:0x02be, B:189:0x02c7, B:190:0x028e, B:194:0x01f8, B:198:0x01e0, B:200:0x01e4, B:206:0x01bf, B:209:0x0148), top: B:3:0x0003, inners: #2, #3, #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:128:0x022b A[Catch: all -> 0x03de, TryCatch #5 {, blocks: (B:4:0x0003, B:6:0x000c, B:7:0x0017, B:9:0x001c, B:13:0x0038, B:15:0x0042, B:17:0x0049, B:19:0x004d, B:22:0x0052, B:23:0x0059, B:25:0x005d, B:54:0x0063, B:28:0x006c, B:30:0x0072, B:49:0x007c, B:51:0x0080, B:31:0x008b, B:33:0x0093, B:36:0x00a1, B:45:0x00a9, B:39:0x00cd, B:41:0x00d3, B:43:0x00db, B:48:0x00ba, B:57:0x00dd, B:59:0x00ed, B:61:0x00f5, B:67:0x010f, B:69:0x0117, B:71:0x011b, B:73:0x0127, B:74:0x012c, B:77:0x0130, B:79:0x0137, B:80:0x014f, B:82:0x015d, B:84:0x0161, B:87:0x0169, B:89:0x016d, B:91:0x0175, B:93:0x0179, B:95:0x0185, B:98:0x0189, B:103:0x01a0, B:105:0x01a6, B:107:0x01aa, B:109:0x01c6, B:111:0x01d2, B:113:0x01dc, B:116:0x01f0, B:119:0x0208, B:121:0x020c, B:126:0x0225, B:128:0x022b, B:132:0x0233, B:134:0x0237, B:136:0x0243, B:138:0x0254, B:140:0x025c, B:143:0x026b, B:145:0x0273, B:149:0x0287, B:150:0x0290, B:152:0x0294, B:154:0x029e, B:156:0x02aa, B:157:0x02cd, B:161:0x02f9, B:163:0x030b, B:165:0x0313, B:167:0x0322, B:168:0x0333, B:169:0x0364, B:171:0x0389, B:173:0x03a5, B:174:0x03cf, B:179:0x0339, B:181:0x0348, B:182:0x0353, B:184:0x02af, B:185:0x02b7, B:186:0x02ba, B:188:0x02be, B:189:0x02c7, B:190:0x028e, B:194:0x01f8, B:198:0x01e0, B:200:0x01e4, B:206:0x01bf, B:209:0x0148), top: B:3:0x0003, inners: #2, #3, #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:149:0x0287 A[Catch: all -> 0x03de, TRY_ENTER, TryCatch #5 {, blocks: (B:4:0x0003, B:6:0x000c, B:7:0x0017, B:9:0x001c, B:13:0x0038, B:15:0x0042, B:17:0x0049, B:19:0x004d, B:22:0x0052, B:23:0x0059, B:25:0x005d, B:54:0x0063, B:28:0x006c, B:30:0x0072, B:49:0x007c, B:51:0x0080, B:31:0x008b, B:33:0x0093, B:36:0x00a1, B:45:0x00a9, B:39:0x00cd, B:41:0x00d3, B:43:0x00db, B:48:0x00ba, B:57:0x00dd, B:59:0x00ed, B:61:0x00f5, B:67:0x010f, B:69:0x0117, B:71:0x011b, B:73:0x0127, B:74:0x012c, B:77:0x0130, B:79:0x0137, B:80:0x014f, B:82:0x015d, B:84:0x0161, B:87:0x0169, B:89:0x016d, B:91:0x0175, B:93:0x0179, B:95:0x0185, B:98:0x0189, B:103:0x01a0, B:105:0x01a6, B:107:0x01aa, B:109:0x01c6, B:111:0x01d2, B:113:0x01dc, B:116:0x01f0, B:119:0x0208, B:121:0x020c, B:126:0x0225, B:128:0x022b, B:132:0x0233, B:134:0x0237, B:136:0x0243, B:138:0x0254, B:140:0x025c, B:143:0x026b, B:145:0x0273, B:149:0x0287, B:150:0x0290, B:152:0x0294, B:154:0x029e, B:156:0x02aa, B:157:0x02cd, B:161:0x02f9, B:163:0x030b, B:165:0x0313, B:167:0x0322, B:168:0x0333, B:169:0x0364, B:171:0x0389, B:173:0x03a5, B:174:0x03cf, B:179:0x0339, B:181:0x0348, B:182:0x0353, B:184:0x02af, B:185:0x02b7, B:186:0x02ba, B:188:0x02be, B:189:0x02c7, B:190:0x028e, B:194:0x01f8, B:198:0x01e0, B:200:0x01e4, B:206:0x01bf, B:209:0x0148), top: B:3:0x0003, inners: #2, #3, #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:152:0x0294 A[Catch: all -> 0x03de, TryCatch #5 {, blocks: (B:4:0x0003, B:6:0x000c, B:7:0x0017, B:9:0x001c, B:13:0x0038, B:15:0x0042, B:17:0x0049, B:19:0x004d, B:22:0x0052, B:23:0x0059, B:25:0x005d, B:54:0x0063, B:28:0x006c, B:30:0x0072, B:49:0x007c, B:51:0x0080, B:31:0x008b, B:33:0x0093, B:36:0x00a1, B:45:0x00a9, B:39:0x00cd, B:41:0x00d3, B:43:0x00db, B:48:0x00ba, B:57:0x00dd, B:59:0x00ed, B:61:0x00f5, B:67:0x010f, B:69:0x0117, B:71:0x011b, B:73:0x0127, B:74:0x012c, B:77:0x0130, B:79:0x0137, B:80:0x014f, B:82:0x015d, B:84:0x0161, B:87:0x0169, B:89:0x016d, B:91:0x0175, B:93:0x0179, B:95:0x0185, B:98:0x0189, B:103:0x01a0, B:105:0x01a6, B:107:0x01aa, B:109:0x01c6, B:111:0x01d2, B:113:0x01dc, B:116:0x01f0, B:119:0x0208, B:121:0x020c, B:126:0x0225, B:128:0x022b, B:132:0x0233, B:134:0x0237, B:136:0x0243, B:138:0x0254, B:140:0x025c, B:143:0x026b, B:145:0x0273, B:149:0x0287, B:150:0x0290, B:152:0x0294, B:154:0x029e, B:156:0x02aa, B:157:0x02cd, B:161:0x02f9, B:163:0x030b, B:165:0x0313, B:167:0x0322, B:168:0x0333, B:169:0x0364, B:171:0x0389, B:173:0x03a5, B:174:0x03cf, B:179:0x0339, B:181:0x0348, B:182:0x0353, B:184:0x02af, B:185:0x02b7, B:186:0x02ba, B:188:0x02be, B:189:0x02c7, B:190:0x028e, B:194:0x01f8, B:198:0x01e0, B:200:0x01e4, B:206:0x01bf, B:209:0x0148), top: B:3:0x0003, inners: #2, #3, #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:171:0x0389 A[Catch: all -> 0x03de, TryCatch #5 {, blocks: (B:4:0x0003, B:6:0x000c, B:7:0x0017, B:9:0x001c, B:13:0x0038, B:15:0x0042, B:17:0x0049, B:19:0x004d, B:22:0x0052, B:23:0x0059, B:25:0x005d, B:54:0x0063, B:28:0x006c, B:30:0x0072, B:49:0x007c, B:51:0x0080, B:31:0x008b, B:33:0x0093, B:36:0x00a1, B:45:0x00a9, B:39:0x00cd, B:41:0x00d3, B:43:0x00db, B:48:0x00ba, B:57:0x00dd, B:59:0x00ed, B:61:0x00f5, B:67:0x010f, B:69:0x0117, B:71:0x011b, B:73:0x0127, B:74:0x012c, B:77:0x0130, B:79:0x0137, B:80:0x014f, B:82:0x015d, B:84:0x0161, B:87:0x0169, B:89:0x016d, B:91:0x0175, B:93:0x0179, B:95:0x0185, B:98:0x0189, B:103:0x01a0, B:105:0x01a6, B:107:0x01aa, B:109:0x01c6, B:111:0x01d2, B:113:0x01dc, B:116:0x01f0, B:119:0x0208, B:121:0x020c, B:126:0x0225, B:128:0x022b, B:132:0x0233, B:134:0x0237, B:136:0x0243, B:138:0x0254, B:140:0x025c, B:143:0x026b, B:145:0x0273, B:149:0x0287, B:150:0x0290, B:152:0x0294, B:154:0x029e, B:156:0x02aa, B:157:0x02cd, B:161:0x02f9, B:163:0x030b, B:165:0x0313, B:167:0x0322, B:168:0x0333, B:169:0x0364, B:171:0x0389, B:173:0x03a5, B:174:0x03cf, B:179:0x0339, B:181:0x0348, B:182:0x0353, B:184:0x02af, B:185:0x02b7, B:186:0x02ba, B:188:0x02be, B:189:0x02c7, B:190:0x028e, B:194:0x01f8, B:198:0x01e0, B:200:0x01e4, B:206:0x01bf, B:209:0x0148), top: B:3:0x0003, inners: #2, #3, #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:188:0x02be A[Catch: all -> 0x03de, TryCatch #5 {, blocks: (B:4:0x0003, B:6:0x000c, B:7:0x0017, B:9:0x001c, B:13:0x0038, B:15:0x0042, B:17:0x0049, B:19:0x004d, B:22:0x0052, B:23:0x0059, B:25:0x005d, B:54:0x0063, B:28:0x006c, B:30:0x0072, B:49:0x007c, B:51:0x0080, B:31:0x008b, B:33:0x0093, B:36:0x00a1, B:45:0x00a9, B:39:0x00cd, B:41:0x00d3, B:43:0x00db, B:48:0x00ba, B:57:0x00dd, B:59:0x00ed, B:61:0x00f5, B:67:0x010f, B:69:0x0117, B:71:0x011b, B:73:0x0127, B:74:0x012c, B:77:0x0130, B:79:0x0137, B:80:0x014f, B:82:0x015d, B:84:0x0161, B:87:0x0169, B:89:0x016d, B:91:0x0175, B:93:0x0179, B:95:0x0185, B:98:0x0189, B:103:0x01a0, B:105:0x01a6, B:107:0x01aa, B:109:0x01c6, B:111:0x01d2, B:113:0x01dc, B:116:0x01f0, B:119:0x0208, B:121:0x020c, B:126:0x0225, B:128:0x022b, B:132:0x0233, B:134:0x0237, B:136:0x0243, B:138:0x0254, B:140:0x025c, B:143:0x026b, B:145:0x0273, B:149:0x0287, B:150:0x0290, B:152:0x0294, B:154:0x029e, B:156:0x02aa, B:157:0x02cd, B:161:0x02f9, B:163:0x030b, B:165:0x0313, B:167:0x0322, B:168:0x0333, B:169:0x0364, B:171:0x0389, B:173:0x03a5, B:174:0x03cf, B:179:0x0339, B:181:0x0348, B:182:0x0353, B:184:0x02af, B:185:0x02b7, B:186:0x02ba, B:188:0x02be, B:189:0x02c7, B:190:0x028e, B:194:0x01f8, B:198:0x01e0, B:200:0x01e4, B:206:0x01bf, B:209:0x0148), top: B:3:0x0003, inners: #2, #3, #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:189:0x02c7 A[Catch: all -> 0x03de, TryCatch #5 {, blocks: (B:4:0x0003, B:6:0x000c, B:7:0x0017, B:9:0x001c, B:13:0x0038, B:15:0x0042, B:17:0x0049, B:19:0x004d, B:22:0x0052, B:23:0x0059, B:25:0x005d, B:54:0x0063, B:28:0x006c, B:30:0x0072, B:49:0x007c, B:51:0x0080, B:31:0x008b, B:33:0x0093, B:36:0x00a1, B:45:0x00a9, B:39:0x00cd, B:41:0x00d3, B:43:0x00db, B:48:0x00ba, B:57:0x00dd, B:59:0x00ed, B:61:0x00f5, B:67:0x010f, B:69:0x0117, B:71:0x011b, B:73:0x0127, B:74:0x012c, B:77:0x0130, B:79:0x0137, B:80:0x014f, B:82:0x015d, B:84:0x0161, B:87:0x0169, B:89:0x016d, B:91:0x0175, B:93:0x0179, B:95:0x0185, B:98:0x0189, B:103:0x01a0, B:105:0x01a6, B:107:0x01aa, B:109:0x01c6, B:111:0x01d2, B:113:0x01dc, B:116:0x01f0, B:119:0x0208, B:121:0x020c, B:126:0x0225, B:128:0x022b, B:132:0x0233, B:134:0x0237, B:136:0x0243, B:138:0x0254, B:140:0x025c, B:143:0x026b, B:145:0x0273, B:149:0x0287, B:150:0x0290, B:152:0x0294, B:154:0x029e, B:156:0x02aa, B:157:0x02cd, B:161:0x02f9, B:163:0x030b, B:165:0x0313, B:167:0x0322, B:168:0x0333, B:169:0x0364, B:171:0x0389, B:173:0x03a5, B:174:0x03cf, B:179:0x0339, B:181:0x0348, B:182:0x0353, B:184:0x02af, B:185:0x02b7, B:186:0x02ba, B:188:0x02be, B:189:0x02c7, B:190:0x028e, B:194:0x01f8, B:198:0x01e0, B:200:0x01e4, B:206:0x01bf, B:209:0x0148), top: B:3:0x0003, inners: #2, #3, #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:190:0x028e A[Catch: all -> 0x03de, TryCatch #5 {, blocks: (B:4:0x0003, B:6:0x000c, B:7:0x0017, B:9:0x001c, B:13:0x0038, B:15:0x0042, B:17:0x0049, B:19:0x004d, B:22:0x0052, B:23:0x0059, B:25:0x005d, B:54:0x0063, B:28:0x006c, B:30:0x0072, B:49:0x007c, B:51:0x0080, B:31:0x008b, B:33:0x0093, B:36:0x00a1, B:45:0x00a9, B:39:0x00cd, B:41:0x00d3, B:43:0x00db, B:48:0x00ba, B:57:0x00dd, B:59:0x00ed, B:61:0x00f5, B:67:0x010f, B:69:0x0117, B:71:0x011b, B:73:0x0127, B:74:0x012c, B:77:0x0130, B:79:0x0137, B:80:0x014f, B:82:0x015d, B:84:0x0161, B:87:0x0169, B:89:0x016d, B:91:0x0175, B:93:0x0179, B:95:0x0185, B:98:0x0189, B:103:0x01a0, B:105:0x01a6, B:107:0x01aa, B:109:0x01c6, B:111:0x01d2, B:113:0x01dc, B:116:0x01f0, B:119:0x0208, B:121:0x020c, B:126:0x0225, B:128:0x022b, B:132:0x0233, B:134:0x0237, B:136:0x0243, B:138:0x0254, B:140:0x025c, B:143:0x026b, B:145:0x0273, B:149:0x0287, B:150:0x0290, B:152:0x0294, B:154:0x029e, B:156:0x02aa, B:157:0x02cd, B:161:0x02f9, B:163:0x030b, B:165:0x0313, B:167:0x0322, B:168:0x0333, B:169:0x0364, B:171:0x0389, B:173:0x03a5, B:174:0x03cf, B:179:0x0339, B:181:0x0348, B:182:0x0353, B:184:0x02af, B:185:0x02b7, B:186:0x02ba, B:188:0x02be, B:189:0x02c7, B:190:0x028e, B:194:0x01f8, B:198:0x01e0, B:200:0x01e4, B:206:0x01bf, B:209:0x0148), top: B:3:0x0003, inners: #2, #3, #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:82:0x015d A[Catch: all -> 0x03de, TryCatch #5 {, blocks: (B:4:0x0003, B:6:0x000c, B:7:0x0017, B:9:0x001c, B:13:0x0038, B:15:0x0042, B:17:0x0049, B:19:0x004d, B:22:0x0052, B:23:0x0059, B:25:0x005d, B:54:0x0063, B:28:0x006c, B:30:0x0072, B:49:0x007c, B:51:0x0080, B:31:0x008b, B:33:0x0093, B:36:0x00a1, B:45:0x00a9, B:39:0x00cd, B:41:0x00d3, B:43:0x00db, B:48:0x00ba, B:57:0x00dd, B:59:0x00ed, B:61:0x00f5, B:67:0x010f, B:69:0x0117, B:71:0x011b, B:73:0x0127, B:74:0x012c, B:77:0x0130, B:79:0x0137, B:80:0x014f, B:82:0x015d, B:84:0x0161, B:87:0x0169, B:89:0x016d, B:91:0x0175, B:93:0x0179, B:95:0x0185, B:98:0x0189, B:103:0x01a0, B:105:0x01a6, B:107:0x01aa, B:109:0x01c6, B:111:0x01d2, B:113:0x01dc, B:116:0x01f0, B:119:0x0208, B:121:0x020c, B:126:0x0225, B:128:0x022b, B:132:0x0233, B:134:0x0237, B:136:0x0243, B:138:0x0254, B:140:0x025c, B:143:0x026b, B:145:0x0273, B:149:0x0287, B:150:0x0290, B:152:0x0294, B:154:0x029e, B:156:0x02aa, B:157:0x02cd, B:161:0x02f9, B:163:0x030b, B:165:0x0313, B:167:0x0322, B:168:0x0333, B:169:0x0364, B:171:0x0389, B:173:0x03a5, B:174:0x03cf, B:179:0x0339, B:181:0x0348, B:182:0x0353, B:184:0x02af, B:185:0x02b7, B:186:0x02ba, B:188:0x02be, B:189:0x02c7, B:190:0x028e, B:194:0x01f8, B:198:0x01e0, B:200:0x01e4, B:206:0x01bf, B:209:0x0148), top: B:3:0x0003, inners: #2, #3, #4 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final synchronized AMapLocationServer VX() throws Throwable {
        boolean z;
        boolean z2;
        boolean z3;
        boolean z4;
        boolean z5;
        String str;
        String str2;
        if (this.bDP.length() > 0) {
            this.bDP.delete(0, this.bDP.length());
        }
        if (this.e == null) {
            this.bDP.append("context is null");
            AMapLocationServer aMapLocationServer = new AMapLocationServer("");
            aMapLocationServer.setErrorCode(1);
            aMapLocationServer.aj(this.bDP.toString());
            return aMapLocationServer;
        }
        this.y++;
        if (this.y == 1) {
            VZ();
            if (this.bDv != null && this.e != null && this.bDJ) {
                this.bDv.a(this.bDJ);
            }
            if (this.e != null) {
                if (VY()) {
                    try {
                        aqh.f(this.bDH, "getColUpHist", new Object[0]);
                    } catch (Throwable unused) {
                    }
                }
                try {
                    if (We()) {
                        aqh.f(this.bDI, "getOffDlHist", new Object[0]);
                    } else if (this.bDI != null) {
                        aqh.f(this.bDI, "stopOff", new Object[0]);
                        this.bDW = false;
                    }
                } catch (Throwable unused2) {
                }
                if (TextUtils.isEmpty(this.z)) {
                    SharedPreferences sharedPreferences = this.e.getSharedPreferences("pref", 0);
                    if (this.e != null && sharedPreferences != null) {
                        if (sharedPreferences.contains("smac")) {
                            try {
                                str2 = new String(asw.b(sharedPreferences.getString("smac", null)), "UTF-8");
                            } catch (Throwable th) {
                                asj.b(th, "APS", "getSmac");
                                sharedPreferences.edit().remove("smac").commit();
                            }
                            if (!TextUtils.isEmpty(str2) && !str2.equals("00:00:00:00:00:00")) {
                                this.z = str2;
                            }
                        }
                        str2 = null;
                        if (!TextUtils.isEmpty(str2)) {
                            this.z = str2;
                        }
                    }
                }
            }
        }
        if (asf.b() - this.r < 800) {
            if ((asf.e(this.bDC) ? asf.a() - this.bDC.getTime() : 0L) <= ResumeUtils.dka) {
                z = true;
                if (!z && asf.e(this.bDC)) {
                    if (this.U && arz.b(this.bDC.getTime())) {
                        this.bDC.F(2);
                    }
                    return this.bDC;
                }
                this.bDw.a(this.u, false);
                l();
                this.s = asf.b();
                m();
                o();
                this.aw = cu(false);
                if (!TextUtils.isEmpty(this.aw)) {
                    if (!this.R) {
                        a(false, this.e);
                    }
                    for (int i = 4; i > 0 && this.b != 0; i--) {
                        SystemClock.sleep(500L);
                    }
                    if (this.b == 0) {
                        this.bDC = this.bDQ.Wf();
                        if (this.bDC != null) {
                            return this.bDC;
                        }
                    }
                    AMapLocationServer aMapLocationServer2 = new AMapLocationServer("");
                    aMapLocationServer2.setErrorCode(this.bDY);
                    aMapLocationServer2.aj(this.bDP.toString());
                    return aMapLocationServer2;
                }
                try {
                    if (We() && !this.bDW) {
                        aqh.f(this.bDI, "startOff", this.bDB, this.aw);
                        this.bDW = true;
                    }
                } catch (Throwable th2) {
                    asj.b(th2, "APS", "getLocation:isOffLineLoc");
                }
                this.bEm = a(this.bEm, false);
                ark Wk = !this.u ? this.bDw.Wk() : null;
                if ((Wk == null && this.bDN == null) || (this.bDN != null && this.bDN.b(Wk))) {
                    z2 = false;
                    if (this.r != 0 && asf.b() - this.r <= ServantControllerService.diH) {
                        z3 = false;
                        if (this.bDC != null) {
                            int size = this.i.size();
                            if (this.bDC.getAccuracy() > 299.0f && size > 5) {
                                z4 = true;
                                if (this.bDC != null || this.M == null || z4 || z2 || !this.U || !arz.b(this.bDC.getTime())) {
                                    z5 = false;
                                } else {
                                    aro.Ws();
                                    boolean a2 = aro.a(this.M, this.bEm.toString());
                                    if (a2) {
                                        z5 = a2;
                                    } else {
                                        z5 = a2;
                                        if (this.bDM != 0 && asf.b() - this.bDM < 3000) {
                                        }
                                    }
                                    if (asf.e(this.bDC)) {
                                        this.bDC.d("mem");
                                        this.bDC.F(2);
                                        return this.bDC;
                                    }
                                }
                                if (z5) {
                                    this.bDM = 0L;
                                } else {
                                    this.bDM = asf.b();
                                }
                                if (this.J != null || this.aw.equals(this.J)) {
                                    if (this.J == null) {
                                        this.bDL = asf.a();
                                        str = this.aw;
                                        this.J = str;
                                    } else {
                                        this.bDL = asf.a();
                                    }
                                } else if (asf.a() - this.bDL < 3000) {
                                    this.aw = this.J;
                                } else {
                                    this.bDL = asf.a();
                                    str = this.aw;
                                    this.J = str;
                                }
                                this.ax = this.aw + com.alipay.sdk.sys.a.b + this.T + com.alipay.sdk.sys.a.b + this.S;
                                AMapLocationServer a3 = (!this.U || z4 || z3) ? null : aro.Ws().a(this.ax, this.bEm, this.U);
                                if ((!z3 && !asf.e(a3)) || z4) {
                                    this.bDC = p(false, true);
                                    if (asf.e(this.bDC)) {
                                        this.bDC.d("new");
                                        this.M = this.bEm.toString();
                                        this.bDN = Wk;
                                        j();
                                    }
                                    aro.Ws().a(this.ax, this.bEm, this.bDC, this.e, true);
                                    arr.Wu().a(this.e, this.aw, this.bDC);
                                    if (!asf.e(this.bDC)) {
                                    }
                                    this.bEm.delete(0, this.bEm.length());
                                    return this.bDC;
                                }
                                if (z3) {
                                    this.bDC = p(false, true);
                                    if (asf.e(this.bDC)) {
                                        this.M = this.bEm.toString();
                                        this.bDN = Wk;
                                    }
                                    aro.Ws().a(this.ax, this.bEm, this.bDC, this.e, true);
                                    arr.Wu().a(this.e, this.aw, this.bDC);
                                    if (!asf.e(this.bDC)) {
                                        AMapLocationServer a4 = a(this.aw, this.bEm.toString(), this.bDB, this.e, cu(false));
                                        if (asf.e(a4)) {
                                            this.M = this.bEm.toString();
                                            AMapLocationServer aMapLocationServer3 = this.bDC;
                                            this.bDC = a4;
                                            this.bDC.F(8);
                                            this.bDC.aj("离线定位，在线定位失败原因:" + aMapLocationServer3.fU());
                                        }
                                    }
                                    this.bEm.delete(0, this.bEm.length());
                                    return this.bDC;
                                }
                                this.bDM = 0L;
                                a3.F(4);
                                this.bDC = a3;
                                b(a3.I(1));
                                j();
                                aro.Ws().a(this.ax, this.bEm, this.bDC, this.e, true);
                                arr.Wu().a(this.e, this.aw, this.bDC);
                                if (!asf.e(this.bDC)) {
                                }
                                this.bEm.delete(0, this.bEm.length());
                                return this.bDC;
                            }
                        }
                        z4 = false;
                        if (this.bDC != null) {
                        }
                        z5 = false;
                        if (z5) {
                        }
                        if (this.J != null) {
                        }
                        if (this.J == null) {
                        }
                    }
                    z3 = true;
                    if (this.bDC != null) {
                    }
                    z4 = false;
                    if (this.bDC != null) {
                    }
                    z5 = false;
                    if (z5) {
                    }
                    if (this.J != null) {
                    }
                    if (this.J == null) {
                    }
                }
                z2 = true;
                if (this.r != 0) {
                    z3 = false;
                    if (this.bDC != null) {
                    }
                    z4 = false;
                    if (this.bDC != null) {
                    }
                    z5 = false;
                    if (z5) {
                    }
                    if (this.J != null) {
                    }
                    if (this.J == null) {
                    }
                }
                z3 = true;
                if (this.bDC != null) {
                }
                z4 = false;
                if (this.bDC != null) {
                }
                z5 = false;
                if (z5) {
                }
                if (this.J != null) {
                }
                if (this.J == null) {
                }
            }
        }
        z = false;
        if (!z) {
        }
        this.bDw.a(this.u, false);
        l();
        this.s = asf.b();
        m();
        o();
        this.aw = cu(false);
        if (!TextUtils.isEmpty(this.aw)) {
        }
    }

    public final synchronized AMapLocationServer Wc() {
        AMapLocationServer a2;
        if (this.bDP.length() > 0) {
            this.bDP.delete(0, this.bDP.length());
        }
        if (TextUtils.isEmpty(this.aw)) {
            a2 = new AMapLocationServer("");
            a2.setErrorCode(this.bDY);
            a2.aj(this.bDP.toString());
        } else {
            if (!aro.Ws().b()) {
                aro.Ws().a(this.e, aro.Ws().a(this.ax, this.bEm, this.e));
            }
            a2 = aro.Ws().a(this.ax, this.bEm, this.U);
            if (asf.e(a2)) {
                this.bDM = 0L;
                a2.F(4);
                this.bDC = a2;
                b(a2.I(1));
                j();
                return a2;
            }
        }
        return a2;
    }

    public final AMapLocationServer a(AMapLocationServer aMapLocationServer, String... strArr) {
        arf.Wg().a(this.U);
        if (strArr == null || strArr.length == 0) {
            return arf.Wg().b(aMapLocationServer);
        }
        if (strArr[0].equals("shake")) {
            return arf.Wg().b(aMapLocationServer);
        }
        if (!strArr[0].equals("fusion")) {
            return aMapLocationServer;
        }
        arf.Wg();
        return arf.d(aMapLocationServer);
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x00a9 A[Catch: Throwable -> 0x00d9, TryCatch #1 {Throwable -> 0x00d9, blocks: (B:6:0x0008, B:8:0x0015, B:9:0x0022, B:10:0x0095, B:12:0x00a9, B:14:0x00b6, B:16:0x00c4, B:21:0x002a, B:23:0x0032, B:24:0x0040), top: B:5:0x0008 }] */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00d5 A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final a a(BluetoothDevice bluetoothDevice, int i, byte[] bArr) {
        long b2;
        int i2;
        int i3;
        String str;
        StringBuilder sb;
        String address;
        try {
            b2 = asf.b();
        } catch (Throwable th) {
            th = th;
        }
        try {
            String a2 = a(bArr);
            if (a2.length() == 16) {
                sb = new StringBuilder();
                sb.append(a2);
                sb.append("0000000000000000");
            } else {
                if (a2.length() != 12) {
                    byte[] bArr2 = new byte[16];
                    System.arraycopy(bArr, 9, bArr2, 0, 16);
                    String upperCase = (asf.b(bArr2).substring(0, 32)).toUpperCase(Locale.getDefault());
                    int i4 = ((bArr[25] & com.liulishuo.filedownloader.model.b.bAr) << 8) + (bArr[26] & com.liulishuo.filedownloader.model.b.bAr);
                    int i5 = ((bArr[27] & com.liulishuo.filedownloader.model.b.bAr) << 8) + (bArr[28] & com.liulishuo.filedownloader.model.b.bAr);
                    if (i5 != 11669 && i4 != 2080 && i4 != 1796 && bluetoothDevice != null) {
                        i2 = i4;
                        i3 = i5;
                        str = upperCase;
                        byte b3 = bArr[29];
                        address = bluetoothDevice.getAddress();
                        if (BluetoothAdapter.checkBluetoothAddress(address.toUpperCase(Locale.CHINA))) {
                            return null;
                        }
                        byte[] bArr3 = new byte[6];
                        int i6 = 0;
                        for (String str2 : address.split(":")) {
                            bArr3[i6] = (byte) Integer.parseInt(str2, 16);
                            i6++;
                        }
                        return new R(str, bluetoothDevice.getName(), bArr3, address, i2, i3, b3, i, b2);
                    }
                    return null;
                }
                sb = new StringBuilder();
                sb.append(a2);
                sb.append("00000000000000000000");
            }
            str = sb.toString();
            i2 = 0;
            i3 = 0;
            byte b32 = bArr[29];
            address = bluetoothDevice.getAddress();
            if (BluetoothAdapter.checkBluetoothAddress(address.toUpperCase(Locale.CHINA))) {
            }
        } catch (Throwable th2) {
            th = th2;
            asj.b(th, "APS", "createFromScanData");
            return null;
        }
    }

    public final synchronized void a(Context context) {
        c(context);
        b(true);
        asj.g = true;
        d(this.e);
        this.t = asf.b();
        if (!this.V) {
            k();
            this.V = true;
        }
        this.bDw.a();
        this.bDw.Wl();
        aro.Ws().a(this.e, (String) null);
        arr.Wu().a(this.e);
        Context context2 = this.e;
        try {
            if (context2.checkCallingOrSelfPermission("android.permission.WRITE_SECURE_SETTINGS") == 0) {
                this.bDJ = true;
            }
            if (context2.checkCallingOrSelfPermission("android.permission.BLUETOOTH_ADMIN") == 0 && context2.checkCallingOrSelfPermission("android.permission.BLUETOOTH") == 0) {
                this.bDK = true;
            }
        } catch (Throwable unused) {
        }
        try {
            if (asf.c() >= 18 && this.bDK) {
                this.bDS = BluetoothAdapter.getDefaultAdapter();
            }
        } catch (Throwable unused2) {
        }
    }

    public final synchronized void a(Context context, JSONObject jSONObject) {
        try {
        } catch (Throwable th) {
            asj.b(th, "APS", "initFirstLocateParam");
        }
        if (this.bEn) {
            return;
        }
        a(jSONObject);
        c(context);
        if (this.aw != null) {
            this.aw = null;
            this.ax = null;
            if (this.bEm != null) {
                this.bEm.delete(0, this.bEm.length());
            }
        }
        if (!this.u) {
            this.bDw.a(this.u, true);
        }
        this.bDR = this.bDB.optBoolean("isOnceLocationLatest", false);
        if (this.bDR) {
            if (!this.V) {
                k();
                this.V = true;
            }
            l();
        }
        m();
        if (this.i != null && this.i.isEmpty()) {
            x = asf.b();
            List<ScanResult> a2 = this.bDv.a();
            if (a2 != null) {
                this.i.addAll(a2);
                synchronized (this.c) {
                    if (this.bCd != null && this.bCd.isEmpty()) {
                        this.bCd.addAll(a2);
                    }
                }
            }
        }
        o();
        this.aw = cu(false);
        if (!TextUtils.isEmpty(this.aw)) {
            this.ax = this.aw + com.alipay.sdk.sys.a.b + this.T + com.alipay.sdk.sys.a.b + this.S;
            this.bEm = a(this.bEm, true);
        }
        this.bEn = true;
    }

    public final synchronized void a(AMapLocationServer aMapLocationServer) {
        if (asf.e(aMapLocationServer)) {
            aro.Ws().a(this.ax, this.bEm, aMapLocationServer, this.e, true);
        }
    }

    public final void a(JSONObject jSONObject) {
        boolean z;
        boolean z2;
        this.bDB = jSONObject;
        if (asf.f(this.bDB, "collwifiscan")) {
            try {
                String string = this.bDB.getString("collwifiscan");
                if (TextUtils.isEmpty(string)) {
                    asj.f = 20;
                } else {
                    asj.f = Integer.parseInt(string) / 1000;
                }
            } catch (Throwable th) {
                asj.b(th, "APS", "setExtra");
            }
        }
        try {
            z = asf.f(this.bDB, "reversegeo") ? this.bDB.getBoolean("reversegeo") : true;
            try {
                z2 = asf.f(this.bDB, "isOffset") ? this.bDB.getBoolean("isOffset") : true;
                try {
                    r6 = asf.f(this.bDB, "isLocationCacheEnable") ? this.bDB.getBoolean("isLocationCacheEnable") : true;
                    if (asf.f(this.bDB, "isWifiPassiveScan")) {
                        this.bEf = this.bDB.getBoolean("isWifiPassiveScan");
                    }
                    if (asf.f(this.bDB, "isMock")) {
                        this.ac = this.bDB.getBoolean("isMock");
                    }
                    if (z2 != this.T || z != this.S || r6 != this.U) {
                        Wd();
                    }
                    if (asf.c() < 18 && asf.c() > 3 && asf.f(this.bDB, "wifiactivescan")) {
                        try {
                            this.bEe = "1".equals(this.bDB.getString("wifiactivescan"));
                        } catch (Throwable th2) {
                            asj.b(th2, "APS", "updateWifi part1");
                        }
                    }
                } catch (Throwable unused) {
                }
            } catch (Throwable unused2) {
                z2 = true;
                this.T = z2;
                this.S = z;
                this.U = r6;
                this.u = asf.a(this.e);
            }
        } catch (Throwable unused3) {
            z = true;
        }
        this.T = z2;
        this.S = z;
        this.U = r6;
        this.u = asf.a(this.e);
    }

    public final synchronized void a(boolean z, Context context) {
        if (!this.R) {
            if (this.bDQ == null) {
                this.bDQ = new ConnectionServiceManager(context.getApplicationContext());
                this.bDQ.a(this.bEh);
            }
            try {
                if (this.bDQ != null) {
                    if (z) {
                        this.bDQ.c();
                    } else {
                        this.bDQ.b();
                    }
                }
                this.R = true;
            } catch (Throwable th) {
                asj.b(th, "APS", "bindService");
                this.R = true;
            }
        }
    }

    public final void b() {
        try {
            a(this.e, this.bDB);
            a(p(true, true));
        } catch (Throwable th) {
            asj.b(th, "APS", "doFusionLocation");
        }
    }

    public final synchronized void b(Context context) {
        try {
            if (bEi == -1 || d()) {
                bEi = 1;
                arz.a(context);
                bEl = arz.s();
                asf.a(context, bEl);
                bEk = asf.b();
                bEj = asf.b();
            }
        } catch (Throwable th) {
            asj.b(th, "APS", "initAuth");
        }
    }

    @SuppressLint({"NewApi"})
    public final synchronized void c() {
        AMapLocationServer.d = null;
        this.bEn = false;
        asj.g = false;
        v();
        this.bDH = null;
        this.M = null;
        j();
        if (this.bDQ != null) {
            this.bDQ.a();
            this.bDQ = null;
            this.R = false;
            this.b = -1;
        }
        Wa();
        try {
            arq.Wt().a(this.e, 1);
        } catch (Throwable th) {
            asj.b(th, "APS", "destroy part");
        }
        arf.Wg().b();
        asf.g();
        try {
            try {
                if (this.e != null && this.bDz != null) {
                    this.e.unregisterReceiver(this.bDz);
                }
            } finally {
                this.bDz = null;
            }
        } catch (Throwable th2) {
            asj.b(th2, "APS", "destroy");
        }
        this.V = false;
        if (this.bDw != null) {
            this.bDw.i();
        }
        arr.Wu().b();
        a("stopOff");
        a("destroy");
        this.bDW = false;
        this.bDL = 0L;
        p();
        if (this.i != null) {
            this.i.clear();
        }
        this.bDC = null;
        this.e = null;
        if (this.bEc != null) {
            this.bEc.clear();
            this.bEc = null;
        }
        this.bDH = null;
        this.bDI = null;
        this.bEm = null;
        this.bEa = null;
        this.bEb = null;
        i();
        this.bDS = null;
    }

    /* JADX WARN: Removed duplicated region for block: B:11:0x0021 A[Catch: all -> 0x00b2, TRY_LEAVE, TryCatch #0 {, blocks: (B:3:0x0001, B:6:0x0005, B:8:0x0009, B:9:0x0019, B:11:0x0021, B:17:0x0039, B:18:0x003f, B:20:0x0046, B:21:0x0062, B:23:0x0083, B:32:0x0011), top: B:2:0x0001, inners: #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:15:0x0038  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final synchronized AMapLocationServer cv(boolean z) {
        ark arkVar;
        AMapLocationServer aMapLocationServer;
        b(z);
        try {
        } catch (Throwable th) {
            asj.b(th, "APS", "doFirstNetLocate");
        }
        if (!this.u) {
            arkVar = this.bDw.Wk();
            if (TextUtils.isEmpty(this.aw)) {
                try {
                    aMapLocationServer = p(false, z);
                } catch (Throwable unused) {
                    aMapLocationServer = null;
                }
                if (asf.e(aMapLocationServer)) {
                    aMapLocationServer.d("new");
                    this.M = this.bEm.toString();
                    this.bDN = arkVar;
                    this.bDC = aMapLocationServer;
                    b(aMapLocationServer.I(1));
                    j();
                } else {
                    String sb = this.bEm.toString();
                    d(this.e);
                    AMapLocationServer a2 = a(this.aw, sb, this.bDB, this.e, cu(false));
                    if (!asf.e(a2)) {
                        return aMapLocationServer;
                    }
                    this.M = sb;
                    a2.d("file");
                    a2.F(8);
                    a2.aj("离线定位结果，在线定位失败原因:" + aMapLocationServer.fU());
                    this.bDC = a2;
                    b(a2.I(1));
                    aMapLocationServer = a2;
                }
            } else {
                aMapLocationServer = new AMapLocationServer("");
                aMapLocationServer.setErrorCode(this.bDY);
                aMapLocationServer.aj(this.bDP.toString());
            }
            return aMapLocationServer;
        }
        arkVar = null;
        if (TextUtils.isEmpty(this.aw)) {
        }
        return aMapLocationServer;
    }

    public final boolean d() {
        try {
        } catch (Throwable th) {
            asj.b(th, "APS", "isConfigNeedUpdate");
        }
        if (this.e == null) {
            return false;
        }
        if (asf.b() - bEj >= arz.WC()) {
            bEj = asf.b();
            if (asf.bY(this.e) > bEl) {
                return true;
            }
        }
        return asf.b() - bEk >= ((long) arz.WD());
    }

    public final AMapLocationServer f(double d, double d2) {
        try {
            String a2 = this.bDO.a(("output=json&radius=1000&extensions=all&location=" + d2 + "," + d).getBytes("UTF-8"), this.e, "http://restapi.amap.com/v3/geocode/regeo", true);
            arx arxVar = new Parser();
            if (!a2.contains("\"status\":\"1\"")) {
                return null;
            }
            AMapLocationServer ei = arxVar.ei(a2);
            ei.setLatitude(d);
            ei.setLongitude(d2);
            return ei;
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:42:0x0095  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0099  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void f() {
        boolean z;
        int i = 0;
        if (arz.t()) {
            Context context = this.e;
            try {
                if (this.bDH == null && !this.ad) {
                    ast P = asj.P("Collection", com.daasuu.ei.a.VERSION_NAME);
                    this.ad = asc.b(context, P);
                    if (this.ad) {
                        try {
                            this.bDH = aqb.a(context, P, this.X, null, new Class[]{Context.class}, new Object[]{context});
                        } catch (Throwable unused) {
                        }
                        asc.a(context, "Collertor", this.bDH == null ? 0 : 1);
                    } else {
                        this.ad = true;
                    }
                }
            } catch (Throwable th) {
                asj.b(th, "APS", "initCollection");
            }
        }
        if (!this.d || !arz.t() || s() || !VY()) {
            return;
        }
        if (!arz.t()) {
            v();
            return;
        }
        if (asf.f(this.bDB, "coll")) {
            try {
                z = !this.bDB.getString("coll").equals("0");
            } catch (Throwable th2) {
                asj.b(th2, "APS", "start3rdCM");
            }
            if (z) {
                v();
                return;
            }
            if (s()) {
                return;
            }
            try {
                VZ();
                try {
                    aqh.f(this.bDH, "start", new Object[0]);
                    i = 1;
                } catch (Throwable unused2) {
                }
                if (this.e == null) {
                    return;
                }
                this.bDX = true;
                asc.c(this.e, "Collertor", i);
                return;
            } catch (Throwable th3) {
                asj.b(th3, "APS", "start3rdCM");
                return;
            }
        }
        z = true;
        if (z) {
        }
    }
}
