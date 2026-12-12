/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.asi
 * 原始类名 : APSServiceCore
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/asi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import android.os.Process;
import android.text.TextUtils;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClientOption;
import com.autonavi.aps.amapapi.model.AMapLocationServer;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.UserCardPresenter;
import com.tencent.bugly.BuglyStrategy;
import com.tencent.sonic.sdk.SonicSession;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.PrintStream;
import java.net.ServerSocket;
import java.net.Socket;
import org.json.JSONObject;

/* compiled from: APSServiceCore.java */
/* loaded from: classes3.dex */
public class APSServiceCore implements com.amap.api.location.c {
    Context a;
    private Messenger bFZ;
    private boolean d = false;
    private boolean e = false;
    private boolean f = false;
    private boolean g = false;
    private String h = null;
    private b bGa = null;
    private long k = 0;
    private String l = "";
    private long m = 0;
    private AMapLocationServer bGb = null;
    private AMapLocation bGc = null;
    private long p = 0;
    private int q = 0;
    private volatile arh bGd = null;
    arc bEp = null;
    private boolean s = false;
    private boolean t = true;
    private String u = "";
    private String v = null;
    private ServerSocket bGe = null;
    private boolean bGf = false;
    private Socket bGg = null;
    private a bGh = null;
    String c = null;

    /* compiled from: APSServiceCore.java */
    public class R extends Handler {
        public a(Looper looper) {
            super(looper);
        }

