/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqj
 * 原始类名 : DynamicExceptionHandler
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.text.TextUtils;
import java.lang.Thread;

/* compiled from: DynamicExceptionHandler.java */
/* loaded from: classes3.dex */
public final class DynamicExceptionHandler implements Thread.UncaughtExceptionHandler {
    private static aqj bCN;
    private Thread.UncaughtExceptionHandler bCO = Thread.getDefaultUncaughtExceptionHandler();
    private Context c;

    private aqj(Context context, ast astVar) {
        this.c = context.getApplicationContext();
        Thread.setDefaultUncaughtExceptionHandler(this);
    }

    static synchronized aqj f(Context context, ast astVar) {
        aqj aqjVar;
        synchronized (aqj.class) {
            if (bCN == null) {
                bCN = new DynamicExceptionHandler(context, astVar);
            }
            aqjVar = bCN;
        }
        return aqjVar;
    }

    @Override // java.lang.Thread.UncaughtExceptionHandler
    public final void uncaughtException(Thread thread, Throwable th) {
        apn apnVar;
        Context context;
        String str;
        String a = asy.a(th);
        try {
            if (!TextUtils.isEmpty(a)) {
                if ((a.contains("amapdynamic") || a.contains("admic")) && a.contains("com.amap.api")) {
                    apn apnVar2 = new DBOperation(this.c, aqk.VN());
                    if (a.contains("loc")) {
                        aqb.a(apnVar2, this.c, "loc");
                    }
                    if (a.contains("navi")) {
                        aqb.a(apnVar2, this.c, "navi");
                    }
                    if (a.contains("sea")) {
                        aqb.a(apnVar2, this.c, "sea");
                    }
                    if (a.contains("2dmap")) {
                        aqb.a(apnVar2, this.c, "2dmap");
                    }
                    if (a.contains("3dmap")) {
                        aqb.a(apnVar2, this.c, "3dmap");
                    }
                } else {
                    if (a.contains("com.autonavi.aps.amapapi.offline")) {
                        apnVar = new DBOperation(this.c, aqk.VN());
                        context = this.c;
                        str = "OfflineLocation";
                    } else if (a.contains("com.data.carrier_v4")) {
                        apnVar = new DBOperation(this.c, aqk.VN());
                        context = this.c;
                        str = "Collection";
                    } else if (a.contains("com.autonavi.aps.amapapi.httpdns") || a.contains("com.autonavi.httpdns")) {
                        apnVar = new DBOperation(this.c, aqk.VN());
                        context = this.c;
                        str = "HttpDNS";
                    }
                    aqb.a(apnVar, context, str);
                }
            }
        } catch (Throwable th2) {
            atb.b(th2, "DynamicExceptionHandler", "uncaughtException");
        }
        if (this.bCO != null) {
            this.bCO.uncaughtException(thread, th);
        }
    }
}
