package com.alipay.sdk.util;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.PackageInfo;
import android.net.Uri;
import android.os.Binder;
import android.support.v4.os.EnvironmentCompat;
import android.text.TextUtils;
import android.util.Base64;
import com.alipay.android.app.IAlixPay;
import com.alipay.android.app.IRemoteServiceCallback;
import com.alipay.sdk.app.AlipayResultActivity;
import com.alipay.sdk.data.a;
import com.alipay.sdk.util.n;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class e {
    public static final String a = "failed";
    public static final String b = "scheme_failed";
    private Activity c;
    private IAlixPay d;
    private boolean f;
    private a g;
    private final Object e = IAlixPay.class;
    private ServiceConnection h = new f(this);
    private String i = null;
    private IRemoteServiceCallback j = new h(this);

    public interface a {
        void a();

        void b();
    }

    public e(Activity activity, a aVar) {
        this.c = activity;
        this.g = aVar;
    }

    /* JADX WARN: Removed duplicated region for block: B:26:0x0056 A[Catch: Throwable -> 0x0062, TryCatch #0 {Throwable -> 0x0062, blocks: (B:3:0x0003, B:6:0x0017, B:8:0x001f, B:10:0x0025, B:15:0x002c, B:18:0x0037, B:20:0x003b, B:23:0x0048, B:24:0x0051, B:26:0x0056, B:27:0x005b, B:31:0x004d, B:34:0x0015), top: B:2:0x0003 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String a(String str) {
        n.a a2;
        String a3;
        String str2 = "";
        try {
            List<a.C0009a> f = com.alipay.sdk.data.a.g().f();
            if (!com.alipay.sdk.data.a.g().q || f == null) {
                f = com.alipay.sdk.app.i.a;
            }
            a2 = n.a(this.c, f);
        } catch (Throwable th) {
            com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, com.alipay.sdk.app.statistic.c.F, th);
        }
        if (a2 == null || a2.a() || a2.b() || n.a(a2.a)) {
            return a;
        }
        if (a2.a != null && !"com.eg.android.AlipayGphone".equals(a2.a.packageName)) {
            a3 = a2.a.packageName;
            str2 = a3;
            r1 = a2.a != null ? a2.a.versionCode : 0;
            a(a2);
            return a(str, str2, r1);
        }
        a3 = n.a();
        str2 = a3;
        if (a2.a != null) {
        }
        a(a2);
        return a(str, str2, r1);
    }

    private void a(n.a aVar) throws InterruptedException {
        PackageInfo packageInfo;
        if (aVar == null || (packageInfo = aVar.a) == null) {
            return;
        }
        String str = packageInfo.packageName;
        Intent intent = new Intent();
        intent.setClassName(str, "com.alipay.android.app.TransProcessPayActivity");
        try {
            this.c.startActivity(intent);
        } catch (Throwable th) {
            com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, com.alipay.sdk.app.statistic.c.J, th);
        }
        Thread.sleep(200L);
    }

    /* JADX WARN: Unreachable blocks removed: 2, instructions: 4 */
    private String a(String str, String str2, int i) {
        String str3;
        String str4;
        String str5;
        JSONObject jSONObject;
        String a2 = a(str, str2);
        boolean b2 = com.alipay.sdk.data.a.g().b();
        if (a.equals(a2) && "com.eg.android.AlipayGphone".equals(str2) && i > 125 && !b2) {
            com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, "BSPNotStartByConfig", "");
        }
        if (!a.equals(a2) || !"com.eg.android.AlipayGphone".equals(str2) || i <= 125 || !b2) {
            return a2;
        }
        if (this.c == null || !a(str2, this.c)) {
            return b;
        }
        CountDownLatch countDownLatch = new CountDownLatch(1);
        String a3 = n.a(32);
        com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, "BSPStart", a3);
        AlipayResultActivity.a.put(a3, new g(this, countDownLatch));
        try {
            try {
                try {
                    String[] split = str.split(com.alipay.sdk.sys.a.b, -1);
                    str3 = "";
                    str4 = "";
                    int length = split.length;
                    int i2 = 0;
                    while (true) {
                        str5 = null;
                        if (i2 >= length) {
                            jSONObject = null;
                            break;
                        }
                        str5 = split[i2];
                        if (str5.startsWith(com.alipay.sdk.sys.a.d)) {
                            String substring = str5.substring(str5.indexOf("{"), str5.lastIndexOf(i.d) + 1);
                            int indexOf = str5.indexOf(substring);
                            str3 = str5.substring(0, indexOf);
                            str4 = str5.substring(indexOf + substring.length());
                            jSONObject = new JSONObject(substring);
                            if (jSONObject.optString("sc").equals("h5tonative")) {
                                jSONObject.put("sc", "h5tonative_scheme");
                            } else {
                                jSONObject.put("sc", "h5tonative_sdkscheme");
                            }
                        } else {
                            i2++;
                        }
                    }
                } catch (Throwable th) {
                    com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, "BSPEx", th);
                    return b;
                }
            } catch (Exception e) {
                com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, "BSPSCReplaceEx", e, Base64.encodeToString(str.getBytes(), 2));
            }
            if (TextUtils.isEmpty(str5)) {
                throw new RuntimeException("empty ctx_args");
            }
            if (str.indexOf(str5) != str.lastIndexOf(str5)) {
                throw new RuntimeException("multi ctx_args");
            }
            str = str.replace(str5, str3 + jSONObject.toString() + str4);
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put("sourcePid", Binder.getCallingPid());
            jSONObject2.put(com.alipay.sdk.cons.b.d, str);
            jSONObject2.put("pkgName", this.c.getPackageName());
            jSONObject2.put(com.umeng.analytics.pro.b.ac, a3);
            String str6 = "alipays://platformapi/startapp?appId=20000125&mqpSchemePay=" + Uri.encode(Base64.encodeToString(jSONObject2.toString().getBytes("UTF-8"), 2));
            Intent intent = new Intent();
            intent.setPackage(str2);
            intent.addFlags(CommonNetImpl.FLAG_AUTH);
            intent.setData(Uri.parse(str6));
            this.c.startActivity(intent);
            com.alipay.sdk.data.a.g().a(this.c.getApplicationContext());
            countDownLatch.await();
            String str7 = this.i;
            String str8 = EnvironmentCompat.MEDIA_UNKNOWN;
            try {
                String str9 = l.a(str7).get(l.a);
                str8 = str9 == null ? "null" : str9;
            } catch (Throwable th2) {
                com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, "BSPStatEx", th2);
            }
            com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, "BSPDone-" + str8, "");
            if (!TextUtils.isEmpty(str7)) {
                return str7;
            }
            com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, "BSPEmpty", "");
            return b;
        } catch (InterruptedException e2) {
            com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, "BSPWaiting", e2);
            return com.alipay.sdk.app.j.a(com.alipay.sdk.app.k.PAY_WAITTING.a(), com.alipay.sdk.app.k.PAY_WAITTING.b(), "");
        }
    }

    private static boolean a(String str, Context context) {
        try {
            Intent intent = new Intent("android.intent.action.MAIN", (Uri) null);
            intent.setClassName(str, "com.alipay.android.msp.ui.views.MspContainerActivity");
            if (intent.resolveActivityInfo(context.getPackageManager(), 0) != null) {
                return true;
            }
            com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, "BSPDetectFail", "");
            return false;
        } catch (Throwable th) {
            com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, "BSPDetectFail", th);
            return false;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:48:0x00ef, code lost:
    
        if (r7.c != null) goto L51;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x00f1, code lost:
    
        r7.c.setRequestedOrientation(0);
        r7.f = false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x0131, code lost:
    
        if (r7.c != null) goto L51;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private String a(String str, String str2) {
        String c;
        Intent intent = new Intent();
        intent.setPackage(str2);
        intent.setAction(n.a(str2));
        String a2 = n.a(this.c, str2);
        try {
            if (!this.c.getApplicationContext().bindService(intent, this.h, 1)) {
                throw new Throwable("bindService fail");
            }
            synchronized (this.e) {
                if (this.d == null) {
                    try {
                        this.e.wait(com.alipay.sdk.data.a.g().a());
                    } catch (InterruptedException e) {
                        com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, com.alipay.sdk.app.statistic.c.D, e);
                    }
                }
            }
            try {
                try {
                } catch (Throwable th) {
                    com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, com.alipay.sdk.app.statistic.c.A, th);
                    c = com.alipay.sdk.app.j.c();
                    try {
                        this.d.unregisterCallback(this.j);
                    } catch (Throwable th2) {
                        c.a(th2);
                    }
                    try {
                        this.c.getApplicationContext().unbindService(this.h);
                    } catch (Throwable th3) {
                        c.a(th3);
                    }
                    this.g = null;
                    this.j = null;
                    this.h = null;
                    this.d = null;
                    if (this.f) {
                    }
                }
                if (this.d != null) {
                    if (this.g != null) {
                        this.g.a();
                    }
                    if (this.c.getRequestedOrientation() == 0) {
                        this.c.setRequestedOrientation(1);
                        this.f = true;
                    }
                    this.d.registerCallback(this.j);
                    c = this.d.Pay(str);
                    try {
                        this.d.unregisterCallback(this.j);
                    } catch (Throwable th4) {
                        c.a(th4);
                    }
                    try {
                        this.c.getApplicationContext().unbindService(this.h);
                    } catch (Throwable th5) {
                        c.a(th5);
                    }
                    this.g = null;
                    this.j = null;
                    this.h = null;
                    this.d = null;
                    if (this.f) {
                    }
                    return c;
                }
                com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, com.alipay.sdk.app.statistic.c.x, a2 + "|" + n.a(this.c, str2));
                try {
                    this.d.unregisterCallback(this.j);
                } catch (Throwable th6) {
                    c.a(th6);
                }
                try {
                    this.c.getApplicationContext().unbindService(this.h);
                } catch (Throwable th7) {
                    c.a(th7);
                }
                this.g = null;
                this.j = null;
                this.h = null;
                this.d = null;
                if (this.f && this.c != null) {
                    this.c.setRequestedOrientation(0);
                    this.f = false;
                }
                return a;
            } catch (Throwable th8) {
                try {
                    this.d.unregisterCallback(this.j);
                } catch (Throwable th9) {
                    c.a(th9);
                }
                try {
                    this.c.getApplicationContext().unbindService(this.h);
                } catch (Throwable th10) {
                    c.a(th10);
                }
                this.g = null;
                this.j = null;
                this.h = null;
                this.d = null;
                if (!this.f) {
                    throw th8;
                }
                if (this.c == null) {
                    throw th8;
                }
                this.c.setRequestedOrientation(0);
                this.f = false;
                throw th8;
            }
        } catch (Throwable th11) {
            com.alipay.sdk.app.statistic.a.a(com.alipay.sdk.app.statistic.c.b, com.alipay.sdk.app.statistic.c.C, th11);
            return a;
        }
    }

    public void a() {
        this.c = null;
    }
}
