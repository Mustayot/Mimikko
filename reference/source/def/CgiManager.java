/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.arl
 * 原始类名 : CgiManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/arl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.content.Context;
import android.telephony.CellIdentityCdma;
import android.telephony.CellIdentityGsm;
import android.telephony.CellIdentityLte;
import android.telephony.CellIdentityWcdma;
import android.telephony.CellInfo;
import android.telephony.CellInfoCdma;
import android.telephony.CellInfoGsm;
import android.telephony.CellInfoLte;
import android.telephony.CellInfoWcdma;
import android.telephony.CellLocation;
import android.telephony.NeighboringCellInfo;
import android.telephony.TelephonyManager;
import android.telephony.cdma.CdmaCellLocation;
import android.telephony.gsm.GsmCellLocation;
import android.text.TextUtils;
import com.mimikko.servant.utils.ResumeUtils;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;

/* compiled from: CgiManager.java */
@SuppressLint({"NewApi"})
/* loaded from: classes3.dex */
public final class CgiManager {
    private Context a;
    private TelephonyManager bEN;
    private arj bEO;
    private volatile CellLocation bEP;
    private Object i;
    private int b = 0;
    private ArrayList<ark> c = new ArrayList<>();
    private String d = null;
    private ArrayList<ark> e = new ArrayList<>();
    private int f = -113;
    private long j = 0;
    private int l = 0;
    private volatile boolean m = false;
    private String n = null;

    public arl(Context context) {
        this.bEN = null;
        this.bEO = null;
        this.a = context;
        if (this.bEN == null) {
            this.bEN = (TelephonyManager) asf.w(this.a, "phone");
        }
        this.bEO = new CellAgeEstimator();
    }

    @SuppressLint({"NewApi"})
    private CellLocation Wn() {
        TelephonyManager telephonyManager = this.bEN;
        CellLocation cellLocation = null;
        if (telephonyManager == null) {
            return null;
        }
        CellLocation Wl = Wl();
        if (asf.c() >= 18) {
            try {
                cellLocation = ae(telephonyManager.getAllCellInfo());
            } catch (SecurityException e) {
                this.n = e.getMessage();
            }
        }
        if (a(Wl)) {
            return Wl;
        }
        if (cellLocation != null) {
            return cellLocation;
        }
        CellLocation h = h(telephonyManager, "getCellLocationExt", 1);
        if (h != null) {
            return h;
        }
        CellLocation h2 = h(telephonyManager, "getCellLocationGemini", 1);
        if (h2 != null) {
        }
        return h2;
    }