        /* JADX WARN: Removed duplicated region for block: B:10:0x0070  */
        /* JADX WARN: Removed duplicated region for block: B:18:0x0071 A[Catch: Throwable -> 0x00c4, TryCatch #1 {Throwable -> 0x00c4, blocks: (B:8:0x0066, B:9:0x006d, B:11:0x00c0, B:18:0x0071, B:19:0x0077, B:20:0x007d, B:21:0x0083, B:22:0x0089, B:23:0x008f, B:25:0x0097, B:29:0x009e, B:32:0x00a7, B:36:0x00ae, B:38:0x00b5, B:39:0x00bb, B:57:0x005f), top: B:56:0x005f }] */
        /* JADX WARN: Removed duplicated region for block: B:19:0x0077 A[Catch: Throwable -> 0x00c4, TryCatch #1 {Throwable -> 0x00c4, blocks: (B:8:0x0066, B:9:0x006d, B:11:0x00c0, B:18:0x0071, B:19:0x0077, B:20:0x007d, B:21:0x0083, B:22:0x0089, B:23:0x008f, B:25:0x0097, B:29:0x009e, B:32:0x00a7, B:36:0x00ae, B:38:0x00b5, B:39:0x00bb, B:57:0x005f), top: B:56:0x005f }] */
        /* JADX WARN: Removed duplicated region for block: B:20:0x007d A[Catch: Throwable -> 0x00c4, TryCatch #1 {Throwable -> 0x00c4, blocks: (B:8:0x0066, B:9:0x006d, B:11:0x00c0, B:18:0x0071, B:19:0x0077, B:20:0x007d, B:21:0x0083, B:22:0x0089, B:23:0x008f, B:25:0x0097, B:29:0x009e, B:32:0x00a7, B:36:0x00ae, B:38:0x00b5, B:39:0x00bb, B:57:0x005f), top: B:56:0x005f }] */
        /* JADX WARN: Removed duplicated region for block: B:21:0x0083 A[Catch: Throwable -> 0x00c4, TryCatch #1 {Throwable -> 0x00c4, blocks: (B:8:0x0066, B:9:0x006d, B:11:0x00c0, B:18:0x0071, B:19:0x0077, B:20:0x007d, B:21:0x0083, B:22:0x0089, B:23:0x008f, B:25:0x0097, B:29:0x009e, B:32:0x00a7, B:36:0x00ae, B:38:0x00b5, B:39:0x00bb, B:57:0x005f), top: B:56:0x005f }] */
        /* JADX WARN: Removed duplicated region for block: B:22:0x0089 A[Catch: Throwable -> 0x00c4, TryCatch #1 {Throwable -> 0x00c4, blocks: (B:8:0x0066, B:9:0x006d, B:11:0x00c0, B:18:0x0071, B:19:0x0077, B:20:0x007d, B:21:0x0083, B:22:0x0089, B:23:0x008f, B:25:0x0097, B:29:0x009e, B:32:0x00a7, B:36:0x00ae, B:38:0x00b5, B:39:0x00bb, B:57:0x005f), top: B:56:0x005f }] */
        /* JADX WARN: Removed duplicated region for block: B:23:0x008f A[Catch: Throwable -> 0x00c4, TryCatch #1 {Throwable -> 0x00c4, blocks: (B:8:0x0066, B:9:0x006d, B:11:0x00c0, B:18:0x0071, B:19:0x0077, B:20:0x007d, B:21:0x0083, B:22:0x0089, B:23:0x008f, B:25:0x0097, B:29:0x009e, B:32:0x00a7, B:36:0x00ae, B:38:0x00b5, B:39:0x00bb, B:57:0x005f), top: B:56:0x005f }] */
        /* JADX WARN: Removed duplicated region for block: B:24:0x0095  */
        /* JADX WARN: Removed duplicated region for block: B:31:0x00a5  */
        /* JADX WARN: Removed duplicated region for block: B:38:0x00b5 A[Catch: Throwable -> 0x00c4, TryCatch #1 {Throwable -> 0x00c4, blocks: (B:8:0x0066, B:9:0x006d, B:11:0x00c0, B:18:0x0071, B:19:0x0077, B:20:0x007d, B:21:0x0083, B:22:0x0089, B:23:0x008f, B:25:0x0097, B:29:0x009e, B:32:0x00a7, B:36:0x00ae, B:38:0x00b5, B:39:0x00bb, B:57:0x005f), top: B:56:0x005f }] */
        /* JADX WARN: Removed duplicated region for block: B:39:0x00bb A[Catch: Throwable -> 0x00c4, TryCatch #1 {Throwable -> 0x00c4, blocks: (B:8:0x0066, B:9:0x006d, B:11:0x00c0, B:18:0x0071, B:19:0x0077, B:20:0x007d, B:21:0x0083, B:22:0x0089, B:23:0x008f, B:25:0x0097, B:29:0x009e, B:32:0x00a7, B:36:0x00ae, B:38:0x00b5, B:39:0x00bb, B:57:0x005f), top: B:56:0x005f }] */
        @Override // android.os.Handler
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final void handleMessage(Message message) {
            Messenger messenger;
            Throwable th;
            Bundle bundle;
            try {
                bundle = message.getData();
                try {
                    messenger = message.replyTo;
                    if (bundle != null) {
                        try {
                            if (!bundle.isEmpty()) {
                                String string = bundle.getString("c");
                                if (TextUtils.isEmpty(asi.this.c)) {
                                    asi.this.c = asj.c(asi.this.a);
                                }
                                if (string == null || !string.equals(asi.this.c)) {
                                    if (message.what == 1) {
                                        AMapLocationServer aMapLocationServer = new AMapLocationServer("");
                                        aMapLocationServer.setErrorCode(10);
                                        aMapLocationServer.aj("invalid handlder scode!!!");
                                        asi.this.a(messenger, aMapLocationServer, 0);
                                        return;
                                    }
                                    return;
                                }
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            try {
                                asj.b(th, "APSServiceCore", "ActionHandler handlerMessage");
                                asi.this.a(bundle);
                                switch (message.what) {
                                }
                                super.handleMessage(message);
                            } catch (Throwable th3) {
                                asj.b(th3, "actionHandler", "handleMessage");
                                return;
                            }
                        }
                    }
                } catch (Throwable th4) {
                    messenger = null;
                    th = th4;
                }
            } catch (Throwable th5) {
                messenger = null;
                th = th5;
                bundle = null;
            }
            asi.this.a(bundle);
            switch (message.what) {
                case 0:
                    asi.a(asi.this, messenger, bundle);
                    break;
                case 1:
                    asi.b(asi.this, messenger, bundle);
                    break;
                case 2:
                    if (bundle != null && !bundle.isEmpty()) {
                        asi.this.a();
                        break;
                    }
                    return;
                case 3:
                    if (bundle != null && !bundle.isEmpty()) {
                        asi.this.b();
                        break;
                    }
                    return;
                case 4:
                    asi.b(asi.this);
                    break;
                case 5:
                    asi.c(asi.this);
                    break;
                case 7:
                    asi.d(asi.this);
                    break;
                case 9:
                    asi.a(asi.this, messenger);
                    break;
                case 10:
                    asi.this.a(messenger, bundle);
                    break;
                case 11:
                    asi.e(asi.this);
                    break;
            }
            super.handleMessage(message);
        }
    }

