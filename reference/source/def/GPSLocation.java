/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.asn
 * 原始类名 : GPSLocation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/asn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.location.GpsSatellite;
import android.location.GpsStatus;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.location.CoordinateConverter;
import com.amap.api.location.DPoint;
import def.AuthUtil;
import def.AMapLocationManager;
import java.util.Iterator;

/* compiled from: GPSLocation.java */
/* loaded from: classes3.dex */
public final class GPSLocation {
    Handler a;
    Context b;
    LocationManager bGn;
    AMapLocationClientOption bGo;
    asb bGp;
    CoordinateConverter bGq;
    private long k = 0;
    boolean g = false;
    long h = 0;
    private LocationListener bGr = new LocationListener() { // from class: def.asn.1
        /* JADX WARN: Code restructure failed: missing block: B:46:0x0113, code lost:
        
            if ((r5 - r13.bGu.h) > (r13.bGu.bGo.gp() - 8000)) goto L34;
         */
        @Override // android.location.LocationListener
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final void onLocationChanged(Location location) {
            Message obtain;
            Handler handler;
            if (asn.this.a != null) {
                asn.this.a.removeMessages(8);
            }
            if (location == null) {
                return;
            }
            try {
                AMapLocation aMapLocation = new AMapLocation(location);
                Bundle extras = location.getExtras();
                int i = extras != null ? extras.getInt("satellites") : 0;
                if (asf.a(location, asn.this.i) && !asn.this.bGo.go()) {
                    aMapLocation.setErrorCode(15);
                    location.setLatitude(0.0d);
                    location.setLongitude(0.0d);
                }
                asn.this.bGp.b(asf.b());
                if (asj.i(location.getLatitude(), location.getLongitude()) && asn.this.bGo.gd()) {
                    aMapLocation.F(1);
                    DPoint gD = asn.this.bGq.b(new DPoint(location.getLatitude(), location.getLongitude())).a(CoordinateConverter.CoordType.GPS).gD();
                    aMapLocation.setLatitude(gD.getLatitude());
                    aMapLocation.setLongitude(gD.getLongitude());
                } else {
                    aMapLocation.setLatitude(location.getLatitude());
                    aMapLocation.setLongitude(location.getLongitude());
                    aMapLocation.F(1);
                }
                aMapLocation.G(i);
                long b = asf.b();
                if (b - asn.this.h < asn.this.bGo.gp() - 200) {
                    if (asn.this.a != null) {
                        obtain = Message.obtain();
                        if (asn.this.bGo.gp() > 8000) {
                        }
                        if (asn.this.bGo.gp() <= 8000) {
                            obtain.obj = aMapLocation;
                        }
                        obtain.what = 5;
                        handler = asn.this.a;
                        handler.sendMessage(obtain);
                    }
                    if (!asj.j) {
                        asj.j = true;
                        arz.a.c(asn.this.b, "pref", "colde", true);
                        asc.a(asn.this.b, "Collertor");
                    }
                    if (asn.this.k != 0) {
                        return;
                    } else {
                        return;
                    }
                }
                asn.this.h = asf.b();
                if (asn.this.a != null) {
                    obtain = Message.obtain();
                    obtain.obj = aMapLocation;
                    obtain.what = 2;
                    handler = asn.this.a;
                    handler.sendMessage(obtain);
                }
                if (!asj.j && !arz.a.d(asn.this.b, "pref", "colde", false)) {
                    asj.j = true;
                    arz.a.c(asn.this.b, "pref", "colde", true);
                    asc.a(asn.this.b, "Collertor");
                }
                if (asn.this.k != 0 || asn.this.g) {
                    return;
                }
                asc.b(asn.this.b, asn.this.bGp);
                asn.this.g = true;
                return;
            } catch (Throwable th) {
                asj.b(th, "GPSLocation", "onLocationChanged");
            }
            asj.b(th, "GPSLocation", "onLocationChanged");
        }

        @Override // android.location.LocationListener
        public final void onProviderDisabled(String str) {
            try {
                if (!"gps".equals(str) || asn.this.a == null) {
                    return;
                }
                asn.this.a.sendEmptyMessage(3);
            } catch (Throwable th) {
                asj.b(th, "GPSLocation", "onProviderDisabled");
            }
        }

        @Override // android.location.LocationListener
        public final void onProviderEnabled(String str) {
        }

        @Override // android.location.LocationListener
        public final void onStatusChanged(String str, int i, Bundle bundle) {
            if (i == 0 || i == 1) {
                try {
                    if (asn.this.a != null) {
                        asn.this.a.sendEmptyMessage(3);
                    }
                } catch (Throwable th) {
                    asj.b(th, "GPSLocation", "onStatusChanged");
                }
            }
        }
    };
    public int i = 0;
    GpsStatus bGs = null;
    private GpsStatus.Listener bGt = new GpsStatus.Listener() { // from class: def.asn.2
        @Override // android.location.GpsStatus.Listener
        public final void onGpsStatusChanged(int i) {
            asn.this.bGs = asn.this.bGn.getGpsStatus(asn.this.bGs);
            if (i != 4) {
                return;
            }
            Iterator<GpsSatellite> it = asn.this.bGs.getSatellites().iterator();
            int i2 = 0;
            int maxSatellites = asn.this.bGs.getMaxSatellites();
            while (it.hasNext() && i2 < maxSatellites) {
                if (it.next().usedInFix()) {
                    i2++;
                }
            }
            asn.this.i = i2;
        }
    };

