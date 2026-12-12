/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ash
 * 原始类名 : AMapLocationManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ash.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.ServiceConnection;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import android.support.v4.view.PointerIconCompat;
import android.text.TextUtils;
import com.amap.api.fence.GeoFence;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.location.APSService;
import com.amap.api.location.DPoint;
import com.autonavi.aps.amapapi.model.AMapLocationServer;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.UserCardPresenter;
import com.mimikko.servant.utils.ResumeUtils;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedList;
import org.json.JSONArray;
import org.json.JSONObject;

/* compiled from: AMapLocationManager.java */
/* loaded from: classes3.dex */
public class AMapLocationManager implements com.amap.api.location.d {
    private d bFA;
    asn bFB;
    private ask bFD;
    private aso bFE;
    private Messenger bFG;
    private Intent bFH;
    private b bFL;
    private volatile arh bFM;
    private volatile asm bFP;
    private a bFW;
    AMapLocationClientOption bFz;
    private Context j;
    private int h = 0;
    private boolean i = false;
    private boolean l = false;
    private boolean m = false;
    private ArrayList<com.amap.api.location.b> bFC = new ArrayList<>();
    private boolean p = true;
    private boolean q = true;
    Messenger bFF = null;
    private int u = 0;
    boolean d = false;
    private long v = 0;
    private AMapLocation bFI = null;
    private long x = 0;
    private long y = 0;
    private JSONArray bFJ = null;
    private int A = 0;
    private boolean bFK = true;
    int e = com.android.launcher3.bb.Iu;
    int f = 80;
    private volatile boolean E = false;
    private volatile float bFN = 0.0f;
    private volatile double bFO = 0.0d;
    private AMapLocationClientOption.AMapLocationMode bFQ = AMapLocationClientOption.AMapLocationMode.Hight_Accuracy;
    private Object bFR = new Object();
    private String K = null;
    private ServiceConnection bFS = new ServiceConnection() { // from class: def.ash.1
        @Override // android.content.ServiceConnection
        public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                ash.this.bFF = new Messenger(iBinder);
                ash.this.l = true;
            } catch (Throwable th) {
                asj.b(th, "AMapLocationManager", "onServiceConnected");
            }
        }

        @Override // android.content.ServiceConnection
        public final void onServiceDisconnected(ComponentName componentName) {
            ash.this.bFF = null;
            ash.this.l = false;
        }
    };
    private boolean bFk = false;
    private LinkedList<c> bFT = new LinkedList<>();
    private LinkedList<c> bFU = new LinkedList<>();
    private int P = 0;
    private AMapLocation bFV = null;
    private String R = null;
    AMapLocation bFX = null;
    private String T = null;

    /* compiled from: AMapLocationManager.java */
    public class R extends Handler {
        public a(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            String str;
            String str2;
            super.handleMessage(message);
            switch (message.what) {
                case 1002:
                    try {
                        ash.a(ash.this, (com.amap.api.location.b) message.obj);
                        return;
                    } catch (Throwable th) {
                        th = th;
                        str = "AMapLocationManage$MHandlerr";
                        str2 = "handleMessage SET_LISTENER";
                        break;
                    }
                case 1003:
                    try {
                        ash.this.i();
                        return;
                    } catch (Throwable th2) {
                        th = th2;
                        str = "AMapLocationManager$MHandler";
                        str2 = "handleMessage START_LOCATION";
                        break;
                    }
                case 1004:
                    try {
                        ash.this.j();
                        return;
                    } catch (Throwable th3) {
                        th = th3;
                        str = "AMapLocationManager$MHandler";
                        str2 = "handleMessage STOP_LOCATION";
                        break;
                    }
                case com.mimikko.mimikkoui.task.f.cPc /* 1005 */:
                    try {
                        ash.b(ash.this, (com.amap.api.location.b) message.obj);
                        return;
                    } catch (Throwable th4) {
                        th = th4;
                        str = "AMapLocationManager$MHandler";
                        str2 = "handleMessage REMOVE_LISTENER";
                        break;
                    }
                case 1006:
                    try {
                        ash.a(ash.this, (GeoFence) message.obj);
                        return;
                    } catch (Throwable th5) {
                        th = th5;
                        str = "AMapLocationManager$MHandler";
                        str2 = "handleMessage ADD_GEOFENCE";
                        break;
                    }
                case 1007:
                    try {
                        ash.a(ash.this, (PendingIntent) message.obj);
                        return;
                    } catch (Throwable th6) {
                        th = th6;
                        str = "AMapLocationManager$MHandler";
                        str2 = "handleMessage REMOVE_GEOFENCE";
                        break;
                    }
                case PointerIconCompat.TYPE_TEXT /* 1008 */:
                    try {
                        ash.i(ash.this);
                        return;
                    } catch (Throwable th7) {
                        th = th7;
                        str = "AMapLocationManager$ActionHandler";
                        str2 = "handleMessage START_SOCKET";
                        break;
                    }
                case PointerIconCompat.TYPE_VERTICAL_TEXT /* 1009 */:
                    try {
                        ash.j(ash.this);
                        return;
                    } catch (Throwable th8) {
                        th = th8;
                        str = "AMapLocationManager$ActionHandler";
                        str2 = "handleMessage STOP_SOCKET";
                        break;
                    }
                case PointerIconCompat.TYPE_ALIAS /* 1010 */:
                    try {
                        ash.b(ash.this, (GeoFence) message.obj);
                        return;
                    } catch (Throwable th9) {
                        th = th9;
                        str = "AMapLocationManager$MHandler";
                        str2 = "handleMessage REMOVE_GEOFENCE_ONE";
                        break;
                    }
                case PointerIconCompat.TYPE_COPY /* 1011 */:
                    try {
                        ash.e(ash.this);
                        return;
                    } catch (Throwable th10) {
                        th = th10;
                        str = "AMapLocationManager$MHandler";
                        str2 = "handleMessage DESTROY";
                        break;
                    }
                case PointerIconCompat.TYPE_NO_DROP /* 1012 */:
                case PointerIconCompat.TYPE_ALL_SCROLL /* 1013 */:
                default:
                    return;
                case PointerIconCompat.TYPE_HORIZONTAL_DOUBLE_ARROW /* 1014 */:
                    return;
                case PointerIconCompat.TYPE_VERTICAL_DOUBLE_ARROW /* 1015 */:
                    try {
                        asn asnVar = ash.this.bFB;
                        asnVar.bGo = ash.this.bFz;
                        asnVar.a(0.0f);
                        return;
                    } catch (Throwable th11) {
                        th = th11;
                        str = "AMapLocationManager$ActionHandler";
                        str2 = "handleMessage START_GPS_LOCATION";
                        break;
                    }
                case PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW /* 1016 */:
                    try {
                        if (ash.this.f() || !ash.this.d) {
                            ash.g(ash.this);
                            return;
                        } else {
                            ash.this.a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW, (Object) null, 1000L);
                            return;
                        }
                    } catch (Throwable th12) {
                        th = th12;
                        str = "AMapLocationManager$ActionHandler";
                        str2 = "handleMessage START_LBS_LOCATION";
                        break;
                    }
                case PointerIconCompat.TYPE_TOP_LEFT_DIAGONAL_DOUBLE_ARROW /* 1017 */:
                    try {
                        ash.this.bFB.a();
                        return;
                    } catch (Throwable th13) {
                        th = th13;
                        str = "AMapLocationManager$ActionHandler";
                        str2 = "handleMessage STOP_GPS_LOCATION";
                        break;
                    }
                case PointerIconCompat.TYPE_ZOOM_IN /* 1018 */:
                    try {
                        ash.this.bFz = (AMapLocationClientOption) message.obj;
                        if (ash.this.bFz != null) {
                            ash.h(ash.this);
                            return;
                        }
                        return;
                    } catch (Throwable th14) {
                        th = th14;
                        str = "AMapLocationManager$ActionHandler";
                        str2 = "handleMessage SET_OPTION";
                        break;
                    }
                case PointerIconCompat.TYPE_ZOOM_OUT /* 1019 */:
                    try {
                        ash.this.a();
                        ash.this.a(PointerIconCompat.TYPE_GRAB, (Object) null, ResumeUtils.dka);
                        ash.this.a(PointerIconCompat.TYPE_GRABBING, (Object) null, ResumeUtils.dka);
                        ash.this.a(1022, (Object) null, 30000L);
                        return;
                    } catch (Throwable th15) {
                        th = th15;
                        str = "AMapLocationManager$ActionHandler";
                        str2 = "handleMessage ACTION_START_SENSOR";
                        break;
                    }
                case PointerIconCompat.TYPE_GRAB /* 1020 */:
                    try {
                        ash.this.b();
                        return;
                    } catch (Throwable th16) {
                        th = th16;
                        str = "AMapLocationManager$ActionHandler";
                        str2 = "handleMessage ACTION_GET_PRESSURE";
                        break;
                    }
                case PointerIconCompat.TYPE_GRABBING /* 1021 */:
                    try {
                        ash.this.c();
                        return;
                    } catch (Throwable th17) {
                        th = th17;
                        str = "AMapLocationManager$ActionHandler";
                        str2 = "handleMessage ACTION_STOP_SENSOR";
                        break;
                    }
                case 1022:
                    try {
                        ash.this.d();
                        return;
                    } catch (Throwable th18) {
                        asj.b(th18, "AMapLocationManager$ActionHandler", "handleMessage ACTION_SAVE_GPSINFO");
                        return;
                    }
            }
            asj.b(th, str, str2);
        }
    }

    /* compiled from: AMapLocationManager.java */
    static class ArchTaskExecutor extends HandlerThread {
        public b(String str) {
            super(str);
        }
    }

    /* compiled from: AMapLocationManager.java */
    static class DefaultTaskExecutor {
        private double a;
        private double b;
        private long c;
        private float d;
        private float e;
        private int f;
        private String g;

        c(AMapLocation aMapLocation, int i) {
            this.a = aMapLocation.getLatitude();
            this.b = aMapLocation.getLongitude();
            this.c = aMapLocation.getTime();
            this.d = aMapLocation.getAccuracy();
            this.e = aMapLocation.getSpeed();
            this.f = i;
            this.g = aMapLocation.getProvider();
        }

        public final boolean equals(Object obj) {
            try {
                c cVar = (c) obj;
                if (cVar != null && this.a == cVar.a) {
                    if (this.b == cVar.b) {
                        return true;
                    }
                }
            } catch (Throwable unused) {
            }
            return false;
        }

        public final int hashCode() {
            return super.hashCode();
        }

        public final String toString() {
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append(this.a);
            stringBuffer.append(",");
            stringBuffer.append(this.b);
            stringBuffer.append(",");
            stringBuffer.append(this.d);
            stringBuffer.append(",");
            stringBuffer.append(this.c);
            stringBuffer.append(",");
            stringBuffer.append(this.e);
            stringBuffer.append(",");
            stringBuffer.append(this.f);
            stringBuffer.append(",");
            stringBuffer.append(this.g);
            return stringBuffer.toString();
        }
    }

    /* compiled from: AMapLocationManager.java */
    public class TaskExecutor extends Handler {
        public d() {
        }

        public d(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            super.handleMessage(message);
            int i = message.what;
            if (i == 100) {
                try {
                    ash.a(ash.this);
                    return;
                } catch (Throwable th) {
                    asj.b(th, "AMapLocationManager$ActionHandler", "handleMessage RESULT_FASTSKY");
                    return;
                }
            }
            switch (i) {
                case 1:
                    try {
                        ash.a(ash.this, message.getData());
                        return;
                    } catch (Throwable th2) {
                        asj.b(th2, "AMapLocationManager$ActionHandler", "handleMessage RESULT_LBS_LOCATIONSUCCESS");
                        return;
                    }
                case 2:
                    break;
                case 3:
                    ash.this.d = false;
                    return;
                default:
                    switch (i) {
                        case 5:
                            try {
                                if (message.obj != null) {
                                    AMapLocation aMapLocation = (AMapLocation) message.obj;
                                    ash.this.a(aMapLocation, false);
                                    ash.this.b(aMapLocation, ash.this.bFX);
                                    break;
                                }
                            } catch (Throwable th3) {
                                asj.b(th3, "AMapLocationManager$ActionHandler", "handleMessage RESULT_GPS_LOCATIONCHANGE");
                                return;
                            }
                            break;
                        case 6:
                            try {
                                Bundle data = message.getData();
                                if (data != null) {
                                    ash.this.e = data.getInt("lMaxGeoDis");
                                    ash.this.f = data.getInt("lMinGeoDis");
                                    String string = data.getString("locationJson");
                                    AMapLocation aMapLocation2 = new AMapLocation("");
                                    asj.a(aMapLocation2, new JSONObject(string));
                                    if (!TextUtils.isEmpty(aMapLocation2.fY())) {
                                        ash.this.bFX = aMapLocation2;
                                        break;
                                    }
                                }
                            } catch (Throwable th4) {
                                asj.b(th4, "AMapLocationManager$ActionHandler", "handleMessage RESULT_GPS_GEO_SUCCESS");
                                return;
                            }
                            break;
                        case 7:
                            try {
                                Bundle data2 = message.getData();
                                ash.this.bFK = data2.getBoolean("ngpsAble");
                                break;
                            } catch (Throwable th5) {
                                asj.b(th5, "AMapLocationManager$ActionHandler", "handleMessage RESULT_NGPS_ABLE");
                                return;
                            }
                    }
                    return;
            }
            try {
                ash.a(ash.this, message);
            } catch (Throwable th6) {
                asj.b(th6, "AMapLocationManager$ActionHandler", "handleMessage RESULT_GPS_LOCATIONSUCCESS");
            }
        }
    }

    public ash(Context context, Intent intent) {
        this.bFB = null;
        this.bFG = null;
        this.bFH = null;
        this.bFL = null;
        this.bFM = null;
        this.bFP = null;
        this.bFW = null;
        this.j = context;
        this.bFH = intent;
        if (asj.c()) {
            try {
                asd.h(this.j, asj.ej("loc"));
            } catch (Throwable unused) {
            }
        }
        try {
            this.bFA = Looper.myLooper() == null ? new TaskExecutor(this.j.getMainLooper()) : new TaskExecutor();
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "init 1");
        }
        try {
            this.bFL = new ArchTaskExecutor("amapLocManagerThread");
            this.bFL.setPriority(5);
            this.bFL.start();
            this.bFW = b(this.bFL.getLooper());
            this.bFG = new Messenger(this.bFA);
        } catch (Throwable th2) {
            asj.b(th2, "AMapLocationManager", "init 5");
        }
        a(this.bFH);
        try {
            this.bFE = new LastLocationManager(this.j);
        } catch (Throwable th3) {
            asj.b(th3, "AMapLocationManager", "init 2");
        }
        try {
            this.bFB = new GPSLocation(this.j, this.bFA);
        } catch (Throwable th4) {
            asj.b(th4, "AMapLocationManager", "init 3");
        }
        try {
            this.bFD = new FenceManager(this.j);
        } catch (Throwable th5) {
            asj.b(th5, "AMapLocationManager", "init 4");
        }
        this.bFM = new AMapSensorManager(this.j);
        this.bFP = asm.WH();
    }

    private static c a(AMapLocation aMapLocation, int i) {
        return new DefaultTaskExecutor(aMapLocation, i);
    }

    private void a(int i) {
        synchronized (this.bFR) {
            if (this.bFW != null) {
                this.bFW.removeMessages(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW);
            }
        }
    }

    private void a(int i, Bundle bundle) {
        if (bundle == null) {
            try {
                bundle = new Bundle();
            } catch (Throwable th) {
                asj.b(th, "AMapLocationManager", "sendLocMessage");
                return;
            }
        }
        if (TextUtils.isEmpty(this.K)) {
            this.K = asj.c(this.j);
        }
        bundle.putString("c", this.K);
        Message obtain = Message.obtain();
        obtain.what = i;
        obtain.setData(bundle);
        obtain.replyTo = this.bFG;
        if (this.bFF != null) {
            this.bFF.send(obtain);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(int i, Object obj, long j) {
        synchronized (this.bFR) {
            if (this.bFW != null) {
                Message obtain = Message.obtain();
                obtain.what = i;
                obtain.obj = obj;
                this.bFW.sendMessageDelayed(obtain, j);
            }
        }
    }

    private void a(Intent intent) {
        String str;
        if (intent == null) {
            try {
                intent = new Intent(this.j, (Class<?>) APSService.class);
            } catch (Throwable th) {
                asj.b(th, "AMapLocationManager", "startServiceImpl");
                return;
            }
        }
        try {
            str = !TextUtils.isEmpty(AMapLocationClientOption.gn()) ? AMapLocationClientOption.gn() : asr.f(this.j);
        } catch (Throwable th2) {
            asj.b(th2, "AMapLocationManager", "startServiceImpl p2");
            str = "";
        }
        intent.putExtra(com.umeng.commonsdk.proguard.g.al, str);
        intent.putExtra("b", this.j.getPackageName());
        intent.putExtra("c", asj.c(this.j));
        this.j.bindService(intent, this.bFS, 1);
    }

    /* JADX WARN: Removed duplicated region for block: B:102:0x0172 A[Catch: Throwable -> 0x020c, TryCatch #2 {Throwable -> 0x020c, blocks: (B:71:0x008e, B:74:0x00a0, B:76:0x00a6, B:79:0x00ad, B:81:0x00b6, B:84:0x00c0, B:86:0x00cf, B:88:0x00d5, B:90:0x00e0, B:94:0x012c, B:96:0x0134, B:97:0x013a, B:99:0x0144, B:100:0x0160, B:102:0x0172, B:104:0x017a, B:106:0x0183, B:107:0x0188, B:108:0x018a, B:109:0x01b2, B:111:0x01c3, B:112:0x01d5, B:114:0x01db, B:116:0x01ee, B:118:0x018e, B:120:0x0192, B:122:0x019a, B:124:0x01a2, B:125:0x01a5, B:127:0x01ad, B:128:0x0127, B:130:0x0149, B:132:0x0151, B:133:0x0154, B:135:0x015c), top: B:70:0x008e, outer: #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:111:0x01c3 A[Catch: Throwable -> 0x020c, TryCatch #2 {Throwable -> 0x020c, blocks: (B:71:0x008e, B:74:0x00a0, B:76:0x00a6, B:79:0x00ad, B:81:0x00b6, B:84:0x00c0, B:86:0x00cf, B:88:0x00d5, B:90:0x00e0, B:94:0x012c, B:96:0x0134, B:97:0x013a, B:99:0x0144, B:100:0x0160, B:102:0x0172, B:104:0x017a, B:106:0x0183, B:107:0x0188, B:108:0x018a, B:109:0x01b2, B:111:0x01c3, B:112:0x01d5, B:114:0x01db, B:116:0x01ee, B:118:0x018e, B:120:0x0192, B:122:0x019a, B:124:0x01a2, B:125:0x01a5, B:127:0x01ad, B:128:0x0127, B:130:0x0149, B:132:0x0151, B:133:0x0154, B:135:0x015c), top: B:70:0x008e, outer: #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:118:0x018e A[Catch: Throwable -> 0x020c, TryCatch #2 {Throwable -> 0x020c, blocks: (B:71:0x008e, B:74:0x00a0, B:76:0x00a6, B:79:0x00ad, B:81:0x00b6, B:84:0x00c0, B:86:0x00cf, B:88:0x00d5, B:90:0x00e0, B:94:0x012c, B:96:0x0134, B:97:0x013a, B:99:0x0144, B:100:0x0160, B:102:0x0172, B:104:0x017a, B:106:0x0183, B:107:0x0188, B:108:0x018a, B:109:0x01b2, B:111:0x01c3, B:112:0x01d5, B:114:0x01db, B:116:0x01ee, B:118:0x018e, B:120:0x0192, B:122:0x019a, B:124:0x01a2, B:125:0x01a5, B:127:0x01ad, B:128:0x0127, B:130:0x0149, B:132:0x0151, B:133:0x0154, B:135:0x015c), top: B:70:0x008e, outer: #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0265 A[Catch: Throwable -> 0x02ab, TryCatch #0 {Throwable -> 0x02ab, blocks: (B:47:0x024d, B:52:0x0254, B:56:0x025d, B:59:0x0265, B:61:0x0269, B:62:0x0270, B:64:0x02a7), top: B:46:0x024d, outer: #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:94:0x012c A[Catch: Throwable -> 0x020c, TryCatch #2 {Throwable -> 0x020c, blocks: (B:71:0x008e, B:74:0x00a0, B:76:0x00a6, B:79:0x00ad, B:81:0x00b6, B:84:0x00c0, B:86:0x00cf, B:88:0x00d5, B:90:0x00e0, B:94:0x012c, B:96:0x0134, B:97:0x013a, B:99:0x0144, B:100:0x0160, B:102:0x0172, B:104:0x017a, B:106:0x0183, B:107:0x0188, B:108:0x018a, B:109:0x01b2, B:111:0x01c3, B:112:0x01d5, B:114:0x01db, B:116:0x01ee, B:118:0x018e, B:120:0x0192, B:122:0x019a, B:124:0x01a2, B:125:0x01a5, B:127:0x01ad, B:128:0x0127, B:130:0x0149, B:132:0x0151, B:133:0x0154, B:135:0x015c), top: B:70:0x008e, outer: #1 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void a(AMapLocation aMapLocation, Throwable th) {
        AMapLocation aMapLocation2;
        AMapLocation aMapLocation3;
        LinkedList<c> linkedList;
        boolean z;
        boolean z2;
        try {
            if (asj.c() && aMapLocation == null) {
                if (th != null) {
                    asd.a(this.j, "loc", th.getMessage());
                    return;
                } else {
                    asd.a(this.j, "loc", "amaplocation is null");
                    return;
                }
            }
            if (aMapLocation == null) {
                aMapLocation2 = new AMapLocation("");
                aMapLocation2.setErrorCode(8);
            } else {
                aMapLocation2 = aMapLocation;
            }
            if (!"gps".equals(aMapLocation2.getProvider())) {
                aMapLocation2.setProvider("lbs");
            }
            int i = 0;
            this.bFk = false;
            boolean z3 = true;
            if (aMapLocation2.getErrorCode() == 0 || !this.bFz.gA() || this.bFE == null || aMapLocation2.fS() == 1 || (aMapLocation3 = this.bFE.ek(this.T)) == null) {
                aMapLocation3 = aMapLocation2;
            } else {
                this.bFk = true;
            }
            try {
                if (this.bFD != null) {
                    this.bFD.b(aMapLocation3);
                }
            } catch (Throwable th2) {
                asj.b(th2, "AMapLocationManager", "handlerLocation part1");
            }
            try {
                if (this.m) {
                    long time = aMapLocation3.getTime();
                    if (aMapLocation3.getErrorCode() == 0) {
                        try {
                            AMapLocation aMapLocation4 = this.bFI;
                            this.bFV = aMapLocation3;
                            long b2 = asf.b();
                            this.y = 0L;
                            this.P = 0;
                            if (aMapLocation4 != null && aMapLocation3 != null && aMapLocation4.fS() == 1 && this.h > 3) {
                                if (aMapLocation3.getAccuracy() >= 0.0f && aMapLocation3.getSpeed() >= 0.0f) {
                                    long time2 = aMapLocation3.getTime() - aMapLocation4.getTime();
                                    if (time2 >= 0) {
                                        if (aMapLocation3.fS() == 1) {
                                            if (b2 - this.x >= UserCardPresenter.cxy) {
                                                this.h = 0;
                                            } else if (asf.d(new double[]{aMapLocation4.getLatitude(), aMapLocation4.getLongitude(), aMapLocation3.getLatitude(), aMapLocation3.getLongitude()}) > (((aMapLocation4.getSpeed() + aMapLocation3.getSpeed()) * time2) / 2000.0f) + ((aMapLocation4.getAccuracy() + aMapLocation3.getAccuracy()) * 2.0f) + 3000.0f) {
                                                z = true;
                                                if (z) {
                                                    if (this.y == 0) {
                                                        this.y = asf.b();
                                                    }
                                                    if (b2 - this.y < 30000) {
                                                        this.i = true;
                                                        this.P = 1;
                                                        c a2 = a(aMapLocation4, this.P);
                                                        c a3 = a(this.bFV, this.P);
                                                        if (this.i) {
                                                            if (!this.bFT.contains(a2)) {
                                                                if (this.bFT.size() >= 5) {
                                                                    this.bFT.removeFirst();
                                                                }
                                                                linkedList = this.bFT;
                                                                linkedList.add(a2);
                                                            }
                                                            if (this.bFT.size() + this.bFU.size() >= 10) {
                                                                this.bFT.addAll(this.bFU);
                                                                StringBuffer stringBuffer = new StringBuffer();
                                                                Iterator<c> it = this.bFT.iterator();
                                                                while (it.hasNext()) {
                                                                    stringBuffer.append(it.next().toString());
                                                                    stringBuffer.append(bkm.dbu);
                                                                }
                                                                stringBuffer.deleteCharAt(stringBuffer.length() - 1);
                                                                asc.a("gpsstatistics", stringBuffer.toString());
                                                                this.bFT.clear();
                                                                this.bFU.clear();
                                                                this.i = false;
                                                            }
                                                        } else {
                                                            if (this.P == 0) {
                                                                if (!this.bFT.contains(a2) && !this.bFU.contains(a2)) {
                                                                    linkedList = this.bFU;
                                                                    linkedList.add(a2);
                                                                }
                                                            } else if (!this.bFU.contains(a3)) {
                                                                this.bFU.add(a3);
                                                            }
                                                            if (this.bFT.size() + this.bFU.size() >= 10) {
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        z = false;
                                        if (z) {
                                        }
                                    }
                                }
                                if (aMapLocation3.getAccuracy() < 0.0f) {
                                    aMapLocation3.setAccuracy(0.0f);
                                }
                                if (aMapLocation3.getSpeed() < 0.0f) {
                                    aMapLocation3.setSpeed(0.0f);
                                }
                            }
                            aMapLocation4 = aMapLocation3;
                            c a22 = a(aMapLocation4, this.P);
                            c a32 = a(this.bFV, this.P);
                            if (this.i) {
                            }
                        } catch (Throwable th3) {
                            asj.b(th3, "AMapLocationManager", "handleMessage");
                        }
                    }
                    this.x = asf.b();
                    this.bFI = aMapLocation3;
                    aMapLocation3.setTime(time);
                    b(aMapLocation3);
                    if (aMapLocation3.fS() == 1) {
                        this.T = null;
                        z2 = asf.a(aMapLocation3, this.bFB.i);
                    } else {
                        z2 = false;
                    }
                    if (!z2 && !this.bFk) {
                        ars arsVar = new LastLocationInfo();
                        arsVar.b(aMapLocation3);
                        arsVar.a(this.T);
                        this.bFE.a(arsVar);
                    }
                    try {
                        if (arz.Wx()) {
                            int i2 = this.A;
                            if (i2 != 4 && i2 != 8) {
                                switch (i2) {
                                    case 1:
                                        break;
                                    case 2:
                                        break;
                                    default:
                                        z3 = false;
                                        break;
                                }
                                if (z3) {
                                    if (this.bFJ == null) {
                                        this.bFJ = new JSONArray();
                                    }
                                    JSONObject jSONObject = new JSONObject();
                                    jSONObject.put("lon", aMapLocation3.getLongitude());
                                    jSONObject.put("lat", aMapLocation3.getLatitude());
                                    jSONObject.put("type", i);
                                    jSONObject.put(com.alipay.sdk.tid.b.f, asf.a());
                                    this.bFJ = this.bFJ.put(jSONObject);
                                    if (this.bFJ.length() >= 10) {
                                        g();
                                    }
                                }
                            }
                            i = 1;
                            if (z3) {
                            }
                        }
                    } catch (Throwable th4) {
                        asj.b(th4, "AMapLocationManager", "handlerOfflineLog");
                    }
                    asc.a(this.j, this.A, aMapLocation3);
                }
            } catch (Throwable th5) {
                asj.b(th5, "AMapLocationManager", "handlerLocation part2");
            }
            asd.b(this.j);
            if (this.bFz.gq()) {
                j();
            }
        } catch (Throwable th6) {
            asj.b(th6, "AMapLocationManager", "handlerLocation part3");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(AMapLocation aMapLocation, boolean z) {
        if (aMapLocation.getErrorCode() == 0) {
            this.v = asf.b();
            this.d = true;
            if (z) {
                this.h++;
            }
        }
    }

    static /* synthetic */ void a(ash ashVar) {
        boolean z;
        try {
            boolean z2 = true;
            if (ashVar.j.checkCallingOrSelfPermission("android.permission.SYSTEM_ALERT_WINDOW") == 0) {
                z = true;
            } else if (ashVar.j instanceof Activity) {
                z = false;
            } else {
                z = false;
                z2 = false;
            }
            if (!z2) {
                ashVar.h();
                return;
            }
            AlertDialog.Builder builder = new AlertDialog.Builder(ashVar.j);
            builder.setMessage(arz.g());
            if (!"".equals(arz.h()) && arz.h() != null) {
                builder.setPositiveButton(arz.h(), new DialogInterface.OnClickListener() { // from class: def.ash.2
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        ash.this.h();
                        dialogInterface.cancel();
                    }
                });
            }
            builder.setNegativeButton(arz.i(), new DialogInterface.OnClickListener(ashVar) { // from class: def.ash.3
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    dialogInterface.cancel();
                }
            });
            AlertDialog create = builder.create();
            if (z) {
                create.getWindow().setType(com.mimikko.mimikkoui.task.f.cPh);
            }
            create.setCanceledOnTouchOutside(false);
            create.show();
        } catch (Throwable th) {
            ashVar.h();
            asj.b(th, "AMapLocationManager", "showDialog");
        }
    }

    static /* synthetic */ void a(ash ashVar, PendingIntent pendingIntent) {
        if (pendingIntent == null || ashVar.bFD == null) {
            return;
        }
        ask askVar = ashVar.bFD;
        if (pendingIntent == null || !askVar.bGl.containsKey(pendingIntent)) {
            return;
        }
        askVar.bGl.remove(pendingIntent);
    }

    static /* synthetic */ void a(ash ashVar, Bundle bundle) {
        AMapLocation aMapLocation;
        Throwable th = null;
        try {
            ashVar.h = 0;
            if (bundle != null) {
                String string = bundle.getString("locationJson");
                aMapLocation = new AMapLocation("");
                try {
                    JSONObject jSONObject = new JSONObject(string);
                    asj.a(aMapLocation, jSONObject);
                    if (asf.f(jSONObject, "nb")) {
                        ashVar.T = jSONObject.getString("nb");
                    } else {
                        ashVar.T = null;
                    }
                    ashVar.A = bundle.getInt("originalLocType", 0);
                    if (aMapLocation.getErrorCode() == 0 && !TextUtils.isEmpty(aMapLocation.fY())) {
                        ashVar.bFX = aMapLocation;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    th = th;
                    asj.b(th, "AMapLocationManager$MHandler", "handleMessage LBS_LOCATIONSUCCESS");
                    ashVar.a(aMapLocation, th);
                }
            } else {
                aMapLocation = null;
            }
        } catch (Throwable th3) {
            th = th3;
            aMapLocation = null;
        }
        ashVar.a(aMapLocation, th);
    }

    /* JADX WARN: Removed duplicated region for block: B:24:0x0071 A[Catch: Throwable -> 0x0082, TryCatch #2 {Throwable -> 0x0082, blocks: (B:22:0x006b, B:24:0x0071, B:26:0x007b), top: B:21:0x006b }] */
    /* JADX WARN: Removed duplicated region for block: B:30:0x0086  */
    /* JADX WARN: Removed duplicated region for block: B:32:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static /* synthetic */ void a(ash ashVar, Message message) {
        Throwable th;
        AMapLocation aMapLocation;
        try {
            aMapLocation = (AMapLocation) message.obj;
            try {
                ashVar.A = aMapLocation.fS();
                ashVar.a(aMapLocation, true);
            } catch (Throwable th2) {
                th = th2;
                asj.b(th, "AMapLocationManager$ActionHandler", "handleMessage GPS_LOCATIONSUCCESS");
                if (ashVar.q) {
                    Bundle bundle = new Bundle();
                    bundle.putString("extraJson", ashVar.R);
                    ashVar.a(0, bundle);
                    ashVar.q = false;
                }
                ashVar.b(aMapLocation, ashVar.bFX);
                ashVar.a(aMapLocation, th);
                try {
                    if (aMapLocation.getErrorCode() == 0) {
                    }
                } catch (Throwable unused) {
                }
                if (ashVar.bFK) {
                }
            }
        } catch (Throwable th3) {
            th = th3;
            aMapLocation = null;
        }
        if (aMapLocation.getErrorCode() != 15 || AMapLocationClientOption.AMapLocationMode.Device_Sensors.equals(ashVar.bFQ)) {
            if (ashVar.bFB.i >= 4) {
                aMapLocation.E(1);
            } else if (ashVar.bFB.i == 0) {
                aMapLocation.E(-1);
            } else {
                aMapLocation.E(0);
            }
            th = null;
            if (ashVar.q && ashVar.bFF != null) {
                Bundle bundle2 = new Bundle();
                bundle2.putString("extraJson", ashVar.R);
                ashVar.a(0, bundle2);
                ashVar.q = false;
            }
            ashVar.b(aMapLocation, ashVar.bFX);
            ashVar.a(aMapLocation, th);
            if (aMapLocation.getErrorCode() == 0) {
                ashVar.bFO = aMapLocation.getAltitude();
                if (!ashVar.E) {
                    ashVar.a(PointerIconCompat.TYPE_ZOOM_OUT, (Object) null, 0L);
                }
            }
            if (ashVar.bFK) {
                return;
            }
            ashVar.a(7, (Bundle) null);
        }
    }

    static /* synthetic */ void a(ash ashVar, GeoFence geoFence) {
        if (geoFence == null || ashVar.bFD == null) {
            return;
        }
        ashVar.bFD.a(geoFence, geoFence.fA());
    }

    static /* synthetic */ void a(ash ashVar, com.amap.api.location.b bVar) {
        if (bVar == null) {
            throw new IllegalArgumentException("listener参数不能为null");
        }
        if (ashVar.bFC == null) {
            ashVar.bFC = new ArrayList<>();
        }
        if (ashVar.bFC.contains(bVar)) {
            return;
        }
        ashVar.bFC.add(bVar);
    }

    private a b(Looper looper) {
        a aVar;
        synchronized (this.bFR) {
            this.bFW = new R(looper);
            aVar = this.bFW;
        }
        return aVar;
    }

    private void b(AMapLocation aMapLocation) {
        try {
            if ("gps".equals(aMapLocation.getProvider()) || f()) {
                aMapLocation.setAltitude(asf.c(aMapLocation.getAltitude()));
                aMapLocation.setBearing(asf.au(aMapLocation.getBearing()));
                aMapLocation.setSpeed(asf.au(aMapLocation.getSpeed()));
                Iterator<com.amap.api.location.b> it = this.bFC.iterator();
                while (it.hasNext()) {
                    try {
                        it.next().a(aMapLocation);
                    } catch (Throwable unused) {
                    }
                }
            }
        } catch (Throwable unused2) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(AMapLocation aMapLocation, AMapLocation aMapLocation2) {
        if (asf.c(aMapLocation)) {
            Bundle bundle = null;
            if (aMapLocation != null) {
                bundle = new Bundle();
                bundle.putDouble("lat", aMapLocation.getLatitude());
                bundle.putDouble("lon", aMapLocation.getLongitude());
            }
            if (this.bFz.gr() && aMapLocation2 == null) {
                a(10, bundle);
                return;
            }
            if (aMapLocation2 == null || !this.bFz.gr()) {
                return;
            }
            float d2 = asf.d(new double[]{aMapLocation2.getLatitude(), aMapLocation2.getLongitude(), aMapLocation.getLatitude(), aMapLocation.getLongitude()});
            if (d2 < this.e) {
                asj.c(aMapLocation, aMapLocation2);
            }
            if (d2 > this.f) {
                a(10, bundle);
            }
        }
    }

    static /* synthetic */ void b(ash ashVar, GeoFence geoFence) {
        if (geoFence == null || ashVar.bFD == null) {
            return;
        }
        ashVar.bFD.b(geoFence.fA(), geoFence.fx());
    }

    static /* synthetic */ void b(ash ashVar, com.amap.api.location.b bVar) {
        if (!ashVar.bFC.isEmpty() && ashVar.bFC.contains(bVar)) {
            ashVar.bFC.remove(bVar);
        }
        if (ashVar.bFC.isEmpty()) {
            ashVar.j();
        }
    }

    static /* synthetic */ void e(ash ashVar) {
        ashVar.p = true;
        ashVar.q = true;
        ashVar.l = false;
        ashVar.j();
        asc.a(ashVar.j);
        ashVar.bFE.b();
        ashVar.bFE = null;
        if (ashVar.bFD != null) {
            ashVar.bFD.bGl.clear();
        }
        if (ashVar.bFS != null) {
            ashVar.j.unbindService(ashVar.bFS);
        }
        if (ashVar.bFC != null) {
            ashVar.bFC.clear();
            ashVar.bFC = null;
        }
        ashVar.bFS = null;
        synchronized (ashVar.bFR) {
            if (ashVar.bFW != null) {
                ashVar.bFW.removeCallbacksAndMessages(null);
            }
            ashVar.bFW = null;
        }
        if (ashVar.bFL != null) {
            if (Build.VERSION.SDK_INT >= 18) {
                try {
                    aqh.a(ashVar.bFL, (Class<?>) HandlerThread.class, "quitSafely", new Object[0]);
                } catch (Throwable unused) {
                }
            }
            ashVar.bFL.quit();
        }
        ashVar.bFL = null;
        if (ashVar.bFA != null) {
            ashVar.bFA.removeCallbacksAndMessages(null);
        }
        ashVar.d();
        if (ashVar.bFM != null) {
            ashVar.bFM.f();
            ashVar.bFM = null;
        }
    }

    private boolean e() {
        int i = 0;
        while (this.bFF == null) {
            try {
                Thread.sleep(100L);
                i++;
                if (i >= 50) {
                    break;
                }
            } catch (Throwable th) {
                asj.b(th, "AMapLocationManager", "checkAPSManager");
                return false;
            }
        }
        if (this.bFF != null) {
            return true;
        }
        Message obtain = Message.obtain();
        Bundle bundle = new Bundle();
        AMapLocation aMapLocation = new AMapLocation("");
        aMapLocation.setErrorCode(10);
        aMapLocation.aj("请检查配置文件是否配置服务");
        bundle.putString("locationJson", aMapLocation.H(1));
        obtain.setData(bundle);
        obtain.what = 1;
        this.bFA.sendMessage(obtain);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean f() {
        return asf.b() - this.v > ResumeUtils.dka;
    }

    private synchronized void g() {
        try {
            if (arz.Wx()) {
                if (this.bFJ != null && this.bFJ.length() > 0) {
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("detail", this.bFJ);
                    aqy.a(new OfflineLocEntity(this.j, asj.ej("loc"), jSONObject.toString()), this.j);
                    this.bFJ = null;
                }
            }
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "writeOfflineLog");
        }
    }

    static /* synthetic */ void g(ash ashVar) {
        boolean gq;
        long j = 1000;
        try {
            try {
                if (ashVar.p) {
                    ashVar.p = false;
                    AMapLocationServer l = ashVar.l(new APS());
                    if (ashVar.e()) {
                        Bundle bundle = new Bundle();
                        String str = "0";
                        if (l != null && (l.fS() == 2 || l.fS() == 4)) {
                            str = "1";
                        }
                        bundle.putString("isCacheLoc", str);
                        bundle.putString("extraJson", ashVar.R);
                        ashVar.a(0, bundle);
                    }
                } else if (ashVar.e()) {
                    Bundle bundle2 = new Bundle();
                    bundle2.putString("extraJson", ashVar.R);
                    if (ashVar.bFz.gC()) {
                        bundle2.putDouble(atc.a, ashVar.bFO);
                        bundle2.putFloat(atc.b, ashVar.bFN);
                    }
                    ashVar.a(1, bundle2);
                }
                try {
                    if (gq) {
                        return;
                    }
                } catch (Throwable unused) {
                }
            } finally {
                try {
                    if (!ashVar.bFz.gq() && ashVar.bFz.gu() != AMapLocationClientOption.AMapLocationMode.Device_Sensors) {
                        if (ashVar.bFz.gp() >= 1000) {
                            j = ashVar.bFz.gp();
                        }
                        ashVar.a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW, (Object) null, j);
                    }
                } catch (Throwable unused2) {
                }
            }
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "doLBSLocation");
            try {
                if (ashVar.bFz.gq() || ashVar.bFz.gu() == AMapLocationClientOption.AMapLocationMode.Device_Sensors) {
                    return;
                }
                if (ashVar.bFz.gp() >= 1000) {
                    j = ashVar.bFz.gp();
                }
                ashVar.a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW, (Object) null, j);
            } catch (Throwable unused3) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void h() {
        try {
            Intent intent = new Intent();
            intent.setComponent(new ComponentName("com.autonavi.minimap", arz.l()));
            intent.setFlags(CommonNetImpl.FLAG_AUTH);
            intent.setData(Uri.parse(arz.j()));
            this.j.startActivity(intent);
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "callAMap part1");
            try {
                Intent intent2 = new Intent("android.intent.action.VIEW", Uri.parse(arz.k()));
                intent2.setFlags(CommonNetImpl.FLAG_AUTH);
                this.j.startActivity(intent2);
            } catch (Throwable th2) {
                asj.b(th2, "AMapLocationManager", "callAMap part2");
            }
        }
    }

    static /* synthetic */ void h(ash ashVar) {
        AMapLocationClientOption aMapLocationClientOption = ashVar.bFz;
        Context context = ashVar.j;
        ashVar.R = asj.b(aMapLocationClientOption);
        asn asnVar = ashVar.bFB;
        asnVar.bGo = ashVar.bFz;
        if (asnVar.bGo.gu() != AMapLocationClientOption.AMapLocationMode.Device_Sensors && asnVar.a != null) {
            asnVar.a.removeMessages(8);
        }
        if (ashVar.m && !ashVar.bFz.gu().equals(ashVar.bFQ)) {
            ashVar.j();
            ashVar.i();
        }
        ashVar.bFQ = ashVar.bFz.gu();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i() {
        asl WI;
        if (this.bFz == null) {
            this.bFz = new AMapLocationClientOption();
        }
        if (this.m) {
            return;
        }
        this.m = true;
        long j = 0;
        switch (this.bFz.gu()) {
            case Battery_Saving:
                a(PointerIconCompat.TYPE_TOP_LEFT_DIAGONAL_DOUBLE_ARROW, (Object) null, 0L);
                a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW, (Object) null, j);
                break;
            case Device_Sensors:
                a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW);
                a(PointerIconCompat.TYPE_VERTICAL_DOUBLE_ARROW, (Object) null, 0L);
                break;
            case Hight_Accuracy:
                a(PointerIconCompat.TYPE_VERTICAL_DOUBLE_ARROW, (Object) null, 0L);
                if (this.bFz.gx() && this.bFz.gq()) {
                    j = 30000;
                }
                a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW, (Object) null, j);
                break;
        }
        if (this.bFz.gC()) {
            try {
                if (this.bFO == 0.0d && (WI = this.bFP.WI()) != null) {
                    this.bFO = WI.a;
                    this.bFN = WI.b;
                }
            } catch (Throwable th) {
                asj.b(th, "AMapLocationManager", "readAltitudePressureFromDB");
            }
        }
    }

    static /* synthetic */ void i(ash ashVar) {
        try {
            if (ashVar.bFF != null) {
                ashVar.u = 0;
                Bundle bundle = new Bundle();
                bundle.putString("extraJson", ashVar.R);
                ashVar.a(2, bundle);
                return;
            }
            ashVar.u++;
            if (ashVar.u < 10) {
                ashVar.a(PointerIconCompat.TYPE_TEXT, (Object) null, 50L);
            }
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "startAssistantLocationImpl");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void j() {
        try {
            this.bFB.a();
            a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW);
            this.bFT.clear();
            this.bFU.clear();
            g();
            this.d = false;
            this.m = false;
            this.v = 0L;
            this.u = 0;
            this.bFI = null;
            this.x = 0L;
            this.i = false;
            this.P = 0;
            this.h = 0;
            this.bFV = null;
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "stopLocation");
        }
    }

    static /* synthetic */ void j(ash ashVar) {
        try {
            Bundle bundle = new Bundle();
            bundle.putString("extraJson", ashVar.R);
            ashVar.a(3, bundle);
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "stopAssistantLocationImpl");
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:25:0x00dc, code lost:
    
        if (r8 == null) goto L60;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x00de, code lost:
    
        r8.c();
     */
    /* JADX WARN: Code restructure failed: missing block: B:77:0x00ec, code lost:
    
        if (r8 == null) goto L60;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private AMapLocationServer l(arc arcVar) {
        boolean z;
        AMapLocationServer aMapLocationServer = null;
        try {
            try {
                asb asbVar = new ReportEntity();
                asbVar.a(asf.b());
                try {
                    String gn = AMapLocationClientOption.gn();
                    if (!TextUtils.isEmpty(gn)) {
                        ass.a(gn);
                    }
                } catch (Throwable th) {
                    asj.b(th, "AMapLocationManager", "apsLocation setAuthKey");
                }
                AMapLocationClientOption aMapLocationClientOption = this.bFz;
                Context context = this.j;
                this.R = asj.b(aMapLocationClientOption);
                arcVar.a(this.j, new JSONObject(this.R));
                if (this.bFz.gA()) {
                    try {
                        aMapLocationServer = arcVar.Wc();
                    } catch (Throwable th2) {
                        asj.b(th2, "AMapLocationManager", "apsLocation:doFirstCacheLocate");
                    }
                }
                if (aMapLocationServer == null || !asf.e(aMapLocationServer)) {
                    try {
                        aMapLocationServer = arcVar.cv(false);
                    } catch (Throwable th3) {
                        asj.b(th3, "AMapLocationManager", "apsLocation:doFirstNetLocate");
                    }
                    z = true;
                } else {
                    z = false;
                }
                asbVar.b(asf.b());
                asbVar.a(aMapLocationServer);
                try {
                    Bundle bundle = new Bundle();
                    if (aMapLocationServer != null) {
                        bundle.putInt("originalLocType", aMapLocationServer.fS());
                        bundle.putString("locationJson", aMapLocationServer.H(1));
                    } else {
                        bundle.putInt("originalLocType", 0);
                    }
                    Message obtain = Message.obtain();
                    obtain.setData(bundle);
                    obtain.what = 1;
                    this.bFA.sendMessage(obtain);
                } catch (Throwable th4) {
                    asj.b(th4, "AMapLocationManager", "apsLocation:callback");
                }
                try {
                    asc.a(this.j, asbVar);
                } catch (Throwable th5) {
                    asj.b(th5, "AMapLocationManager", "apsLocation:reportLBSLocUseTime");
                }
                if (z) {
                    try {
                        aMapLocationServer = arcVar.cv(true);
                    } catch (Throwable th6) {
                        asj.b(th6, "AMapLocationManager", "apsLocation:doFirstNetLocate 2");
                    }
                    if (aMapLocationServer.getErrorCode() == 0) {
                        try {
                            arcVar.a(aMapLocationServer);
                        } catch (Throwable th7) {
                            asj.b(th7, "AMapLocationManager", "apsLocation:doFirstAddCache");
                        }
                    }
                }
            } catch (Throwable th8) {
                if (arcVar != null) {
                    try {
                        arcVar.c();
                    } catch (Throwable unused) {
                    }
                }
                throw th8;
            }
        } catch (Throwable th9) {
            asj.b(th9, "AMapLocationManager", "apsLocation");
        }
        return aMapLocationServer;
    }

    final void a() {
        try {
            if (this.E) {
                return;
            }
            this.E = true;
            this.bFM.a();
        } catch (Throwable unused) {
        }
    }

    @Override // com.amap.api.location.d
    public void a(PendingIntent pendingIntent, String str) {
        try {
            GeoFence geoFence = new GeoFence();
            geoFence.Y(str);
            geoFence.a(pendingIntent);
            a(PointerIconCompat.TYPE_ALIAS, geoFence, 0L);
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "removeGeoFenceAlert 1");
        }
    }

    @Override // com.amap.api.location.d
    public void a(AMapLocationClientOption aMapLocationClientOption) {
        try {
            a(PointerIconCompat.TYPE_ZOOM_IN, aMapLocationClientOption.clone(), 0L);
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "setLocationOption");
        }
    }

    @Override // com.amap.api.location.d
    public void a(com.amap.api.location.b bVar) {
        try {
            a(1002, bVar, 0L);
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "setLocationListener");
        }
    }

    @Override // com.amap.api.location.d
    public void a(String str, double d2, double d3, float f, long j, PendingIntent pendingIntent) {
        try {
            GeoFence geoFence = new GeoFence();
            geoFence.Y(str);
            DPoint dPoint = new DPoint(d2, d3);
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            arrayList2.add(dPoint);
            arrayList.add(arrayList2);
            geoFence.a(dPoint);
            geoFence.i(arrayList);
            geoFence.setRadius(f);
            geoFence.a(pendingIntent);
            geoFence.C(7);
            geoFence.setType(0);
            geoFence.setExpiration(j);
            a(1006, geoFence, 0L);
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "addGeoFenceAlert");
        }
    }

    final void b() {
        try {
            if (this.bFM != null) {
                this.bFN = this.bFM.Wh();
            }
        } catch (Throwable unused) {
        }
    }

    @Override // com.amap.api.location.d
    public void b(PendingIntent pendingIntent) {
        try {
            a(1007, pendingIntent, 0L);
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "removeGeoFenceAlert 2");
        }
    }

    @Override // com.amap.api.location.d
    public void b(com.amap.api.location.b bVar) {
        try {
            a(com.mimikko.mimikkoui.task.f.cPc, bVar, 0L);
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "unRegisterLocationListener");
        }
    }

    final void c() {
        try {
            if (this.bFM == null || !this.E) {
                return;
            }
            this.E = false;
            this.bFM.c();
        } catch (Throwable unused) {
        }
    }

    final void d() {
        try {
            if (this.bFO != 0.0d) {
                b();
                asl aslVar = new GPSInfo();
                aslVar.a = this.bFO;
                aslVar.b = this.bFN;
                aslVar.c = asf.a();
                this.bFP.a(aslVar);
            }
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "saveGPSAltitudePressure2DB");
        }
    }

    @Override // com.amap.api.location.d
    public void gi() {
        try {
            a(1003, (Object) null, 0L);
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "startLocation");
        }
    }

    @Override // com.amap.api.location.d
    public void gj() {
        try {
            a(1004, (Object) null, 0L);
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "stopLocation");
        }
    }

    @Override // com.amap.api.location.d
    public AMapLocation gk() {
        try {
            return this.bFE.Wv();
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "getLastKnownLocation");
            return null;
        }
    }

    @Override // com.amap.api.location.d
    public void gl() {
        try {
            a(PointerIconCompat.TYPE_TEXT, (Object) null, 0L);
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "startAssistantLocation");
        }
    }

    @Override // com.amap.api.location.d
    public void gm() {
        try {
            a(PointerIconCompat.TYPE_VERTICAL_TEXT, (Object) null, 0L);
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "stopAssistantLocation");
        }
    }

    @Override // com.amap.api.location.d
    public boolean isStarted() {
        return this.l;
    }

    @Override // com.amap.api.location.d
    public void onDestroy() {
        try {
            a(PointerIconCompat.TYPE_COPY, (Object) null, 0L);
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "onDestroy");
        }
    }
}