    /* compiled from: APSServiceCore.java */
    class ArchTaskExecutor extends HandlerThread {
        public b(String str) {
            super(str);
        }

        @Override // android.os.HandlerThread
        protected final void onLooperPrepared() {
            try {
                super.onLooperPrepared();
                if (asi.this.bGd == null) {
                    asi.this.bGd = new AMapSensorManager(asi.this.a);
                }
                asi.this.bEp = new APS();
            } catch (Throwable th) {
                asj.b(th, "actionHandler", "onLooperPrepared");
            }
        }
    }

    public asi(Context context) {
        this.a = context.getApplicationContext();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Bundle bundle) {
        try {
            if (this.f) {
                return;
            }
            asj.a(this.a);
            if (bundle != null) {
                this.v = bundle.getString("extraJson");
            }
            if (TextUtils.isEmpty(this.v)) {
                Context context = this.a;
                this.v = asj.b((AMapLocationClientOption) null);
            }
            this.f = true;
            this.bEp.a(new JSONObject(this.v));
            this.bEp.a(this.a);
        } catch (Throwable th) {
            this.t = false;
            this.u = th.getMessage();
            asj.b(th, "APSServiceCore", "init");
        }
    }

    private void a(Messenger messenger) {
        try {
            if (arz.bR(this.a) && messenger != null) {
                Message obtain = Message.obtain();
                obtain.what = 100;
                messenger.send(obtain);
            }
            if (arz.a()) {
                this.bGh.sendEmptyMessage(4);
            }
            if (!arz.c() || arz.d() <= 2) {
                return;
            }
            this.bGh.sendEmptyMessage(5);
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "checkConfig");
        }
    }

    private static void a(Messenger messenger, int i, Bundle bundle) {
        try {
            Message obtain = Message.obtain();
            obtain.setData(bundle);
            obtain.what = i;
            messenger.send(obtain);
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "sendMessage");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Messenger messenger, AMapLocationServer aMapLocationServer, int i) {
        Bundle bundle = new Bundle();
        bundle.putString("locationJson", aMapLocationServer.H(1));
        bundle.putInt("originalLocType", i);
        a(messenger, 1, bundle);
    }