    public asn(Context context, ash.d dVar) {
        this.bGp = null;
        this.bGq = null;
        this.b = context;
        this.bGq = new CoordinateConverter(this.b.getApplicationContext());
        this.a = dVar;
        this.bGn = (LocationManager) this.b.getSystemService("location");
        this.bGp = new ReportEntity();
    }

    public final void a() {
        if (this.bGn == null) {
            return;
        }
        if (this.bGr != null) {
            this.bGn.removeUpdates(this.bGr);
        }
        if (this.bGt != null) {
            this.bGn.removeGpsStatusListener(this.bGt);
        }
        if (this.a != null) {
            this.a.removeMessages(8);
        }
        this.i = 0;
        this.k = 0L;
        this.g = false;
    }

    final void a(float f) {
        try {
            try {
                Looper myLooper = Looper.myLooper();
                if (myLooper == null) {
                    myLooper = this.b.getMainLooper();
                }
                Looper looper = myLooper;
                this.k = asf.b();
                this.bGp.a(this.k);
                try {
                    this.bGn.sendExtraCommand("gps", "force_xtra_injection", new Bundle());
                } catch (Throwable unused) {
                }
                this.bGn.requestLocationUpdates("gps", (this.bGo == null || this.bGo.gp() >= 1000) ? 1000L : this.bGo.gp(), 0.0f, this.bGr, looper);
                this.bGn.addGpsStatusListener(this.bGt);
                if (this.a == null || this.bGo.gu() != AMapLocationClientOption.AMapLocationMode.Device_Sensors) {
                    return;
                }
                Message obtain = Message.obtain();
                AMapLocation aMapLocation = new AMapLocation("");
                aMapLocation.setProvider("gps");
                aMapLocation.setErrorCode(14);
                aMapLocation.aj("no enough satellites");
                aMapLocation.F(1);
                obtain.obj = aMapLocation;
                obtain.what = 8;
                this.a.sendMessageDelayed(obtain, this.bGo.gz());
            } catch (Throwable th) {
                asj.b(th, "GPSLocation", "requestLocationUpdates part2");
            }
        } catch (SecurityException e) {
            if (AMapLocationClientOption.AMapLocationMode.Device_Sensors.equals(this.bGo.gu())) {
                Message obtain2 = Message.obtain();
                AMapLocation aMapLocation2 = new AMapLocation("");
                aMapLocation2.setProvider("gps");
                aMapLocation2.setErrorCode(12);
                aMapLocation2.aj(e.getMessage());
                aMapLocation2.F(1);
                obtain2.what = 2;
                obtain2.obj = aMapLocation2;
                if (this.a != null) {
                    this.a.sendMessage(obtain2);
                }
            }
        }
    }
}
