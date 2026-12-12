/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.arr
 * 原始类名 : HeatMap
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/arr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.text.TextUtils;
import com.autonavi.aps.amapapi.model.AMapLocationServer;
import def.AuthUtil;
import java.util.Hashtable;
import org.json.JSONObject;

/* compiled from: HeatMap.java */
/* loaded from: classes3.dex */
public final class HeatMap {
    private static arr bEW;
    private Hashtable<String, JSONObject> bET = new Hashtable<>();
    private boolean c = false;

    private arr() {
    }

    public static synchronized arr Wu() {
        arr arrVar;
        synchronized (arr.class) {
            if (bEW == null) {
                bEW = new HeatMap();
            }
            arrVar = bEW;
        }
        return arrVar;
    }

    public final void a(Context context) {
        if (are.a && !this.c) {
            asf.b();
            try {
                arq.Wt().a(context);
            } catch (Throwable th) {
                asj.b(th, "HeatMap", "loadDB");
            }
            this.c = true;
        }
    }

    public final synchronized void a(Context context, String str, AMapLocationServer aMapLocationServer) {
        String str2 = null;
        if (asf.e(aMapLocationServer) && context != null && are.a) {
            if (this.bET.size() > 500) {
                str2 = arg.g(aMapLocationServer.getLatitude(), aMapLocationServer.getLongitude());
                if (!this.bET.containsKey(str2)) {
                    return;
                }
            }
            if (str2 == null) {
                str2 = arg.g(aMapLocationServer.getLatitude(), aMapLocationServer.getLongitude());
            }
            String str3 = str2;
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("key", str);
                jSONObject.put("lat", aMapLocationServer.getLatitude());
                jSONObject.put("lon", aMapLocationServer.getLongitude());
                a(context, str3, jSONObject.toString(), 1, asf.a(), true);
            } catch (Throwable th) {
                asj.b(th, "HeatMap", "update");
            }
        }
    }

    public final synchronized void a(Context context, String str, String str2, int i, long j, boolean z) {
        if (context != null) {
            if (!TextUtils.isEmpty(str)) {
                if (are.a) {
                    JSONObject jSONObject = this.bET.get(str);
                    if (jSONObject == null) {
                        jSONObject = new JSONObject();
                    }
                    try {
                        jSONObject.put("x", str2);
                        jSONObject.put("time", j);
                        if (this.bET.containsKey(str)) {
                            jSONObject.put("num", jSONObject.getInt("num") + i);
                        } else {
                            jSONObject.put("num", i);
                        }
                    } catch (Throwable th) {
                        asj.b(th, "HeatMap", "update1");
                    }
                    this.bET.put(str, jSONObject);
                    if (!asj.i && !arz.a.d(context, "pref", "ddex", false) && i >= 120) {
                        asj.i = true;
                        arz.a.c(context, "pref", "ddex", true);
                        asc.a(context, "OffLocation");
                    }
                    if (z) {
                        try {
                            arq.Wt().a(context, str, str2, j);
                        } catch (Throwable th2) {
                            asj.b(th2, "HeatMap", "update");
                        }
                    }
                }
            }
        }
    }

    public final void b() {
        arr Wu = Wu();
        if (!Wu.bET.isEmpty()) {
            Wu.bET.clear();
        }
        this.c = false;
    }
}