    static /* synthetic */ void a(asi asiVar, Messenger messenger) {
        try {
            asiVar.b(messenger);
            arz.f(asiVar.a);
            asiVar.a(true, asiVar.a);
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "doCallOtherSer");
        }
    }

    static /* synthetic */ void a(asi asiVar, Messenger messenger, Bundle bundle) {
        if (bundle != null) {
            try {
                if (bundle.isEmpty() || asiVar.g) {
                    return;
                }
                asiVar.g = true;
                asiVar.b(messenger);
                arz.f(asiVar.a);
                asiVar.a(false, asiVar.a);
                asiVar.a(messenger);
                if (arz.a(asiVar.p) && "1".equals(bundle.getString("isCacheLoc"))) {
                    asiVar.p = asf.b();
                    asiVar.bEp.b();
                }
                asiVar.c();
            } catch (Throwable th) {
                asj.b(th, "APSServiceCore", "doInitAuth");
            }
        }
    }

    private void a(boolean z, Context context) {
        try {
            this.bEp.a(z, context);
        } catch (Throwable unused) {
        }
    }

    private void b(Messenger messenger) {
        try {
            this.bEp.b(this.a);
            if (arz.p()) {
                Bundle bundle = new Bundle();
                bundle.putBoolean("ngpsAble", arz.Wy());
                a(messenger, 7, bundle);
                arz.a(false);
            }
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "initAuth");
        }
    }

    static /* synthetic */ void b(asi asiVar) {
        try {
            if (asiVar.q < arz.b()) {
                asiVar.q++;
                asiVar.bEp.b();
                asiVar.bGh.sendEmptyMessageDelayed(4, FloatBallView.cfW);
            }
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "doGpsFusion");
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:31:0x0181 A[Catch: Throwable -> 0x01a5, TryCatch #3 {Throwable -> 0x01a5, blocks: (B:4:0x0008, B:9:0x0010, B:11:0x0015, B:13:0x0025, B:16:0x0076, B:18:0x007e, B:20:0x0082, B:21:0x0088, B:22:0x008d, B:24:0x0092, B:26:0x009a, B:28:0x00a4, B:29:0x0176, B:31:0x0181, B:32:0x0184, B:34:0x018c, B:40:0x0196, B:41:0x01a1, B:43:0x00ab, B:59:0x0146, B:61:0x0152, B:63:0x015a, B:64:0x0160, B:66:0x0164, B:67:0x016c, B:71:0x0135), top: B:3:0x0008 }] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x0164 A[Catch: Throwable -> 0x01a5, TryCatch #3 {Throwable -> 0x01a5, blocks: (B:4:0x0008, B:9:0x0010, B:11:0x0015, B:13:0x0025, B:16:0x0076, B:18:0x007e, B:20:0x0082, B:21:0x0088, B:22:0x008d, B:24:0x0092, B:26:0x009a, B:28:0x00a4, B:29:0x0176, B:31:0x0181, B:32:0x0184, B:34:0x018c, B:40:0x0196, B:41:0x01a1, B:43:0x00ab, B:59:0x0146, B:61:0x0152, B:63:0x015a, B:64:0x0160, B:66:0x0164, B:67:0x016c, B:71:0x0135), top: B:3:0x0008 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static /* synthetic */ void b(asi asiVar, Messenger messenger, Bundle bundle) {
        int i;
        if (bundle != null) {
            try {
                if (bundle.isEmpty()) {
                    return;
                }
                int i2 = 0;
                if (!asiVar.t) {
                    asiVar.bGb = q(9, asiVar.u);
                    asiVar.a(messenger, asiVar.bGb, 0);
                    return;
                }
                String string = bundle.getString("extraJson");
                double d = bundle.getDouble(atc.a, 0.0d);
                float f = bundle.getFloat(atc.b, 0.0f);
                if (string != null) {
                    try {
                        if (!asiVar.l.equals(string)) {
                            asiVar.m = 0L;
                            JSONObject jSONObject = new JSONObject(string);
                            try {
                                if (asiVar.bEp != null) {
                                    asiVar.bEp.a(jSONObject);
                                    boolean z = true;
                                    if (jSONObject.optInt("isKillProcess", 0) != 1) {
                                        z = false;
                                    }
                                    asiVar.d = z;
                                    asiVar.e = jSONObject.optBoolean("sensorEnable", false);
                                }
                            } catch (Throwable th) {
                                asj.b(th, "APSServiceCore", "setExtra");
                            }
                            asiVar.l = string;
                        }
                    } catch (Throwable unused) {
                    }
                }
                long b2 = asf.b();
                if (asiVar.bGd != null) {
                    if (asiVar.e) {
                        asiVar.bGd.a();
                    } else {
                        asiVar.bGd.c();
                    }
                }
                if (asiVar.bGb == null || asiVar.bGb.getErrorCode() != 0 || b2 - asiVar.m >= 600) {
                    asb asbVar = new ReportEntity();
                    asbVar.a(asf.b());
                    try {
                        asiVar.bGb = asiVar.bEp.VX();
                        i = asiVar.bGb != null ? asiVar.bGb.fS() : 0;
                        try {
                            asbVar.a(asiVar.bGb);
                            long time = asiVar.bGb != null ? asiVar.bGb.getTime() : 0L;
                            asiVar.bGb = asiVar.bEp.a(asiVar.bGb, new String[0]);
                            asiVar.bGb.setTime(time);
                            if (!asiVar.e || asiVar.bGd == null) {
                                asiVar.bGb.setAltitude(0.0d);
                                asiVar.bGb.setBearing(0.0f);
                                asiVar.bGb.setSpeed(0.0f);
                            } else {
                                asiVar.bGd.a(f);
                                asiVar.bGb.setAltitude(asiVar.bGd.b(d));
                                asiVar.bGb.setBearing(asiVar.bGd.Wi());
                                asiVar.bGb.setSpeed((float) asiVar.bGd.Wj());
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            asiVar.bGb = q(8, th.getMessage());
                            asj.b(th, "APSServiceCore", "run part2");
                            i2 = i;
                            asbVar.b(asf.b());
                            if (asiVar.bGb != null) {
                                asiVar.m = asf.b();
                            }
                            if (asiVar.bGb == null) {
                            }
                            asiVar.a(messenger, asiVar.bGb, i2);
                            asc.a(asiVar.a, asbVar);
                            asiVar.b(messenger);
                            if (asiVar.bEp.d()) {
                            }
                            if (arz.a(asiVar.p)) {
                                asiVar.p = asf.b();
                                asiVar.bEp.b();
                            }
                            asiVar.c();
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        i = 0;
                    }
                    i2 = i;
                    asbVar.b(asf.b());
                    if (asiVar.bGb != null && asiVar.bGb.getErrorCode() == 0) {
                        asiVar.m = asf.b();
                    }
                    if (asiVar.bGb == null) {
                        asiVar.bGb = q(8, "loc is null");
                    }
                    asiVar.a(messenger, asiVar.bGb, i2);
                    asc.a(asiVar.a, asbVar);
                } else {
                    asiVar.a(messenger, asiVar.bGb, 4);
                }
                asiVar.b(messenger);
                if (asiVar.bEp.d()) {
                    asiVar.a(messenger);
                }
                if (arz.a(asiVar.p) && asiVar.bGb != null && (i2 == 2 || i2 == 4)) {
                    asiVar.p = asf.b();
                    asiVar.bEp.b();
                }
                asiVar.c();
            } catch (Throwable th4) {
                asj.b(th4, "APSServiceCore", "doLocation");
            }
        }
    }

    private void c() {
        try {
            if (this.bEp != null) {
                this.bEp.f();
            }
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "startColl");
        }
    }

    static /* synthetic */ void c(asi asiVar) {
        arc arcVar;
        try {
            if (!arz.e()) {
                if (!asf.bR(asiVar.a)) {
                    arcVar = asiVar.bEp;
                }
                asiVar.bGh.sendEmptyMessageDelayed(5, arz.d() * 1000);
            }
            arcVar = asiVar.bEp;
            arcVar.b();
            asiVar.bGh.sendEmptyMessageDelayed(5, arz.d() * 1000);
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "doOffFusion");
        }
    }

    static /* synthetic */ void d(asi asiVar) {
        try {
            if (arz.a(asiVar.a, asiVar.k)) {
                asiVar.k = asf.a();
                asiVar.bEp.b();
            }
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "doNGps");
        }
    }

    static /* synthetic */ void e(asi asiVar) {
        b bVar;
        try {
            if (asiVar.bGh != null) {
                asiVar.bGh.removeCallbacksAndMessages(null);
            }
            asc.a(asiVar.a);
            if (asiVar.bGa != null) {
                if (Build.VERSION.SDK_INT >= 18) {
                    try {
                        aqh.a(asiVar.bGa, (Class<?>) HandlerThread.class, "quitSafely", new Object[0]);
                    } catch (Throwable unused) {
                        bVar = asiVar.bGa;
                    }
                } else {
                    bVar = asiVar.bGa;
                }
                bVar.quit();
            }
            asiVar.bGa = null;
            asiVar.bGh = null;
            if (asiVar.bGd != null) {
                asiVar.bGd.f();
            }
            asiVar.b();
            asiVar.f = false;
            asiVar.g = false;
            asiVar.bEp.c();
            aph.a();
            if (asiVar.d) {
                Process.killProcess(Process.myPid());
            }
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "threadDestroy");
        }
    }

    private void g(Socket socket) {
        String str;
        BufferedReader bufferedReader;
        String str2;
        String str3;
        Throwable th;
        String str4;
        String str5;
        String str6;
        String[] split;
        String[] split2;
        String[] split3;
        if (socket == null) {
            return;
        }
        int i = BuglyStrategy.a.MAX_USERDATA_VALUE_LENGTH;
        String str7 = "jsonp1";
        BufferedReader bufferedReader2 = null;
        r2 = null;
        r2 = null;
        r2 = null;
        String str8 = null;
        r2 = null;
        String str9 = null;
        try {
            try {
                bufferedReader = new BufferedReader(new InputStreamReader(socket.getInputStream(), "UTF-8"));
                try {
                    try {
                        String readLine = bufferedReader.readLine();
                        if (readLine != null && readLine.length() > 0 && (split = readLine.split(" ")) != null && split.length > 1 && (split2 = split[1].split("\\?")) != null && split2.length > 1 && (split3 = split2[1].split(com.alipay.sdk.sys.a.b)) != null && split3.length > 0) {
                            String str10 = "jsonp1";
                            int i2 = BuglyStrategy.a.MAX_USERDATA_VALUE_LENGTH;
                            for (String str11 : split3) {
                                try {
                                    String[] split4 = str11.split("=");
                                    if (split4 != null && split4.length > 1) {
                                        if ("to".equals(split4[0])) {
                                            i2 = Integer.parseInt(split4[1]);
                                        }
                                        if ("callback".equals(split4[0])) {
                                            str10 = split4[1];
                                        }
                                    }
                                } catch (Throwable th2) {
                                    th = th2;
                                    str7 = str10;
                                    str = null;
                                    bufferedReader2 = bufferedReader;
                                    try {
                                        String str12 = str7 + "&&" + str7 + "({'package':'" + this.h + "','error_code':1,'error':'params error'})";
                                        try {
                                            asj.b(th, "APSServiceCore", "invoke part2");
                                            try {
                                                try {
                                                    PrintStream printStream = new PrintStream(socket.getOutputStream(), true, "UTF-8");
                                                    printStream.println("HTTP/1.0 200 OK");
                                                    printStream.println("Content-Length:" + str12.getBytes("UTF-8").length);
                                                    printStream.println();
                                                    printStream.println(str12);
                                                    printStream.close();
                                                    try {
                                                        bufferedReader2.close();
                                                        socket.close();
                                                        return;
                                                    } catch (Throwable th3) {
                                                        th = th3;
                                                        str5 = "APSServiceCore";
                                                        str4 = "invoke part4";
                                                        asj.b(th, str5, str4);
                                                    }
                                                } catch (Throwable th4) {
                                                    asj.b(th4, "APSServiceCore", "invoke part3");
                                                    try {
                                                        bufferedReader2.close();
                                                        socket.close();
                                                        return;
                                                    } catch (Throwable th5) {
                                                        th = th5;
                                                        str5 = "APSServiceCore";
                                                        str4 = "invoke part4";
                                                        asj.b(th, str5, str4);
                                                    }
                                                }
                                            } finally {
                                            }
                                        } catch (Throwable th6) {
                                            th = th6;
                                            bufferedReader = bufferedReader2;
                                            str9 = str12;
                                            try {
                                                try {
                                                    PrintStream printStream2 = new PrintStream(socket.getOutputStream(), true, "UTF-8");
                                                    printStream2.println("HTTP/1.0 200 OK");
                                                    printStream2.println("Content-Length:" + str9.getBytes("UTF-8").length);
                                                    printStream2.println();
                                                    printStream2.println(str9);
                                                    printStream2.close();
                                                } catch (Throwable th7) {
                                                    asj.b(th7, "APSServiceCore", "invoke part3");
                                                    try {
                                                        bufferedReader.close();
                                                        socket.close();
                                                    } catch (Throwable th8) {
                                                        th = th8;
                                                        str2 = "APSServiceCore";
                                                        str3 = "invoke part4";
                                                        asj.b(th, str2, str3);
                                                        throw th;
                                                    }
                                                    throw th;
                                                }
                                                try {
                                                    bufferedReader.close();
                                                    socket.close();
                                                } catch (Throwable th9) {
                                                    th = th9;
                                                    str2 = "APSServiceCore";
                                                    str3 = "invoke part4";
                                                    asj.b(th, str2, str3);
                                                    throw th;
                                                }
                                                throw th;
                                            } finally {
                                            }
                                        }
                                    } catch (Throwable th10) {
                                        th = th10;
                                        String str13 = str;
                                        bufferedReader = bufferedReader2;
                                        str9 = str13;
                                    }
                                }
                            }
                            i = i2;
                            str7 = str10;
                        }
                        int i3 = asj.c;
                        asj.c = i;
                        long currentTimeMillis = System.currentTimeMillis();
                        if (this.bGb == null || currentTimeMillis - this.bGb.getTime() > UserCardPresenter.cxy) {
                            try {
                                if (!asf.bR(this.a)) {
                                    try {
                                        this.bGb = this.bEp.VX();
                                        if (this.bGb.getErrorCode() != 0) {
                                            str8 = str7 + "&&" + str7 + "({'package':'" + this.h + "','error_code':" + this.bGb.getErrorCode() + ",'error':'" + this.bGb.fU() + "'})";
                                        }
                                    } catch (Throwable th11) {
                                        asj.b(th11, "APSServiceCore", "invoke part1");
                                    }
                                }
                            } finally {
                                asj.c = i3;
                            }
                        }
                        if (str8 == null) {
                            if (this.bGb == null) {
                                str6 = str7 + "&&" + str7 + "({'package':'" + this.h + "','error_code':8,'error':'unknown error'})";
                            } else {
                                AMapLocationServer aMapLocationServer = this.bGb;
                                str6 = str7 + "&&" + str7 + "({'package':'" + this.h + "','error_code':0,'error':'','location':{'y':" + aMapLocationServer.getLatitude() + ",'precision':" + aMapLocationServer.getAccuracy() + ",'x':" + aMapLocationServer.getLongitude() + "},'version_code':'3.2.0','version':'3.2.0'})";
                            }
                            str8 = str6;
                            if (asf.bR(this.a)) {
                                str8 = str7 + "&&" + str7 + "({'package':'" + this.h + "','error_code':36,'error':'app is background'})";
                            }
                        }
                        try {
                            try {
                                PrintStream printStream3 = new PrintStream(socket.getOutputStream(), true, "UTF-8");
                                printStream3.println("HTTP/1.0 200 OK");
                                printStream3.println("Content-Length:" + str8.getBytes("UTF-8").length);
                                printStream3.println();
                                printStream3.println(str8);
                                printStream3.close();
                                try {
                                    bufferedReader.close();
                                    socket.close();
                                } catch (Throwable th12) {
                                    th = th12;
                                    str5 = "APSServiceCore";
                                    str4 = "invoke part4";
                                    asj.b(th, str5, str4);
                                }
                            } finally {
                                try {
                                    bufferedReader.close();
                                    socket.close();
                                } catch (Throwable th13) {
                                    asj.b(th13, "APSServiceCore", "invoke part4");
                                }
                            }
                        } catch (Throwable th14) {
                            asj.b(th14, "APSServiceCore", "invoke part3");
                            try {
                                bufferedReader.close();
                                socket.close();
                            } catch (Throwable th15) {
                                th = th15;
                                str5 = "APSServiceCore";
                                str4 = "invoke part4";
                                asj.b(th, str5, str4);
                            }
                        }
                    } catch (Throwable th16) {
                        th = th16;
                    }
                } catch (Throwable th17) {
                    th = th17;
                    PrintStream printStream22 = new PrintStream(socket.getOutputStream(), true, "UTF-8");
                    printStream22.println("HTTP/1.0 200 OK");
                    printStream22.println("Content-Length:" + str9.getBytes("UTF-8").length);
                    printStream22.println();
                    printStream22.println(str9);
                    printStream22.close();
                    bufferedReader.close();
                    socket.close();
                    throw th;
                }
            } catch (Throwable th18) {
                asj.b(th18, "APSServiceCore", "invoke part5");
            }
        } catch (Throwable th19) {
            th = th19;
            str = null;
        }
    }

    private static AMapLocationServer q(int i, String str) {
        try {
            AMapLocationServer aMapLocationServer = new AMapLocationServer("");
            aMapLocationServer.setErrorCode(i);
            aMapLocationServer.aj(str);
            return aMapLocationServer;
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "newInstanceAMapLoc");
            return null;
        }
    }

    public final synchronized void a() {
        try {
            a((Bundle) null);
            if (!this.bGf) {
                this.bGf = true;
                this.bGe = new ServerSocket(43689);
            }
            while (this.bGf) {
                this.bGg = this.bGe.accept();
                g(this.bGg);
            }
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "startSocket");
        }
    }

    final void a(Messenger messenger, Bundle bundle) {
        float f;
        if (bundle != null) {
            try {
                if (!bundle.isEmpty() && arz.w()) {
                    double d = bundle.getDouble("lat");
                    double d2 = bundle.getDouble("lon");
                    if (this.bGc != null) {
                        f = asf.d(new double[]{d, d2, this.bGc.getLatitude(), this.bGc.getLongitude()});
                        if (f < arz.WB() * 3) {
                            Bundle bundle2 = new Bundle();
                            bundle2.putInt("lMaxGeoDis", arz.WB() * 3);
                            bundle2.putInt("lMinGeoDis", arz.WB());
                            bundle2.putString("locationJson", this.bGc.H(1));
                            a(messenger, 6, bundle2);
                        }
                    } else {
                        f = -1.0f;
                    }
                    if (f == -1.0f || f > arz.WB()) {
                        a((Bundle) null);
                        this.bGc = this.bEp.f(d, d2);
                    }
                }
            } catch (Throwable th) {
                asj.b(th, "APSServiceCore", "doLocationGeo");
            }
        }
    }

    public final synchronized void b() {
        try {
            if (this.bGe != null) {
                this.bGe.close();
            }
            if (this.bGg != null) {
                this.bGg.close();
            }
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "stopScocket");
        }
        this.bGe = null;
        this.bGf = false;
    }

    @Override // com.amap.api.location.c
    public IBinder onBind(Intent intent) {
        String stringExtra = intent.getStringExtra(com.umeng.commonsdk.proguard.g.al);
        if (!TextUtils.isEmpty(stringExtra)) {
            ass.a(stringExtra);
        }
        String stringExtra2 = intent.getStringExtra("b");
        this.s = SonicSession.OFFLINE_MODE_TRUE.equals(intent.getStringExtra(CommonNetImpl.AS));
        if (this.s && this.bGh != null) {
            this.bGh.sendEmptyMessageDelayed(9, 100L);
        }
        asr.a(stringExtra2);
        String stringExtra3 = intent.getStringExtra("c");
        String c = asj.c(this.a);
        if (TextUtils.isEmpty(stringExtra3) || !stringExtra3.equals(c)) {
            return null;
        }
        this.bFZ = new Messenger(this.bGh);
        return this.bFZ.getBinder();
    }

    @Override // com.amap.api.location.c
    public void onCreate() {
        try {
            this.h = this.a.getApplicationContext().getPackageName();
            this.bGa = new ArchTaskExecutor("amapLocCoreThread");
            this.bGa.setPriority(5);
            this.bGa.start();
            this.bGh = new R(this.bGa.getLooper());
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "onCreate");
        }
    }

    @Override // com.amap.api.location.c
    public void onDestroy() {
        try {
            if (this.bGh != null) {
                this.bGh.sendEmptyMessage(11);
            }
        } catch (Throwable th) {
            asj.b(th, "APSServiceCore", "onDestroy");
        }
    }

    @Override // com.amap.api.location.c
    public int onStartCommand(Intent intent, int i, int i2) {
        return 0;
    }
}
