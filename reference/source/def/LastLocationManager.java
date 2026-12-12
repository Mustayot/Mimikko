/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aso
 * 原始类名 : LastLocationManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aso.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.location.AMapLocation;
import java.util.List;
import org.json.JSONObject;

/* compiled from: LastLocationManager.java */
/* loaded from: classes3.dex */
public final class LastLocationManager {
    private Context a;
    private String b;
    private apn bGx;
    private ars bGv = null;
    private ars bGw = null;
    private long f = 0;

    public aso(Context context) {
        this.b = null;
        this.bGx = null;
        this.a = context.getApplicationContext();
        try {
            this.b = arn.a("MD5", asv.q(this.a));
            apm V = apn.V(art.class);
            if (V != null) {
                this.bGx = new DBOperation(context, V, asf.j());
            }
        } catch (Throwable th) {
            asj.b(th, "LastLocationManager", "<init>:DBOperation");
        }
    }

    private synchronized ars WJ() {
        Throwable th;
        ars arsVar;
        byte[] e;
        byte[] e2;
        String str = null;
        if (this.a == null) {
            return null;
        }
        try {
        } catch (Throwable th2) {
            th = th2;
            arsVar = null;
        }
        if (this.bGx == null) {
            return null;
        }
        List g = this.bGx.g("_id=1", ars.class);
        if (g == null || g.size() <= 0) {
            arsVar = null;
        } else {
            arsVar = (ars) g.get(0);
            try {
                byte[] b = asw.b(arsVar.c());
                String str2 = (b == null || b.length <= 0 || (e2 = arn.e(b, this.b)) == null || e2.length <= 0) ? null : new String(e2, "UTF-8");
                byte[] b2 = asw.b(arsVar.b());
                if (b2 != null && b2.length > 0 && (e = arn.e(b2, this.b)) != null && e.length > 0) {
                    str = new String(e, "UTF-8");
                }
                arsVar.a(str);
                str = str2;
            } catch (Throwable th3) {
                th = th3;
                asj.b(th, "LastLocationManager", "readLastFix");
                return arsVar;
            }
        }
        if (!TextUtils.isEmpty(str)) {
            AMapLocation aMapLocation = new AMapLocation("");
            asj.a(aMapLocation, new JSONObject(str));
            if (asf.d(aMapLocation)) {
                arsVar.b(aMapLocation);
            }
        }
        return arsVar;
    }

    private synchronized void b(ars arsVar) {
        String str;
        if (arsVar != null) {
            try {
                if (asf.c(arsVar.Wv()) && this.bGx != null) {
                    String gh = arsVar.Wv().gh();
                    String b = arsVar.b();
                    this.bGw = arsVar;
                    String str2 = null;
                    if (TextUtils.isEmpty(gh)) {
                        str = null;
                    } else {
                        str = asw.a(arn.d(gh.getBytes("UTF-8"), this.b));
                        if (!TextUtils.isEmpty(b)) {
                            str2 = asw.a(arn.d(b.getBytes("UTF-8"), this.b));
                        }
                    }
                    if (!TextUtils.isEmpty(str)) {
                        ars arsVar2 = new LastLocationInfo();
                        arsVar2.b(str);
                        arsVar2.a(asf.b());
                        arsVar2.a(str2);
                        this.bGx.a(arsVar2, "_id=1");
                        this.f = asf.b();
                    }
                }
            } catch (Throwable th) {
                asj.b(th, "LastLocationManager", "saveLastFix");
            }
        }
    }

    public final synchronized AMapLocation Wv() {
        if (this.bGv == null) {
            this.bGv = WJ();
        }
        if (this.bGv == null) {
            return null;
        }
        if (!asf.c(this.bGv.Wv())) {
            return null;
        }
        return this.bGv.Wv();
    }

    public final synchronized void a(ars arsVar) {
        if (this.a == null || arsVar == null || !asf.c(arsVar.Wv()) || arsVar.Wv().fS() == 2) {
            return;
        }
        try {
            this.bGv = arsVar;
            if (this.bGw == null || asf.a(this.bGw.Wv(), arsVar.Wv()) > 50.0f) {
                if (asf.b() - this.f > 30000) {
                    b(arsVar);
                }
            }
        } catch (Throwable th) {
            asj.b(th, "LastLocationManager", "setLastFix");
        }
    }

    public final synchronized void b() {
        try {
            b(this.bGv);
            this.f = 0L;
        } catch (Throwable th) {
            asj.b(th, "LastLocationManager", "destroy");
        }
    }

    public final AMapLocation ek(String str) {
        if (this.bGv == null) {
            this.bGv = WJ();
        }
        if (this.bGv == null || this.bGv.Wv() == null) {
            return null;
        }
        if (!TextUtils.isEmpty(str)) {
            aro.Ws();
            if (!aro.a(this.bGv.b(), str)) {
                return null;
            }
        } else if (asf.b() - this.bGv.d() > 30000) {
            return null;
        }
        AMapLocation Wv = this.bGv.Wv();
        Wv.F(4);
        return Wv;
    }
}
