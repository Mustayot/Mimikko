/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.apg
 * 原始类名 : GeoFenceManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/apg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import com.amap.api.fence.GeoFence;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.location.DPoint;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;
import com.mimikko.servant.utils.ResumeUtils;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: GeoFenceManager.java */
@SuppressLint({"NewApi"})
/* loaded from: classes3.dex */
public class GeoFenceManager implements com.amap.api.fence.c {
    private c bCe;
    private a bCf;
    private b bCg;
    private aqh bCh;
    private ari bCi;
    private com.amap.api.location.a bCj;
    private AMapLocationClientOption bCl;
    private Context e;
    private PendingIntent bCb = null;
    private String g = null;
    private com.amap.api.fence.b bCc = null;
    private volatile int i = 1;
    private ArrayList<GeoFence> bCd = new ArrayList<>();
    private Object l = new Object();
    volatile boolean a = false;
    volatile AMapLocation bCk = null;
    long c = 0;
    int d = 0;
    private com.amap.api.location.b bCm = new com.amap.api.location.b() { // from class: def.apg.1
        /* JADX WARN: Removed duplicated region for block: B:12:0x0052 A[Catch: Throwable -> 0x0084, TryCatch #0 {Throwable -> 0x0084, blocks: (B:2:0x0000, B:4:0x000b, B:6:0x0011, B:9:0x0048, B:12:0x0052, B:14:0x0058, B:15:0x0071, B:17:0x007f, B:20:0x0021), top: B:1:0x0000 }] */
        /* JADX WARN: Removed duplicated region for block: B:9:0x0048 A[Catch: Throwable -> 0x0084, TryCatch #0 {Throwable -> 0x0084, blocks: (B:2:0x0000, B:4:0x000b, B:6:0x0011, B:9:0x0048, B:12:0x0052, B:14:0x0058, B:15:0x0071, B:17:0x007f, B:20:0x0021), top: B:1:0x0000 }] */
        @Override // com.amap.api.location.b
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final void a(AMapLocation aMapLocation) {
            boolean z;
            try {
                apg.this.bCk = aMapLocation;
                if (aMapLocation != null) {
                    if (aMapLocation.getErrorCode() == 0) {
                        apg.this.c = asf.b();
                        apg.this.a(5, (Bundle) null, 0L);
                        z = true;
                        if (!z) {
                            apg.this.d = 0;
                            apg.this.a(6, (Bundle) null, 0L);
                            return;
                        }
                        if (!apg.this.a) {
                            apg.this.a(7);
                            new Bundle().putLong(com.umeng.commonsdk.proguard.g.az, FloatBallView.cfW);
                            apg.this.a(8, (Bundle) null, 0L);
                        }
                        apg.this.d++;
                        if (apg.this.d >= 3) {
                            apg.this.a(6, (Bundle) null, 0L);
                            return;
                        }
                        return;
                    }
                    asf.a("定位失败", aMapLocation.getErrorCode(), aMapLocation.fU(), "locationDetail:" + aMapLocation.fT());
                }
                z = false;
                if (!z) {
                }
            } catch (Throwable unused) {
            }
        }
    };

    /* compiled from: GeoFenceManager.java */
    class R extends Handler {
        public a(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            try {
                switch (message.what) {
                    case 0:
                        apg.this.b(message.getData());
                        break;
                    case 1:
                        apg.this.e(message.getData());
                        break;
                    case 2:
                        apg.this.g(message.getData());
                        break;
                    case 3:
                        apg.this.f(message.getData());
                        break;
                    case 4:
                        apg.this.h(message.getData());
                        break;
                    case 5:
                        apg.this.b();
                        break;
                    case 6:
                        apg.this.b(apg.this.bCk);
                        break;
                    case 7:
                        apg.this.a();
                        break;
                    case 8:
                        apg.this.j(message.getData());
                        break;
                    case 9:
                        apg.this.a(message.getData());
                        break;
                }
            } catch (Throwable unused) {
            }
        }
    }

    /* compiled from: GeoFenceManager.java */
    static class ArchTaskExecutor extends HandlerThread {
        public b(String str) {
            super(str);
        }
    }

