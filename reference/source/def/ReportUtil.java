/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.asc
 * 原始类名 : ReportUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/asc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.location.AMapLocation;
import com.autonavi.aps.amapapi.model.AMapLocationServer;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONObject;

/* compiled from: ReportUtil.java */
/* loaded from: classes3.dex */
public final class ReportUtil {
    private static List<aqz> a = new ArrayList();

    public static synchronized void a(Context context) {
        synchronized (asc.class) {
            if (context != null) {
                try {
                    if (arz.Wx()) {
                        if (a != null && a.size() > 0) {
                            ArrayList arrayList = new ArrayList();
                            arrayList.addAll(a);
                            ara.b(arrayList, context);
                            a.clear();
                        }
                    }
                } catch (Throwable th) {
                    asj.b(th, "ReportUtil", "destroy");
                }
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x002e A[Catch: all -> 0x0046, Throwable -> 0x0048, TryCatch #1 {Throwable -> 0x0048, blocks: (B:10:0x0007, B:13:0x000e, B:18:0x001e, B:20:0x0028, B:22:0x002e, B:24:0x0036, B:28:0x003f), top: B:9:0x0007, outer: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:28:0x003f A[Catch: all -> 0x0046, Throwable -> 0x0048, TRY_LEAVE, TryCatch #1 {Throwable -> 0x0048, blocks: (B:10:0x0007, B:13:0x000e, B:18:0x001e, B:20:0x0028, B:22:0x002e, B:24:0x0036, B:28:0x003f), top: B:9:0x0007, outer: #0 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static synchronized void a(Context context, int i, AMapLocation aMapLocation) {
        synchronized (asc.class) {
            if (context != null) {
                if (aMapLocation != null) {
                    try {
                        if (arz.Wx()) {
                            String str = com.alipay.sdk.app.statistic.c.a;
                            boolean z = false;
                            int i2 = aMapLocation.getErrorCode() == 0 ? 1 : 0;
                            if (i != 2) {
                                switch (i) {
                                    case 5:
                                    case 6:
                                        str = com.alipay.sdk.app.statistic.c.a;
                                        z = true;
                                        break;
                                }
                                if (aMapLocation.getErrorCode() != 0) {
                                    int errorCode = aMapLocation.getErrorCode();
                                    if (errorCode != 11) {
                                        switch (errorCode) {
                                        }
                                    }
                                    str = com.alipay.sdk.app.statistic.c.a;
                                    z = true;
                                }
                                if (z) {
                                    b(context, "O005", i2, str);
                                }
                            }
                            str = "cache";
                            z = true;
                            if (aMapLocation.getErrorCode() != 0) {
                            }
                            if (z) {
                            }
                        }
                    } catch (Throwable th) {
                        asj.b(th, "ReportUtil", "reportBatting");
                    }
                }
            }
        }
    }

    public static synchronized void a(Context context, asb asbVar) {
        int i;
        synchronized (asc.class) {
            if (context != null) {
                try {
                    if (arz.Wx()) {
                        AMapLocationServer WG = asbVar.WG();
                        int intValue = Long.valueOf(asbVar.b() - asbVar.a()).intValue();
                        String str = com.alipay.sdk.app.statistic.c.a;
                        boolean z = true;
                        boolean z2 = false;
                        if (WG != null) {
                            i = Long.valueOf(WG.i()).intValue();
                            switch (WG.fS()) {
                                case 1:
                                    z = false;
                                    break;
                                case 2:
                                case 4:
                                    str = "cache";
                                    z2 = true;
                                    break;
                                case 5:
                                case 6:
                                    str = com.alipay.sdk.app.statistic.c.a;
                                    break;
                            }
                        } else {
                            i = 0;
                        }
                        if (z) {
                            if (!z2) {
                                JSONObject jSONObject = new JSONObject();
                                jSONObject.put("param_int_first", i);
                                jSONObject.put("param_int_second", intValue);
                                a(context, "O003", jSONObject);
                            }
                            b(context, "O002", intValue, str);
                        }
                    }
                } catch (Throwable th) {
                    asj.b(th, "ReportUtil", "reportLBSLocUseTime");
                }
            }
        }
    }

    public static synchronized void a(Context context, String str) {
        synchronized (asc.class) {
            try {
                b(context, "O007", Integer.MAX_VALUE, str);
            } catch (Throwable th) {
                asj.b(th, "ReportUtil", "reportDex_triggerDownload");
            }
        }
    }

    public static synchronized void a(Context context, String str, int i) {
        synchronized (asc.class) {
            try {
                b(context, "O009", i, str);
            } catch (Throwable th) {
                asj.b(th, "ReportUtil", "reportDex_dexLoadClass");
            }
        }
    }

    private static synchronized void a(Context context, String str, JSONObject jSONObject) {
        synchronized (asc.class) {
            if (context != null) {
                try {
                    if (arz.Wx()) {
                        aqz aqzVar = new StatisticsEntity(context, "loc", "3.2.0", str);
                        aqzVar.a(jSONObject.toString());
                        a.add(aqzVar);
                        if (a.size() >= 30) {
                            ArrayList arrayList = new ArrayList();
                            arrayList.addAll(a);
                            ara.b(arrayList, context);
                            a.clear();
                        }
                    }
                } catch (Throwable th) {
                    asj.b(th, "ReportUtil", "applyStatistics");
                }
            }
        }
    }

    public static synchronized void a(String str, String str2) {
        synchronized (asc.class) {
            try {
                aph.a(asj.ej("loc"), str2, str);
            } catch (Throwable th) {
                asj.b(th, "ReportUtil", "reportLog");
            }
        }
    }

    public static synchronized void b(Context context, asb asbVar) {
        synchronized (asc.class) {
            if (context != null) {
                try {
                    if (arz.Wx()) {
                        b(context, "O004", Long.valueOf(asbVar.b() - asbVar.a()).intValue(), null);
                    }
                } catch (Throwable th) {
                    asj.b(th, "ReportUtil", "reportGPSLocUseTime");
                }
            }
        }
    }

    private static synchronized void b(Context context, String str, int i, String str2) {
        synchronized (asc.class) {
            if (context != null) {
                try {
                    if (arz.Wx()) {
                        JSONObject jSONObject = new JSONObject();
                        if (!TextUtils.isEmpty(str2)) {
                            jSONObject.put("param_string_first", str2);
                        }
                        if (i != Integer.MAX_VALUE) {
                            jSONObject.put("param_int_first", i);
                        }
                        a(context, str, jSONObject);
                    }
                } catch (Throwable th) {
                    asj.b(th, "ReportUtil", "applyStatisticsEx");
                }
            }
        }
    }

    public static synchronized boolean b(Context context, ast astVar) {
        boolean z;
        synchronized (asc.class) {
            try {
                z = aqb.b(context, astVar);
            } catch (Throwable th) {
                throw th;
            }
        }
        return z;
    }

    public static synchronized void c(Context context, String str, int i) {
        synchronized (asc.class) {
            try {
                b(context, "O010", i, str);
            } catch (Throwable th) {
                asj.b(th, "ReportUtil", "reportDex_dexFunction");
            }
        }
    }
}