    private CellLocation Wo() {
        Object obj = this.i;
        CellLocation cellLocation = null;
        if (obj == null) {
            return null;
        }
        try {
            Class<?> Wp = Wp();
            if (Wp.isInstance(obj)) {
                Object cast = Wp.cast(obj);
                CellLocation h = h(cast, "getCellLocation", new Object[0]);
                if (h != null) {
                    return h;
                }
                try {
                    CellLocation h2 = h(cast, "getCellLocation", 1);
                    if (h2 != null) {
                        return h2;
                    }
                    try {
                        h = h(cast, "getCellLocationGemini", 1);
                        if (h != null) {
                            return h;
                        }
                        cellLocation = h(cast, "getAllCellInfo", 1);
                        if (cellLocation != null) {
                            return cellLocation;
                        }
                    } catch (Throwable th) {
                        th = th;
                        cellLocation = h2;
                        asj.b(th, "CgiManager", "getSim2Cgi");
                        return cellLocation;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    cellLocation = h;
                }
            }
        } catch (Throwable th3) {
            th = th3;
        }
        return cellLocation;
    }

    private Class<?> Wp() {
        String str;
        ClassLoader systemClassLoader = ClassLoader.getSystemClassLoader();
        switch (this.l) {
            case 0:
                str = "android.telephony.TelephonyManager";
                break;
            case 1:
                str = "android.telephony.MSimTelephonyManager";
                break;
            case 2:
                str = "android.telephony.TelephonyManager2";
                break;
            default:
                str = null;
                break;
        }
        try {
            return systemClassLoader.loadClass(str);
        } catch (Throwable th) {
            asj.b(th, "CgiManager", "getSim2TmClass");
            return null;
        }
    }

    @SuppressLint({"NewApi"})
    private ark a(CellInfoCdma cellInfoCdma, boolean z) {
        CellIdentityCdma cellIdentity = cellInfoCdma.getCellIdentity();
        ark arkVar = new Cgi(2, z);
        String[] a = asf.a(this.bEN);
        try {
            arkVar.a = Integer.parseInt(a[0]);
            arkVar.b = Integer.parseInt(a[1]);
        } catch (Exception unused) {
        }
        arkVar.g = cellIdentity.getSystemId();
        arkVar.h = cellIdentity.getNetworkId();
        arkVar.i = cellIdentity.getBasestationId();
        arkVar.e = cellIdentity.getLatitude();
        arkVar.f = cellIdentity.getLongitude();
        arkVar.j = cellInfoCdma.getCellSignalStrength().getCdmaDbm();
        return arkVar;
    }

    private ark a(NeighboringCellInfo neighboringCellInfo) {
        try {
            ark arkVar = new Cgi(1, false);
            String[] a = asf.a(this.bEN);
            arkVar.a = Integer.parseInt(a[0]);
            arkVar.b = Integer.parseInt(a[1]);
            arkVar.c = aqh.g(neighboringCellInfo, "getLac", new Object[0]);
            arkVar.d = neighboringCellInfo.getCid();
            arkVar.j = asf.a(neighboringCellInfo.getRssi());
            return arkVar;
        } catch (Throwable th) {
            asj.b(th, "CgiManager", "getGsm");
            return null;
        }
    }

    private void a(CellLocation cellLocation, String[] strArr, boolean z) {
        List<NeighboringCellInfo> neighboringCellInfo;
        ark a;
        if (cellLocation == null || this.bEN == null) {
            return;
        }
        this.c.clear();
        if (a(cellLocation)) {
            this.b = 1;
            ArrayList<ark> arrayList = this.c;
            GsmCellLocation gsmCellLocation = (GsmCellLocation) cellLocation;
            ark arkVar = new Cgi(1, true);
            String[] a2 = asf.a(this.bEN);
            arkVar.a = Integer.parseInt(a2[0]);
            arkVar.b = Integer.parseInt(a2[1]);
            arkVar.c = gsmCellLocation.getLac();
            arkVar.d = gsmCellLocation.getCid();
            arkVar.j = this.f;
            arrayList.add(arkVar);
            if (z || (neighboringCellInfo = this.bEN.getNeighboringCellInfo()) == null || neighboringCellInfo.isEmpty()) {
                return;
            }
            for (NeighboringCellInfo neighboringCellInfo2 : neighboringCellInfo) {
                if (neighboringCellInfo2 != null && a(neighboringCellInfo2.getLac(), neighboringCellInfo2.getCid()) && (a = a(neighboringCellInfo2)) != null && !this.c.contains(a)) {
                    this.c.add(a);
                }
            }
        }
    }

    private static boolean a(int i) {
        return (i == -1 || i == 0 || i > 65535) ? false : true;
    }

    private static boolean a(int i, int i2) {
        return (i == -1 || i == 0 || i > 65535 || i2 == -1 || i2 == 0 || i2 == 65535 || i2 >= 268435455) ? false : true;
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x002d, code lost:
    
        if (def.aqh.g(r5, "getBaseStationId", new java.lang.Object[0]) < 0) goto L14;
     */
    /* JADX WARN: Removed duplicated region for block: B:8:0x0051  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean a(CellLocation cellLocation) {
        String str;
        String str2;
        if (cellLocation == null) {
            return false;
        }
        boolean z = true;
        boolean z2 = this.m;
        Context context = this.a;
        switch (asf.a(z2, cellLocation)) {
            case 1:
                try {
                    GsmCellLocation gsmCellLocation = (GsmCellLocation) cellLocation;
                    z = a(gsmCellLocation.getLac(), gsmCellLocation.getCid());
                } catch (Throwable th) {
                    th = th;
                    str = "CgiManager";
                    str2 = "cgiUseful Cgi.iGsmT";
                    asj.b(th, str, str2);
                    if (!z) {
                    }
                    return z;
                }
                break;
            case 2:
                try {
                    if (aqh.g(cellLocation, "getSystemId", new Object[0]) > 0 && aqh.g(cellLocation, "getNetworkId", new Object[0]) >= 0) {
                        break;
                    }
                    z = false;
                } catch (Throwable th2) {
                    th = th2;
                    str = "CgiManager";
                    str2 = "cgiUseful Cgi.iCdmaT";
                    asj.b(th, str, str2);
                    if (!z) {
                    }
                    return z;
                }
                break;
        }
        if (!z) {
            this.b = 0;
        }
        return z;
    }

    /* JADX WARN: Removed duplicated region for block: B:111:0x01e7 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:113:0x01e8 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:21:0x0056  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0058 A[Catch: Throwable -> 0x0197, TRY_LEAVE, TryCatch #3 {Throwable -> 0x0197, blocks: (B:14:0x002b, B:16:0x0036, B:24:0x0058, B:31:0x003f, B:33:0x0045, B:35:0x004b, B:38:0x006e, B:40:0x0072, B:47:0x0096, B:54:0x007b, B:56:0x0085, B:59:0x00d3, B:61:0x00d7, B:68:0x00fb, B:76:0x00e0, B:78:0x00ea, B:81:0x0137, B:83:0x013b, B:90:0x015e, B:92:0x0144, B:94:0x014e), top: B:13:0x002b }] */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0094  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x0096 A[Catch: Throwable -> 0x0197, TRY_LEAVE, TryCatch #3 {Throwable -> 0x0197, blocks: (B:14:0x002b, B:16:0x0036, B:24:0x0058, B:31:0x003f, B:33:0x0045, B:35:0x004b, B:38:0x006e, B:40:0x0072, B:47:0x0096, B:54:0x007b, B:56:0x0085, B:59:0x00d3, B:61:0x00d7, B:68:0x00fb, B:76:0x00e0, B:78:0x00ea, B:81:0x0137, B:83:0x013b, B:90:0x015e, B:92:0x0144, B:94:0x014e), top: B:13:0x002b }] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x00f9  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x00fb A[Catch: Throwable -> 0x0197, TRY_LEAVE, TryCatch #3 {Throwable -> 0x0197, blocks: (B:14:0x002b, B:16:0x0036, B:24:0x0058, B:31:0x003f, B:33:0x0045, B:35:0x004b, B:38:0x006e, B:40:0x0072, B:47:0x0096, B:54:0x007b, B:56:0x0085, B:59:0x00d3, B:61:0x00d7, B:68:0x00fb, B:76:0x00e0, B:78:0x00ea, B:81:0x0137, B:83:0x013b, B:90:0x015e, B:92:0x0144, B:94:0x014e), top: B:13:0x002b }] */
    /* JADX WARN: Removed duplicated region for block: B:88:0x015d  */
    /* JADX WARN: Removed duplicated region for block: B:90:0x015e A[Catch: Throwable -> 0x0197, TRY_LEAVE, TryCatch #3 {Throwable -> 0x0197, blocks: (B:14:0x002b, B:16:0x0036, B:24:0x0058, B:31:0x003f, B:33:0x0045, B:35:0x004b, B:38:0x006e, B:40:0x0072, B:47:0x0096, B:54:0x007b, B:56:0x0085, B:59:0x00d3, B:61:0x00d7, B:68:0x00fb, B:76:0x00e0, B:78:0x00ea, B:81:0x0137, B:83:0x013b, B:90:0x015e, B:92:0x0144, B:94:0x014e), top: B:13:0x002b }] */
    @SuppressLint({"NewApi"})
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private CellLocation ae(List<CellInfo> list) {
        ark arkVar;
        GsmCellLocation gsmCellLocation;
        CdmaCellLocation cdmaCellLocation;
        boolean z;
        ark arkVar2;
        boolean z2;
        boolean z3;
        boolean z4;
        if (list == null || list.isEmpty()) {
            return null;
        }
        ArrayList<ark> arrayList = this.e;
        arj arjVar = this.bEO;
        int size = list.size();
        if (size != 0) {
            if (arrayList != null) {
                arrayList.clear();
            }
            arkVar = null;
            for (int i = 0; i < size; i++) {
                CellInfo cellInfo = list.get(i);
                if (cellInfo != null) {
                    try {
                        boolean isRegistered = cellInfo.isRegistered();
                        if (cellInfo instanceof CellInfoCdma) {
                            CellInfoCdma cellInfoCdma = (CellInfoCdma) cellInfo;
                            CellIdentityCdma cellIdentity = cellInfoCdma.getCellIdentity();
                            if (cellIdentity != null && cellIdentity.getSystemId() > 0 && cellIdentity.getNetworkId() >= 0 && cellIdentity.getBasestationId() >= 0) {
                                z4 = true;
                                if (!z4) {
                                    ark a = a(cellInfoCdma, isRegistered);
                                    try {
                                        a.l = (short) Math.min(65535L, arjVar.a(a));
                                        arrayList.add(a);
                                    } catch (Throwable unused) {
                                    }
                                    arkVar = a;
                                }
                            }
                            z4 = false;
                            if (!z4) {
                            }
                        } else if (cellInfo instanceof CellInfoGsm) {
                            CellInfoGsm cellInfoGsm = (CellInfoGsm) cellInfo;
                            CellIdentityGsm cellIdentity2 = cellInfoGsm.getCellIdentity();
                            if (cellIdentity2 != null && a(cellIdentity2.getLac()) && b(cellIdentity2.getCid())) {
                                z3 = true;
                                if (!z3) {
                                    CellIdentityGsm cellIdentity3 = cellInfoGsm.getCellIdentity();
                                    ark arkVar3 = new Cgi(1, isRegistered);
                                    arkVar3.a = cellIdentity3.getMcc();
                                    arkVar3.b = cellIdentity3.getMnc();
                                    arkVar3.c = cellIdentity3.getLac();
                                    arkVar3.d = cellIdentity3.getCid();
                                    arkVar3.j = cellInfoGsm.getCellSignalStrength().getDbm();
                                    try {
                                        arkVar3.l = (short) Math.min(65535L, arjVar.a(arkVar3));
                                        arrayList.add(arkVar3);
                                    } catch (Throwable unused2) {
                                    }
                                    arkVar = arkVar3;
                                }
                            }
                            z3 = false;
                            if (!z3) {
                            }
                        } else {
                            if (cellInfo instanceof CellInfoWcdma) {
                                CellInfoWcdma cellInfoWcdma = (CellInfoWcdma) cellInfo;
                                CellIdentityWcdma cellIdentity4 = cellInfoWcdma.getCellIdentity();
                                if (cellIdentity4 != null && a(cellIdentity4.getLac()) && b(cellIdentity4.getCid())) {
                                    z2 = true;
                                    if (!z2) {
                                        CellIdentityWcdma cellIdentity5 = cellInfoWcdma.getCellIdentity();
                                        arkVar2 = new Cgi(4, isRegistered);
                                        arkVar2.a = cellIdentity5.getMcc();
                                        arkVar2.b = cellIdentity5.getMnc();
                                        arkVar2.c = cellIdentity5.getLac();
                                        arkVar2.d = cellIdentity5.getCid();
                                        arkVar2.j = cellInfoWcdma.getCellSignalStrength().getDbm();
                                        try {
                                            arkVar2.l = (short) Math.min(65535L, arjVar.a(arkVar2));
                                        } catch (Throwable unused3) {
                                        }
                                    }
                                }
                                z2 = false;
                                if (!z2) {
                                }
                            } else if (cellInfo instanceof CellInfoLte) {
                                CellInfoLte cellInfoLte = (CellInfoLte) cellInfo;
                                CellIdentityLte cellIdentity6 = cellInfoLte.getCellIdentity();
                                if (cellIdentity6 != null && a(cellIdentity6.getTac()) && b(cellIdentity6.getCi())) {
                                    z = true;
                                    if (!z) {
                                        CellIdentityLte cellIdentity7 = cellInfoLte.getCellIdentity();
                                        arkVar2 = new Cgi(3, isRegistered);
                                        arkVar2.a = cellIdentity7.getMcc();
                                        arkVar2.b = cellIdentity7.getMnc();
                                        arkVar2.c = cellIdentity7.getTac();
                                        arkVar2.d = cellIdentity7.getCi();
                                        arkVar2.j = cellInfoLte.getCellSignalStrength().getDbm();
                                        arkVar2.l = (short) Math.min(65535L, arjVar.a(arkVar2));
                                    }
                                }
                                z = false;
                                if (!z) {
                                }
                            }
                            arrayList.add(arkVar2);
                            arkVar = arkVar2;
                        }
                    } catch (Throwable unused4) {
                    }
                }
            }
        } else {
            arkVar = null;
        }
        if (arrayList == null || arrayList.size() <= 0) {
            gsmCellLocation = null;
        } else {
            this.b |= 4;
            arjVar.r(arrayList);
            ark arkVar4 = arrayList.get(arrayList.size() - 1);
            if (arkVar4 != null && arkVar4.k == 2) {
                CdmaCellLocation cdmaCellLocation2 = new CdmaCellLocation();
                cdmaCellLocation2.setCellLocationData(arkVar4.i, arkVar4.e, arkVar4.f, arkVar4.g, arkVar4.h);
                cdmaCellLocation = cdmaCellLocation2;
                gsmCellLocation = null;
                return cdmaCellLocation != null ? gsmCellLocation : cdmaCellLocation;
            }
            gsmCellLocation = new GsmCellLocation();
            gsmCellLocation.setLacAndCid(arkVar.c, arkVar.d);
        }
        cdmaCellLocation = null;
        if (cdmaCellLocation != null) {
        }
    }

    private static boolean b(int i) {
        return (i == -1 || i == 0 || i == 65535 || i >= 268435455) ? false : true;
    }

    private CellLocation h(Object obj, String str, Object... objArr) {
        CellLocation cellLocation;
        if (obj == null) {
            return null;
        }
        try {
            Object f = aqh.f(obj, str, objArr);
            cellLocation = f != null ? (CellLocation) f : null;
        } catch (Throwable unused) {
        }
        if (a(cellLocation)) {
            return cellLocation;
        }
        return null;
    }

    private int q() {
        try {
            Class.forName("android.telephony.MSimTelephonyManager");
            this.l = 1;
        } catch (Throwable unused) {
        }
        if (this.l == 0) {
            try {
                Class.forName("android.telephony.TelephonyManager2");
                this.l = 2;
            } catch (Throwable unused2) {
            }
        }
        return this.l;
    }

    /* JADX WARN: Code restructure failed: missing block: B:57:0x007b, code lost:
    
        if (r7 == false) goto L38;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private synchronized void q(boolean z, boolean z2) {
        boolean z3;
        this.m = z;
        if (!this.m && this.bEN != null) {
            CellLocation Wn = Wn();
            if (!a(Wn)) {
                Wn = Wo();
            }
            if (a(Wn)) {
                this.bEP = Wn;
            }
        }
        if (a(this.bEP)) {
            String[] a = asf.a(this.bEN);
            boolean z4 = this.m;
            CellLocation cellLocation = this.bEP;
            Context context = this.a;
            switch (asf.a(z4, cellLocation)) {
                case 1:
                    a(this.bEP, a, z2);
                    break;
                case 2:
                    CellLocation cellLocation2 = this.bEP;
                    if (cellLocation2 != null) {
                        this.c.clear();
                        if (asf.c() >= 5) {
                            try {
                                if (this.i != null) {
                                    try {
                                        Field declaredField = cellLocation2.getClass().getDeclaredField("mGsmCellLoc");
                                        if (!declaredField.isAccessible()) {
                                            declaredField.setAccessible(true);
                                        }
                                        GsmCellLocation gsmCellLocation = (GsmCellLocation) declaredField.get(cellLocation2);
                                        if (gsmCellLocation != null && a(gsmCellLocation)) {
                                            a(gsmCellLocation, a, z2);
                                            z3 = true;
                                            break;
                                        }
                                    } catch (Throwable unused) {
                                    }
                                    z3 = false;
                                    break;
                                }
                                if (!a(cellLocation2)) {
                                    break;
                                } else {
                                    this.b = 2;
                                    ark arkVar = new Cgi(2, true);
                                    arkVar.a = Integer.parseInt(a[0]);
                                    arkVar.b = Integer.parseInt(a[1]);
                                    arkVar.g = aqh.g(cellLocation2, "getSystemId", new Object[0]);
                                    arkVar.h = aqh.g(cellLocation2, "getNetworkId", new Object[0]);
                                    arkVar.i = aqh.g(cellLocation2, "getBaseStationId", new Object[0]);
                                    arkVar.j = this.f;
                                    arkVar.e = aqh.g(cellLocation2, "getBaseStationLatitude", new Object[0]);
                                    arkVar.f = aqh.g(cellLocation2, "getBaseStationLongitude", new Object[0]);
                                    if (arkVar.e < 0 || arkVar.f < 0 || arkVar.e == Integer.MAX_VALUE || arkVar.f == Integer.MAX_VALUE || (arkVar.e == arkVar.f && arkVar.e > 0)) {
                                        arkVar.e = 0;
                                        arkVar.f = 0;
                                    }
                                    if (!this.c.contains(arkVar)) {
                                        this.c.add(arkVar);
                                        break;
                                    }
                                }
                            } catch (Throwable th) {
                                asj.b(th, "CgiManager", "hdlCdmaLocChange");
                                break;
                            }
                        }
                    }
                    break;
            }
        }
        if (this.bEN != null) {
            this.d = this.bEN.getNetworkOperator();
            if (!TextUtils.isEmpty(this.d)) {
                this.b |= 8;
            }
        }
    }

    public final ark Wk() {
        ArrayList<ark> arrayList = this.c;
        if (arrayList.size() > 0) {
            return arrayList.get(0);
        }
        return null;
    }

    public final CellLocation Wl() {
        if (this.bEN != null) {
            try {
                CellLocation cellLocation = this.bEN.getCellLocation();
                this.n = null;
                if (a(cellLocation)) {
                    this.bEP = cellLocation;
                    return cellLocation;
                }
            } catch (SecurityException e) {
                this.n = e.getMessage();
            } catch (Throwable th) {
                this.n = null;
                asj.b(th, "CgiManager", "getCellLocation");
            }
        }
        return null;
    }

    public final TelephonyManager Wm() {
        return this.bEN;
    }

    public final ArrayList<ark> Wq() {
        return this.e;
    }

    public final void a() {
        Context context;
        String str;
        if (this.bEN == null) {
            return;
        }
        try {
            boolean z = this.m;
            CellLocation cellLocation = this.bEN.getCellLocation();
            Context context2 = this.a;
            this.b = asf.a(z, cellLocation);
        } catch (SecurityException e) {
            this.n = e.getMessage();
        } catch (Throwable th) {
            this.n = null;
            asj.b(th, "CgiManager", "CgiManager");
            this.b = 0;
        }
        try {
            this.l = q();
            switch (this.l) {
                case 1:
                    context = this.a;
                    str = "phone_msim";
                    break;
                case 2:
                    context = this.a;
                    str = "phone2";
                    break;
                default:
                    this.i = asf.w(this.a, "phone2");
                    return;
            }
            this.i = asf.w(context, str);
        } catch (Throwable unused) {
        }
    }

    public final void a(boolean z, boolean z2) {
        boolean z3 = false;
        if (!z) {
            try {
                if (asf.b() - this.j >= ResumeUtils.dka) {
                    z3 = true;
                }
            } catch (SecurityException e) {
                this.n = e.getMessage();
                return;
            } catch (Throwable th) {
                asj.b(th, "CgiManager", com.alipay.sdk.widget.j.l);
                return;
            }
        }
        if (z3) {
            q(z, z2);
            this.j = asf.b();
        }
    }

    public final ArrayList<ark> b() {
        return this.c;
    }

    public final int d() {
        return this.b;
    }

    public final int e() {
        return this.b & 3;
    }

    public final void h() {
        this.n = null;
        this.bEP = null;
        this.b = 0;
        this.c.clear();
    }

    public final void i() {
        this.bEO.a();
        this.c.clear();
        this.f = -113;
        this.j = 0L;
        this.bEN = null;
        this.i = null;
    }

    public final void j() {
        switch (this.b) {
            case 1:
                if (this.c.isEmpty()) {
                    this.b = 0;
                    break;
                }
                break;
            case 2:
                if (this.c.isEmpty()) {
                    this.b = 0;
                    break;
                }
                break;
        }
    }

    public final String k() {
        return this.n;
    }

    public final String l() {
        return this.d;
    }
}