    /* compiled from: GeoFenceManager.java */
    class DefaultTaskExecutor extends Handler {
        public c() {
        }

        public c(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            Bundle data = message.getData();
            switch (message.what) {
                case 1000:
                    apg.this.i(data);
                    break;
                case 1001:
                    try {
                        apg.this.b((GeoFence) data.getParcelable("geoFence"));
                        break;
                    } catch (Throwable th) {
                        th.printStackTrace();
                        return;
                    }
            }
        }
    }

    public apg(Context context) {
        this.e = null;
        this.bCe = null;
        this.bCf = null;
        this.bCg = null;
        this.bCh = null;
        this.bCi = null;
        this.bCj = null;
        this.bCl = null;
        this.e = context.getApplicationContext();
        try {
            this.bCe = Looper.myLooper() == null ? new DefaultTaskExecutor(this.e.getMainLooper()) : new DefaultTaskExecutor();
        } catch (Throwable th) {
            asj.b(th, "AMapLocationManager", "init 1");
        }
        try {
            this.bCg = new ArchTaskExecutor("fenceActionThread");
            this.bCg.setPriority(5);
            this.bCg.start();
            this.bCf = new R(this.bCg.getLooper());
        } catch (Throwable th2) {
            asj.b(th2, "AMapLocationManager", "init 2");
        }
        try {
            Context context2 = this.e;
            this.bCh = new Reflect();
            this.bCi = new GeoFenceSearchResultParser();
            this.bCl = new AMapLocationClientOption();
            this.bCj = new com.amap.api.location.a(this.e.getApplicationContext());
            this.bCj.a(this.bCm);
        } catch (Throwable th3) {
            asj.b(th3, "AMapLocationManager", "init 3");
        }
    }

