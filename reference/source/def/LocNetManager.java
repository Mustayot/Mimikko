/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.arv
 * 原始类名 : LocNetManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/arv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Proxy;
import android.os.Build;
import android.text.TextUtils;
import com.alibaba.sdk.android.oss.common.OSSConstants;
import com.tencent.sonic.sdk.SonicSession;
import def.AuthUtil;
import def.AuthConfigManager;
import DoubleSupplier.reactivex.annotations.SchedulerSupport;
import java.util.HashMap;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import org.json.JSONObject;

/* compiled from: LocNetManager.java */
/* loaded from: classes3.dex */
public final class LocNetManager {
    private static arv bEY;
    private aqq bEZ;
    private Object d;
    private Context g;
    private boolean l;
    private String e = "apilocatesrc.amap.com";
    private boolean f = false;
    volatile int a = 0;
    private String h = "com.autonavi.httpdns.HttpDnsManager";
    private int i = 0;
    private ExecutorService bFa = null;
    private int k = asj.c;

    /* compiled from: LocNetManager.java */
    class R implements Runnable {
        private arw bFb;

        a(arw arwVar) {
            this.bFb = null;
            this.bFb = arwVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            arv.this.a++;
            arv.this.a(this.bFb);
            arv arvVar = arv.this;
            arvVar.a--;
        }
    }

    private arv(Context context) {
        this.bEZ = null;
        this.d = null;
        int i = 0;
        this.g = null;
        this.l = false;
        this.g = context;
        try {
            if (this.d == null && !this.l) {
                ast P = asj.P("HttpDNS", com.daasuu.ei.a.VERSION_NAME);
                this.l = asc.b(context, P);
                if (this.l) {
                    try {
                        this.d = aqb.a(context, P, this.h, null, new Class[]{Context.class}, new Object[]{context});
                    } catch (Throwable unused) {
                    }
                    if (this.d != null) {
                        i = 1;
                    }
                    asc.a(context, "HttpDns", i);
                } else {
                    this.l = true;
                }
            }
        } catch (Throwable th) {
            asj.b(th, "APS", "initHttpDns");
        }
        this.bEZ = aqq.VQ();
    }

