package com.amap.api.fence;

import android.app.PendingIntent;
import android.content.Context;
import com.amap.api.location.DPoint;
import def.apg;
import def.aqb;
import def.asj;
import java.util.List;

/* compiled from: GeoFenceClient.java */
/* loaded from: classes.dex */
public class a {
    public static final int oh = 1;
    public static final int oi = 2;
    public static final int oj = 4;
    private Context a;
    private c ol;

    public a(Context context) {
        this.a = null;
        this.ol = null;
        try {
            if (context == null) {
                throw new IllegalArgumentException("Context参数不能为null");
            }
            this.a = context.getApplicationContext();
            this.ol = H(this.a);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceClient", "<init>");
        }
    }

    private static c H(Context context) {
        c apgVar;
        try {
            apgVar = (c) aqb.a(context, asj.ej("loc"), "com.amap.api.fence.GeoFenceManagerWrapper", apg.class, new Class[]{Context.class}, new Object[]{context});
        } catch (Throwable unused) {
            apgVar = new apg(context);
        }
        return apgVar == null ? new apg(context) : apgVar;
    }

    public void D(int i) {
        try {
            this.ol.D(i);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceClient", "setActivatesAction");
        }
    }

    public void a(b bVar) {
        try {
            this.ol.a(bVar);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceClient", "setGeoFenceListener");
        }
    }

    public void a(DPoint dPoint, float f, String str) {
        try {
            this.ol.b(dPoint, f, str);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceClient", "addGeoFence circular");
        }
    }

    public void a(String str, String str2, DPoint dPoint, float f, int i, String str3) {
        try {
            this.ol.b(str, str2, dPoint, f, i, str3);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceClient", "addGeoFence searche");
        }
    }

    public void a(String str, String str2, String str3, int i, String str4) {
        try {
            this.ol.b(str, str2, str3, i, str4);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceClient", "addGeoFence searche");
        }
    }

    public void a(List<DPoint> list, String str) {
        try {
            this.ol.b(list, str);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceClient", "addGeoFence polygon");
        }
    }

    public PendingIntent ab(String str) {
        try {
            return this.ol.ab(str);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceClient", "creatPendingIntent");
            return null;
        }
    }

    public void fJ() {
        try {
            this.ol.fJ();
        } catch (Throwable th) {
            asj.b(th, "GeoFenceClient", "removeGeoFence");
        }
    }

    public void r(String str, String str2) {
        try {
            this.ol.s(str, str2);
        } catch (Throwable th) {
            asj.b(th, "GeoFenceClient", "addGeoFence district");
        }
    }
}