    private int a(GeoFence geoFence) {
        try {
            if (this.bCd == null) {
                this.bCd = new ArrayList<>();
            }
            if (!this.bCd.contains(geoFence)) {
                this.bCd.add(geoFence);
            }
            return 0;
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "addGeoFence2List");
            asf.a("添加围栏失败", 8, th.getMessage(), new String[0]);
            return 8;
        }
    }

    private GeoFence a(Bundle bundle, boolean z, PendingIntent pendingIntent) {
        GeoFence geoFence = new GeoFence();
        ArrayList arrayList = new ArrayList();
        DPoint dPoint = new DPoint();
        if (z) {
            geoFence.setType(1);
            arrayList = bundle.getParcelableArrayList("points");
            if (arrayList != null) {
                dPoint = asf.af(arrayList);
            }
            geoFence.k(asf.b(dPoint, arrayList));
            geoFence.j(asf.a(dPoint, arrayList));
        } else {
            geoFence.setType(0);
            dPoint = (DPoint) bundle.getParcelable("point");
            if (dPoint != null) {
                arrayList.add(dPoint);
            }
            float f = bundle.getFloat("radius", 1000.0f);
            geoFence.setRadius(f);
            geoFence.j(f);
            geoFence.k(f);
        }
        geoFence.Y(String.valueOf(asf.b()));
        geoFence.C(this.i);
        geoFence.Z(bundle.getString("customerId"));
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(arrayList);
        geoFence.i(arrayList2);
        geoFence.a(dPoint);
        geoFence.aa(this.g);
        geoFence.setExpiration(bundle.getLong("expiration", -1L));
        if (pendingIntent != null) {
            geoFence.a(pendingIntent);
        }
        return geoFence;
    }

    private void a(int i, Bundle bundle) {
        try {
            if (this.bCe != null) {
                Message obtainMessage = this.bCe.obtainMessage();
                obtainMessage.what = i;
                obtainMessage.setData(bundle);
                this.bCe.sendMessage(obtainMessage);
            }
        } catch (Throwable unused) {
        }
    }

    private int ad(List<GeoFence> list) {
        try {
            if (this.bCd == null) {
                this.bCd = new ArrayList<>();
            }
            Iterator<GeoFence> it = list.iterator();
            while (it.hasNext()) {
                a(it.next());
            }
            return 0;
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "addGeoFenceList");
            asf.a("添加围栏失败", 8, th.getMessage(), new String[0]);
            return 8;
        }
    }

    private void c() {
        try {
            synchronized (this.l) {
                if (this.bCf != null) {
                    this.bCf.removeCallbacksAndMessages(null);
                }
                this.bCf = null;
            }
        } catch (Throwable unused) {
        }
    }

    private void c(GeoFence geoFence) {
        Bundle bundle = new Bundle();
        bundle.putParcelable("geoFence", geoFence);
        a(1001, bundle);
    }

    private boolean d() {
        return this.bCk != null && asf.c(this.bCk) && asf.b() - this.c < ResumeUtils.dka;
    }

    @Override // com.amap.api.fence.c
    public void D(int i) {
        if (i > 7 || i <= 0) {
            i = 1;
        }
        Bundle bundle = new Bundle();
        bundle.putInt("activatesAction", i);
        a(9, bundle, 0L);
    }

    final void a() {
        try {
            if (this.bCj != null) {
                try {
                    if (this.a) {
                        a(8);
                        if (this.bCj != null) {
                            this.bCj.gj();
                        }
                        this.a = false;
                    }
                } catch (Throwable unused) {
                }
                this.bCl.C(true);
                this.bCj.a(this.bCl);
                this.bCj.gi();
            }
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "doStartOnceLocation");
        }
    }

    final void a(int i) {
        try {
            synchronized (this.l) {
                if (this.bCf != null) {
                    this.bCf.removeMessages(i);
                }
            }
        } catch (Throwable unused) {
        }
    }

    final void a(int i, Bundle bundle, long j) {
        try {
            synchronized (this.l) {
                if (this.bCf != null) {
                    Message obtainMessage = this.bCf.obtainMessage();
                    obtainMessage.what = i;
                    obtainMessage.setData(bundle);
                    this.bCf.sendMessageDelayed(obtainMessage, j);
                }
            }
        } catch (Throwable unused) {
        }
    }

    final void a(Bundle bundle) {
        int i;
        int i2 = bundle.getInt("activatesAction", 1);
        if (this.i != i2) {
            if (this.bCd != null && !this.bCd.isEmpty()) {
                Iterator<GeoFence> it = this.bCd.iterator();
                while (it.hasNext()) {
                    it.next().setStatus(0);
                }
            }
            if (this.bCf != null) {
                if (d()) {
                    i = 6;
                } else {
                    i = 7;
                    a(7);
                }
                a(i, (Bundle) null, 0L);
            }
        }
        this.i = i2;
    }

    @Override // com.amap.api.fence.c
    public void a(com.amap.api.fence.b bVar) {
        this.bCc = bVar;
    }

    @Override // com.amap.api.fence.c
    public PendingIntent ab(String str) {
        try {
            this.bCb = PendingIntent.getBroadcast(this.e, 0, new Intent(str), 0);
            this.g = str;
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "createPendingIntent");
        }
        return this.bCb;
    }

    final void b() {
        try {
            if (asf.c(this.bCk)) {
                float a2 = asf.a(this.bCk, this.bCd);
                if (a2 < 1000.0f) {
                    a(7);
                    Bundle bundle = new Bundle();
                    bundle.putLong(com.umeng.commonsdk.proguard.g.az, FloatBallView.cfW);
                    a(8, bundle, 0L);
                    return;
                }
                if (a2 < 5000.0f) {
                    a(7);
                    a(7, (Bundle) null, ResumeUtils.dka);
                } else {
                    a(7);
                    a(7, (Bundle) null, (long) (((a2 - 4000.0f) / 100.0f) * 1000.0f));
                }
            }
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "doCheckLocationPolicy");
        }
    }

    final void b(Bundle bundle) {
        if (bundle != null) {
            try {
                if (bundle.isEmpty()) {
                    return;
                }
                DPoint dPoint = (DPoint) bundle.getParcelable("point");
                String string = bundle.getString("customerId");
                Bundle bundle2 = new Bundle();
                int i = 1;
                if (dPoint != null && !TextUtils.isEmpty(string)) {
                    if (dPoint.getLatitude() <= 90.0d && dPoint.getLatitude() >= -90.0d && dPoint.getLongitude() <= 180.0d && dPoint.getLongitude() >= -180.0d) {
                        i = a(a(bundle, false, this.bCb));
                    }
                    asf.a("添加围栏失败", 1, "经纬度错误，传入的纬度：" + dPoint.getLatitude() + "传入的经度:" + dPoint.getLongitude(), new String[0]);
                }
                bundle2.putInt("errorCode", i);
                a(1000, bundle2);
            } catch (Throwable th) {
                asj.b(th, "GeoFenceManager", "doAddGeoFence_round");
            }
        }
    }

    final void b(GeoFence geoFence) {
        try {
            if (this.e != null) {
                if (this.bCb == null && geoFence.fA() == null) {
                    return;
                }
                Intent intent = new Intent();
                Bundle bundle = new Bundle();
                bundle.putString(GeoFence.nK, geoFence.fx());
                bundle.putString(GeoFence.nL, geoFence.fy());
                bundle.putInt("event", geoFence.getStatus());
                bundle.putParcelable(GeoFence.nN, geoFence);
                intent.putExtras(bundle);
                if (geoFence.fA() != null) {
                    geoFence.fA().send(this.e, 0, intent);
                } else {
                    this.bCb.send(this.e, 0, intent);
                }
            }
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "resultTriggerGeoFence");
        }
    }

    final void b(AMapLocation aMapLocation) {
        try {
            if (this.bCd != null && !this.bCd.isEmpty()) {
                if (aMapLocation == null || aMapLocation.getErrorCode() != 0) {
                    Iterator<GeoFence> it = this.bCd.iterator();
                    while (it.hasNext()) {
                        GeoFence next = it.next();
                        try {
                            next.setStatus(4);
                            c(next);
                        } catch (Throwable unused) {
                        }
                    }
                    return;
                }
                Iterator<GeoFence> it2 = this.bCd.iterator();
                while (it2.hasNext()) {
                    GeoFence next2 = it2.next();
                    if (asf.b(aMapLocation, next2) && asf.a(next2, this.i)) {
                        c(next2);
                    }
                }
            }
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "doCheckFence");
        }
    }

    @Override // com.amap.api.fence.c
    public void b(DPoint dPoint, float f, String str) {
        if (f <= 0.0f) {
            f = 1000.0f;
        }
        try {
            Bundle bundle = new Bundle();
            bundle.putParcelable("point", dPoint);
            bundle.putFloat("radius", f);
            bundle.putString("customerId", str);
            a(0, bundle, 0L);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "addRoundGeoFence");
        }
    }

    @Override // com.amap.api.fence.c
    public void b(String str, String str2, DPoint dPoint, float f, int i, String str3) {
        if (f <= 0.0f || f > 50000.0f) {
            f = 3000.0f;
        }
        if (i <= 0) {
            i = 10;
        }
        if (i > 25) {
            i = 25;
        }
        try {
            Bundle bundle = new Bundle();
            bundle.putString("keyword", str);
            bundle.putString("poiType", str2);
            bundle.putParcelable("centerPoint", dPoint);
            bundle.putFloat("aroundRadius", f);
            bundle.putInt("size", i);
            bundle.putString("customerId", str3);
            a(3, bundle, 0L);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "addNearbyGeoFence");
        }
    }

    @Override // com.amap.api.fence.c
    public void b(String str, String str2, String str3, int i, String str4) {
        if (i <= 0) {
            i = 10;
        }
        if (i > 25) {
            i = 25;
        }
        try {
            Bundle bundle = new Bundle();
            bundle.putString("keyword", str);
            bundle.putString("poiType", str2);
            bundle.putString("city", str3);
            bundle.putInt("size", i);
            bundle.putString("customerId", str4);
            a(2, bundle, 0L);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "addKeywordGeoFence");
        }
    }

    @Override // com.amap.api.fence.c
    public void b(List<DPoint> list, String str) {
        try {
            Bundle bundle = new Bundle();
            bundle.putParcelableArrayList("points", new ArrayList<>(list));
            bundle.putString("customerId", str);
            a(1, bundle, 0L);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "addPolygonGeoFence");
        }
    }

    final void e(Bundle bundle) {
        if (bundle != null) {
            try {
                if (bundle.isEmpty()) {
                    return;
                }
                ArrayList parcelableArrayList = bundle.getParcelableArrayList("points");
                String string = bundle.getString("customerId");
                int i = 1;
                if (parcelableArrayList != null && parcelableArrayList.size() > 2 && !TextUtils.isEmpty(string)) {
                    i = a(a(bundle, true, this.bCb));
                }
                Bundle bundle2 = new Bundle();
                bundle2.putInt("errorCode", i);
                a(1000, bundle2);
            } catch (Throwable th) {
                asj.b(th, "GeoFenceManager", "doAddGeoFence_polygon");
            }
        }
    }

    final void f(Bundle bundle) {
        if (bundle != null) {
            try {
                if (bundle.isEmpty()) {
                    return;
                }
                String string = bundle.getString("keyword");
                String string2 = bundle.getString("poiType");
                DPoint dPoint = (DPoint) bundle.getParcelable("centerPoint");
                float f = bundle.getFloat("aroundRadius", 3000.0f);
                int i = bundle.getInt("size", 10);
                String string3 = bundle.getString("customerId");
                int i2 = 1;
                if (!TextUtils.isEmpty(string3) && dPoint != null && !TextUtils.isEmpty(string)) {
                    if (dPoint.getLatitude() <= 90.0d && dPoint.getLatitude() >= -90.0d && dPoint.getLongitude() <= 180.0d && dPoint.getLongitude() >= -180.0d) {
                        String a2 = this.bCh.a(this.e, "http://restapi.amap.com/v3/place/around?", string, string2, String.valueOf(i), String.valueOf(asf.w(dPoint.getLatitude())), String.valueOf(asf.w(dPoint.getLongitude())), String.valueOf(Float.valueOf(f).intValue()));
                        if (a2 != null) {
                            ArrayList arrayList = new ArrayList();
                            Bundle bundle2 = new Bundle();
                            bundle2.putString("customerId", string3);
                            bundle2.putString("pendingIntentAction", this.g);
                            bundle2.putLong("expiration", -1L);
                            bundle2.putInt("activatesAction", this.i);
                            bundle2.putFloat("geoRadius", 200.0f);
                            int b2 = this.bCi.b(a2, arrayList, bundle2);
                            i2 = b2 == 10000 ? arrayList.isEmpty() ? 16 : ad(arrayList) : asf.c(b2);
                        } else {
                            i2 = 4;
                        }
                    }
                    asf.a("添加围栏失败", 1, "经纬度错误，传入的纬度：" + dPoint.getLatitude() + "传入的经度:" + dPoint.getLongitude(), new String[0]);
                }
                Bundle bundle3 = new Bundle();
                bundle3.putInt("errorCode", i2);
                a(1000, bundle3);
            } catch (Throwable th) {
                asj.b(th, "GeoFenceManager", "doAddGeoFence_nearby");
            }
        }
    }

    @Override // com.amap.api.fence.c
    public void fJ() {
        try {
            if (this.bCj != null) {
                this.bCj.gj();
                this.bCj.onDestroy();
                this.bCj = null;
            }
            c();
            if (this.bCg != null) {
                if (Build.VERSION.SDK_INT >= 18) {
                    this.bCg.quitSafely();
                } else {
                    this.bCg.quit();
                }
            }
            this.bCg = null;
            if (this.bCd != null) {
                this.bCd.clear();
                this.bCd = null;
            }
            this.bCh = null;
            if (this.bCb != null) {
                this.bCb.cancel();
            }
            this.bCb = null;
            this.l = null;
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "destroy");
        }
    }

    final void g(Bundle bundle) {
        int i;
        if (bundle != null) {
            try {
                if (bundle.isEmpty()) {
                    return;
                }
                String string = bundle.getString("keyword");
                String string2 = bundle.getString("poiType");
                String string3 = bundle.getString("city");
                int i2 = bundle.getInt("size", 10);
                String string4 = bundle.getString("customerId");
                Bundle bundle2 = new Bundle();
                bundle2.putString("customerId", string4);
                bundle2.putString("pendingIntentAction", this.g);
                bundle2.putLong("expiration", -1L);
                bundle2.putInt("activatesAction", this.i);
                bundle2.putFloat("geoRadius", 1000.0f);
                String a2 = this.bCh.a(this.e, "http://restapi.amap.com/v3/place/text?", string, string2, string3, String.valueOf(i2));
                if (!TextUtils.isEmpty(string4) && !TextUtils.isEmpty(string) && !TextUtils.isEmpty(string2)) {
                    if (a2 != null) {
                        ArrayList arrayList = new ArrayList();
                        ari ariVar = this.bCi;
                        int a3 = ari.a(a2, arrayList, bundle2);
                        i = a3 == 10000 ? arrayList.isEmpty() ? 16 : ad(arrayList) : asf.c(a3);
                    } else {
                        i = 4;
                    }
                    Bundle bundle3 = new Bundle();
                    bundle3.putInt("errorCode", i);
                    a(1000, bundle3);
                }
                i = 1;
                Bundle bundle32 = new Bundle();
                bundle32.putInt("errorCode", i);
                a(1000, bundle32);
            } catch (Throwable th) {
                asj.b(th, "GeoFenceManager", "doAddGeoFence_Keyword");
            }
        }
    }

    final void h(Bundle bundle) {
        int i;
        if (bundle != null) {
            try {
                if (bundle.isEmpty()) {
                    return;
                }
                String string = bundle.getString("keyword");
                String string2 = bundle.getString("customerId");
                String a2 = this.bCh.a(this.e, "http://restapi.amap.com/v3/config/district?", string);
                if (!TextUtils.isEmpty(string2) && !TextUtils.isEmpty(string)) {
                    if (a2 != null) {
                        Bundle bundle2 = new Bundle();
                        bundle2.putString("customerId", string2);
                        bundle2.putString("pendingIntentAction", this.g);
                        bundle2.putLong("expiration", -1L);
                        bundle2.putInt("activatesAction", this.i);
                        ArrayList arrayList = new ArrayList();
                        ari ariVar = this.bCi;
                        int c2 = ari.c(a2, arrayList, bundle2);
                        i = c2 == 10000 ? arrayList.isEmpty() ? 16 : ad(arrayList) : asf.c(c2);
                    } else {
                        i = 4;
                    }
                    Bundle bundle3 = new Bundle();
                    bundle3.putInt("errorCode", i);
                    a(1000, bundle3);
                }
                i = 1;
                Bundle bundle32 = new Bundle();
                bundle32.putInt("errorCode", i);
                a(1000, bundle32);
            } catch (Throwable th) {
                asj.b(th, "GeoFenceManager", "doAddGeoFence_district");
            }
        }
    }

    final void i(Bundle bundle) {
        try {
            if (this.bCc == null || bundle == null || bundle.isEmpty()) {
                return;
            }
            int i = bundle.getInt("errorCode");
            this.bCc.d((ArrayList) this.bCd.clone(), i);
            if (i != 0 || this.bCf == null) {
                return;
            }
            if (!d()) {
                a(7);
                a(7, (Bundle) null, 0L);
            } else {
                new Bundle().putParcelable("loc", this.bCk);
                a(6, (Bundle) null, 0L);
                a(5, bundle, 0L);
            }
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "resultAddGeoFenceFinished");
        }
    }

    final void j(Bundle bundle) {
        try {
            if (this.bCj == null || bundle == null || bundle.isEmpty()) {
                return;
            }
            long j = bundle.getLong(com.umeng.commonsdk.proguard.g.az);
            this.bCl.C(false);
            this.bCl.m(j);
            this.bCj.a(this.bCl);
            if (this.a) {
                return;
            }
            this.bCj.gi();
            this.a = true;
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "doStartContinueLocation");
        }
    }

    @Override // com.amap.api.fence.c
    public void s(String str, String str2) {
        try {
            Bundle bundle = new Bundle();
            bundle.putString("keyword", str);
            bundle.putString("customerId", str2);
            a(4, bundle, 0L);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceManager", "addDistricetGeoFence");
        }
    }
}