    private String a(Context context, String str) {
        if (!c(context)) {
            return null;
        }
        try {
            return (String) aqh.f(this.d, "getIpByHostAsync", str);
        } catch (Throwable unused) {
            asc.c(context, "HttpDns", 0);
            return null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:16:0x003f A[ADDED_TO_REGION] */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v15 */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v5 */
    /* JADX WARN: Type inference failed for: r3v7 */
    /* JADX WARN: Type inference failed for: r3v8 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static boolean b(Context context) {
        Throwable th;
        String str;
        ?? r3 = 0;
        try {
            if (Build.VERSION.SDK_INT >= 14) {
                str = System.getProperty("http.proxyHost");
                try {
                    String property = System.getProperty("http.proxyPort");
                    if (property == null) {
                        property = "-1";
                    }
                    r3 = Integer.parseInt(property);
                } catch (Throwable th2) {
                    th = th2;
                    th.printStackTrace();
                    r3 = -1;
                    if (str == null) {
                    }
                }
            } else {
                String host = Proxy.getHost(context);
                try {
                    r3 = Proxy.getPort(context);
                    str = host;
                } catch (Throwable th3) {
                    th = th3;
                    str = host;
                    th.printStackTrace();
                    r3 = -1;
                    if (str == null) {
                    }
                }
            }
        } catch (Throwable th4) {
            String str2 = r3;
            th = th4;
            str = str2;
        }
        return str == null && r3 != -1;
    }

    public static arv bT(Context context) {
        if (bEY == null) {
            bEY = new LocNetManager(context);
        }
        return bEY;
    }

    private boolean c(Context context) {
        return (this.d == null || b(context)) ? false : true;
    }

    public final int a() {
        return this.i;
    }

    public final aqw a(Context context, JSONObject jSONObject, byte[] bArr, String str, boolean z) throws Throwable {
        if (asf.f(jSONObject, "httptimeout")) {
            try {
                this.k = jSONObject.getInt("httptimeout");
            } catch (Throwable th) {
                asj.b(th, "LocNetManager", "req");
            }
        }
        if (asf.b(asf.bX(context)) == -1) {
            return null;
        }
        HashMap hashMap = new HashMap();
        arw arwVar = new LocationRequest(context, asj.ej("loc"));
        hashMap.clear();
        hashMap.put("Content-Type", OSSConstants.DEFAULT_OBJECT_CONTENT_TYPE);
        hashMap.put("Accept-Encoding", "gzip");
        hashMap.put("gzipped", "1");
        hashMap.put("Connection", "Keep-Alive");
        hashMap.put("User-Agent", "AMAP_Location_SDK_Android 3.2.0");
        hashMap.put("KEY", asr.f(context));
        hashMap.put("enginever", "4.7");
        String a2 = ass.b.a();
        String a3 = ass.b.a(context, a2, "key=" + asr.f(context));
        hashMap.put("ts", a2);
        hashMap.put("scode", a3);
        String str2 = z ? "loc" : "locf";
        hashMap.put("encr", "1");
        arwVar.i = z;
        arwVar.j = String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s&loc_channel=%s", "3.2.0", str2, 3);
        arwVar.f = hashMap;
        arwVar.g = str;
        arwVar.h = asf.a(bArr);
        arwVar.b(ass.b.a(context));
        HashMap hashMap2 = new HashMap();
        hashMap2.put("output", "bin");
        hashMap2.put("policy", "3103");
        arwVar.k = hashMap2;
        arwVar.a(this.k);
        arwVar.b(this.k);
        this.f = false;
        boolean optBoolean = jSONObject.optBoolean("locationProtocol", false);
        if (optBoolean) {
            arwVar.g = arwVar.b().replace(SonicSession.OFFLINE_MODE_HTTP, com.alipay.sdk.cons.b.a);
        } else {
            if ((arz.a.b(context, "pref", "dns_faile_count_total", 0L) < 2) && c(context) && !"http://abroad.apilocate.amap.com/mobile/binary".equals(arwVar.b())) {
                String a4 = a(context, this.e);
                if (!z && TextUtils.isEmpty(a4)) {
                    a4 = arz.a.a(context, "ip", "last_ip", "");
                }
                if (!TextUtils.isEmpty(a4)) {
                    this.f = true;
                    try {
                        SharedPreferences.Editor edit = context.getSharedPreferences("ip", 0).edit();
                        edit.putString("last_ip", a4);
                        arz.a.a(edit);
                    } catch (Throwable th2) {
                        asj.b(th2, "SPUtil", "setPrefsInt");
                    }
                    arwVar.g = asj.b().replace("apilocatesrc.amap.com", a4);
                    arwVar.a().put(com.alipay.sdk.cons.c.f, "apilocatesrc.amap.com");
                }
            }
        }
        long b = asf.b();
        try {
            aqw a5 = this.bEZ.a(arwVar, optBoolean);
            this.i = Long.valueOf(asf.b() - b).intValue();
            if (this.f) {
                arz.a.a(context, "pref", "dns_faile_count_total", 0L);
            }
            return a5;
        } catch (Throwable th3) {
            if (this.f) {
                try {
                    if (this.a <= 5) {
                        if (this.bFa == null || this.bFa.isShutdown()) {
                            this.bFa = aph.VI();
                        }
                        this.bFa.submit(new R(arwVar));
                    }
                } catch (Throwable unused) {
                }
            }
            throw th3;
        }
    }

    public final String a(byte[] bArr, Context context, String str, boolean z) {
        if (asf.b(asf.bX(context)) == -1) {
            return null;
        }
        HashMap hashMap = new HashMap();
        arw arwVar = new LocationRequest(context, asj.ej("loc"));
        hashMap.clear();
        hashMap.put("Content-Type", "application/x-www-form-urlencoded");
        hashMap.put("Connection", "Keep-Alive");
        if (z) {
            hashMap.put("User-Agent", "AMAP_Location_SDK_Android 3.2.0");
            HashMap hashMap2 = new HashMap();
            hashMap2.put(SchedulerSupport.CUSTOM, "26260A1F00020002");
            hashMap2.put("key", asr.f(context));
            String a2 = ass.b.a();
            String a3 = ass.b.a(context, a2, asy.s(hashMap2));
            hashMap2.put("ts", a2);
            hashMap2.put("scode", a3);
            arwVar.b(bArr);
            arwVar.i = true;
            arwVar.j = String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s&loc_channel=%s", "3.2.0", "loc", 3);
            arwVar.k = hashMap2;
        }
        arwVar.f = hashMap;
        arwVar.g = str;
        if (!z) {
            arwVar.h = bArr;
        }
        arwVar.b(ass.b.a(context));
        arwVar.a(asj.c);
        arwVar.b(asj.c);
        try {
            return new String(this.bEZ.a(arwVar), "utf-8");
        } catch (Throwable th) {
            asj.b(th, "LocNetManager", "post");
            return null;
        }
    }

    final synchronized void a(arw arwVar) {
        try {
            arwVar.g = asj.b();
            long b = arz.a.b(this.g, "pref", "dns_faile_count_total", 0L);
            if (b >= 2) {
                return;
            }
            this.bEZ.a(arwVar, false);
            long j = b + 1;
            if (j >= 2) {
                asd.a(this.g, "HttpDNS", "dns faile too much");
            }
            arz.a.a(this.g, "pref", "dns_faile_count_total", j);
        } catch (Throwable unused) {
            arz.a.a(this.g, "pref", "dns_faile_count_total", 0L);
        }
    }
}
