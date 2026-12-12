package com.alipay.sdk.tid;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.alipay.sdk.util.c;
import java.util.Random;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class b {
    public static final String a = "alipay_tid_storage";
    public static final String b = "tidinfo";
    public static final String c = "upgraded_from_db";
    public static final String d = "tid";
    public static final String e = "client_key";
    public static final String f = "timestamp";
    public static final String g = "vimei";
    public static final String h = "vimsi";
    private static Context i;
    private static b o;
    private String j;
    private String k;
    private long l;
    private String m;
    private String n;
    private boolean p = false;

    private void o() {
    }

    public static synchronized b a(Context context) {
        b bVar;
        synchronized (b.class) {
            if (o == null) {
                c.b("TidStorage", "getInstance");
                o = new b();
            }
            if (i == null) {
                o.b(context);
            }
            bVar = o;
        }
        return bVar;
    }

    private void b(Context context) {
        if (context != null) {
            c.b("TidStorage", "TidStorage.initialize context != null");
            i = context.getApplicationContext();
        }
        if (this.p) {
            return;
        }
        this.p = true;
        k();
        l();
    }

    /* JADX WARN: Code restructure failed: missing block: B:45:0x0079, code lost:
    
        if (r2 == null) goto L52;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00b4  */
    /* JADX WARN: Type inference failed for: r2v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v14, types: [com.alipay.sdk.tid.a] */
    /* JADX WARN: Type inference failed for: r2v17 */
    /* JADX WARN: Type inference failed for: r2v18 */
    /* JADX WARN: Type inference failed for: r2v19 */
    /* JADX WARN: Type inference failed for: r2v20 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void k() {
        com.alipay.sdk.tid.a aVar;
        Throwable th;
        com.alipay.sdk.tid.a aVar2;
        com.alipay.sdk.tid.a aVar3;
        Context context = i;
        if (context == null) {
            return;
        }
        com.alipay.sdk.tid.a aVar4 = c;
        if (a.d(a, c)) {
            c.b("TidStorage", "transferTidFromOldDb: already migrated. returning");
            return;
        }
        try {
            try {
                c.b("TidStorage", "transferTidFromOldDb: tid from db: ");
                aVar = new com.alipay.sdk.tid.a(context);
                try {
                    String b2 = com.alipay.sdk.util.a.a(context).b();
                    String a2 = com.alipay.sdk.util.a.a(context).a();
                    String a3 = aVar.a(b2, a2);
                    String b3 = aVar.b(b2, a2);
                    aVar4 = aVar;
                    if (!TextUtils.isEmpty(a3)) {
                        aVar4 = aVar;
                        if (!TextUtils.isEmpty(b3)) {
                            c.b("TidStorage", "transferTidFromOldDb: tid from db is " + a3 + ", " + b3);
                            a(a3, b3);
                            aVar4 = aVar;
                        }
                    }
                } catch (Throwable th2) {
                    th = th2;
                    c.a(th);
                    aVar4 = aVar;
                    aVar2 = aVar;
                }
            } catch (Throwable th3) {
                th = th3;
                if (aVar4 != 0) {
                    aVar4.close();
                }
                throw th;
            }
        } catch (Throwable th4) {
            th = th4;
            aVar4 = 0;
            if (aVar4 != 0) {
            }
            throw th;
        }
        aVar4.close();
        aVar2 = aVar4;
        try {
            try {
                c.b("TidStorage", "transferTidFromOldDb: removing database table");
                aVar3 = new com.alipay.sdk.tid.a(context);
            } catch (Throwable th5) {
                th = th5;
            }
        } catch (Throwable th6) {
            th = th6;
        }
        try {
            aVar3.a();
            aVar3.close();
        } catch (Throwable th7) {
            th = th7;
            aVar2 = aVar3;
            if (aVar2 != null) {
                aVar2.close();
            }
            throw th;
        }
        a.a(a, c, "updated", false);
    }

    public String a() {
        c.b("TidStorage", "TidStorage.getTid " + this.j);
        return this.j;
    }

    public String b() {
        c.b("TidStorage", "TidStorage.getClientKey " + this.k);
        return this.k;
    }

    public String c() {
        c.b("TidStorage", "TidStorage.getVirtualImei " + this.m);
        return this.m;
    }

    public String d() {
        c.b("TidStorage", "TidStorage.getVirtualImsi " + this.n);
        return this.n;
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x00a7  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x00ab  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void l() {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        Long valueOf;
        Long valueOf2 = Long.valueOf(System.currentTimeMillis());
        String str6 = null;
        try {
            String a2 = a.a(a, b, true);
            if (TextUtils.isEmpty(a2)) {
                str5 = null;
                str4 = null;
                str2 = null;
            } else {
                JSONObject jSONObject = new JSONObject(a2);
                str = jSONObject.optString("tid", "");
                try {
                    str2 = jSONObject.optString(e, "");
                    try {
                        valueOf = Long.valueOf(jSONObject.optLong(f, System.currentTimeMillis()));
                    } catch (Exception e2) {
                        e = e2;
                    }
                } catch (Exception e3) {
                    e = e3;
                    str2 = null;
                    str3 = str2;
                    c.a(e);
                    str4 = null;
                    str6 = str;
                    str5 = str3;
                    c.b("TidStorage", "TidStorage.load " + str6 + " " + str2 + " " + valueOf2 + " " + str5 + " " + str4);
                    if (!a(str6, str2, str5, str4)) {
                    }
                }
                try {
                    String optString = jSONObject.optString(g, "");
                    try {
                        str4 = jSONObject.optString(h, "");
                        str6 = str;
                        str5 = optString;
                        valueOf2 = valueOf;
                    } catch (Exception e4) {
                        e = e4;
                        str3 = optString;
                        valueOf2 = valueOf;
                        c.a(e);
                        str4 = null;
                        str6 = str;
                        str5 = str3;
                        c.b("TidStorage", "TidStorage.load " + str6 + " " + str2 + " " + valueOf2 + " " + str5 + " " + str4);
                        if (!a(str6, str2, str5, str4)) {
                        }
                    }
                } catch (Exception e5) {
                    e = e5;
                    valueOf2 = valueOf;
                    str3 = null;
                    c.a(e);
                    str4 = null;
                    str6 = str;
                    str5 = str3;
                    c.b("TidStorage", "TidStorage.load " + str6 + " " + str2 + " " + valueOf2 + " " + str5 + " " + str4);
                    if (!a(str6, str2, str5, str4)) {
                    }
                }
            }
        } catch (Exception e6) {
            e = e6;
            str = null;
            str2 = null;
        }
        c.b("TidStorage", "TidStorage.load " + str6 + " " + str2 + " " + valueOf2 + " " + str5 + " " + str4);
        if (!a(str6, str2, str5, str4)) {
            m();
            return;
        }
        this.j = str6;
        this.k = str2;
        this.l = valueOf2.longValue();
        this.m = str5;
        this.n = str4;
    }

    private boolean a(String str, String str2, String str3, String str4) {
        return TextUtils.isEmpty(str) || TextUtils.isEmpty(str2) || TextUtils.isEmpty(str3) || TextUtils.isEmpty(str4);
    }

    public boolean e() {
        return TextUtils.isEmpty(this.j) || TextUtils.isEmpty(this.k) || TextUtils.isEmpty(this.m) || TextUtils.isEmpty(this.n);
    }

    private void m() {
        this.j = "";
        this.k = f();
        this.l = System.currentTimeMillis();
        this.m = n();
        this.n = n();
        a.b(a, b);
    }

    private String n() {
        return Long.toHexString(System.currentTimeMillis()) + (new Random().nextInt(9000) + 1000);
    }

    public String f() {
        String hexString = Long.toHexString(System.currentTimeMillis());
        return hexString.length() > 10 ? hexString.substring(hexString.length() - 10) : hexString;
    }

    public void g() {
        c.b("TidStorage", "TidStorage.delete " + String.format("TidStorage::delete > %s，%s，%s，%s，%s", this.j, this.k, Long.valueOf(this.l), this.m, this.n));
        m();
    }

    public boolean h() {
        return e();
    }

    public Long i() {
        return Long.valueOf(this.l);
    }

    public void a(String str, String str2) {
        c.b("TidStorage", "TidStorage.save " + ("tid=" + str + ",clientKey=" + str2));
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        this.j = str;
        this.k = str2;
        this.l = System.currentTimeMillis();
        p();
        o();
    }

    private void a(String str, String str2, String str3, String str4, Long l) {
        if (a(str, str2, str3, str4)) {
            return;
        }
        this.j = str;
        this.k = str2;
        this.m = str3;
        this.n = str4;
        if (l == null) {
            this.l = System.currentTimeMillis();
        } else {
            this.l = l.longValue();
        }
        p();
    }

    private void p() {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("tid", this.j);
            jSONObject.put(e, this.k);
            jSONObject.put(f, this.l);
            jSONObject.put(g, this.m);
            jSONObject.put(h, this.n);
            a.a(a, b, jSONObject.toString(), true);
        } catch (Exception e2) {
            c.a(e2);
        }
    }

    public static class a {
        private static String a() {
            return "!@#23457";
        }

        public static boolean a(String str, String str2) {
            if (b.i == null) {
                return false;
            }
            return b.i.getSharedPreferences(str, 0).contains(str2);
        }

        public static void b(String str, String str2) {
            if (b.i == null) {
                return;
            }
            b.i.getSharedPreferences(str, 0).edit().remove(str2).apply();
        }

        public static String c(String str, String str2) {
            return a(str, str2, true);
        }

        public static boolean d(String str, String str2) {
            if (b.i == null) {
                return false;
            }
            return b.i.getSharedPreferences(str, 0).contains(str2);
        }

        public static String a(String str, String str2, boolean z) {
            String str3;
            if (b.i == null) {
                return null;
            }
            String string = b.i.getSharedPreferences(str, 0).getString(str2, null);
            if (TextUtils.isEmpty(string) || !z) {
                str3 = string;
            } else {
                String b = b();
                str3 = com.alipay.sdk.encrypt.b.b(string, b);
                if (TextUtils.isEmpty(str3)) {
                    str3 = com.alipay.sdk.encrypt.b.b(string, a());
                    if (!TextUtils.isEmpty(str3)) {
                        a(str, str2, str3, true);
                    }
                }
                if (TextUtils.isEmpty(str3)) {
                    String.format("LocalPreference::getLocalPreferences failed %s，%s", string, b);
                    c.b("TidStorage", "TidStorage.save LocalPreference::getLocalPreferences failed");
                }
            }
            c.b("TidStorage", "TidStorage.save LocalPreference::getLocalPreferences value " + string);
            return str3;
        }

        public static void a(String str, String str2, String str3) {
            a(str, str2, str3, true);
        }

        public static void a(String str, String str2, String str3, boolean z) {
            if (b.i == null) {
                return;
            }
            SharedPreferences sharedPreferences = b.i.getSharedPreferences(str, 0);
            if (z) {
                String b = b();
                String a = com.alipay.sdk.encrypt.b.a(str3, b);
                if (TextUtils.isEmpty(a)) {
                    String.format("LocalPreference::putLocalPreferences failed %s，%s", str3, b);
                }
                str3 = a;
            }
            sharedPreferences.edit().putString(str2, str3).apply();
        }

        private static String b() {
            String str = "";
            try {
                str = b.i.getApplicationContext().getPackageName();
            } catch (Throwable th) {
                c.a(th);
            }
            if (TextUtils.isEmpty(str)) {
                str = "unknow";
            }
            return (str + "00000000").substring(0, 8);
        }
    }
}
