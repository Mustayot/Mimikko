package com.tencent.bugly.crashreport.biz;

import android.annotation.TargetApi;
import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Build;
import android.os.Bundle;
import android.support.v4.os.EnvironmentCompat;
import com.tencent.bugly.BuglyStrategy;
import com.tencent.bugly.crashreport.common.strategy.StrategyBean;
import com.tencent.bugly.proguard.am;
import com.tencent.bugly.proguard.an;
import com.tencent.bugly.proguard.ap;
import java.util.List;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class b {
    public static boolean a = false;
    public static a b = null;
    private static int c = 10;
    private static long d = 300000;
    private static long e = 30000;
    private static long f = 0;
    private static int g = 0;
    private static long h = 0;
    private static long i = 0;
    private static long j = 0;
    private static Application.ActivityLifecycleCallbacks k = null;
    private static Class<?> l = null;
    private static boolean m = true;

    static /* synthetic */ int g() {
        int i2 = g;
        g = i2 + 1;
        return i2;
    }

    private static void m() {
        com.tencent.bugly.crashreport.common.info.a b2 = com.tencent.bugly.crashreport.common.info.a.b();
        if (b2 == null) {
            return;
        }
        String str = null;
        boolean z = false;
        for (StackTraceElement stackTraceElement : Thread.currentThread().getStackTrace()) {
            if (stackTraceElement.getMethodName().equals("onCreate")) {
                str = stackTraceElement.getClassName();
            }
            if (stackTraceElement.getClassName().equals("android.app.Activity")) {
                z = true;
            }
        }
        if (str == null) {
            str = EnvironmentCompat.MEDIA_UNKNOWN;
        } else if (z) {
            b2.a(true);
        } else {
            str = "background";
        }
        b2.u = str;
    }

    private static boolean b(Context context) {
        com.tencent.bugly.crashreport.common.info.a a2 = com.tencent.bugly.crashreport.common.info.a.a(context);
        List<UserInfoBean> a3 = b.a(a2.e);
        if (a3 == null) {
            return true;
        }
        for (int i2 = 0; i2 < a3.size(); i2++) {
            UserInfoBean userInfoBean = a3.get(i2);
            if (userInfoBean.n.equals(a2.o) && userInfoBean.b == 1) {
                long b2 = ap.b();
                if (b2 <= 0) {
                    return true;
                }
                if (userInfoBean.e >= b2) {
                    if (userInfoBean.f <= 0) {
                        b.b();
                    }
                    return false;
                }
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void c(Context context, BuglyStrategy buglyStrategy) {
        boolean z;
        boolean z2;
        if (buglyStrategy != null) {
            z2 = buglyStrategy.recordUserInfoOnceADay();
            z = buglyStrategy.isEnableUserInfo();
        } else {
            z = true;
            z2 = false;
        }
        if (z2) {
            if (!b(context)) {
                return;
            } else {
                z = false;
            }
        }
        m();
        if (z) {
            c(context);
        }
        if (m) {
            n();
            b.a();
            b.b(21600000L);
        }
    }

    public static void a(final Context context, final BuglyStrategy buglyStrategy) {
        long j2;
        if (a) {
            return;
        }
        m = com.tencent.bugly.crashreport.common.info.a.a(context).g;
        b = new a(context, m);
        a = true;
        if (buglyStrategy != null) {
            l = buglyStrategy.getUserInfoActivity();
            j2 = buglyStrategy.getAppReportDelay();
        } else {
            j2 = 0;
        }
        if (j2 <= 0) {
            c(context, buglyStrategy);
        } else {
            am.a().a(new Runnable() { // from class: com.tencent.bugly.crashreport.biz.b.1
                @Override // java.lang.Runnable
                public void run() {
                    b.c(context, buglyStrategy);
                }
            }, j2);
        }
    }

    public static void a(long j2) {
        if (j2 < 0) {
            j2 = com.tencent.bugly.crashreport.common.strategy.a.a().c().q;
        }
        f = j2;
    }

    public static void a(StrategyBean strategyBean, boolean z) {
        if (b != null && !z) {
            b.b();
        }
        if (strategyBean == null) {
            return;
        }
        if (strategyBean.q > 0) {
            e = strategyBean.q;
        }
        if (strategyBean.w > 0) {
            c = strategyBean.w;
        }
        if (strategyBean.x > 0) {
            d = strategyBean.x;
        }
    }

    private static void n() {
        i = System.currentTimeMillis();
        b.a(1, false, 0L);
        an.a("[session] launch app, new start", new Object[0]);
    }

    public static void a() {
        if (b != null) {
            b.a(2, false, 0L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String b(String str, String str2) {
        return ap.a() + "  " + str + "  " + str2 + "\n";
    }

    @TargetApi(14)
    private static void c(Context context) {
        if (Build.VERSION.SDK_INT < 14) {
            return;
        }
        Application application = context.getApplicationContext() instanceof Application ? (Application) context.getApplicationContext() : null;
        if (application == null) {
            return;
        }
        try {
            if (k == null) {
                k = new Application.ActivityLifecycleCallbacks() { // from class: com.tencent.bugly.crashreport.biz.b.2
                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
                    }

                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivityStarted(Activity activity) {
                    }

                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivityStopped(Activity activity) {
                    }

                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivityResumed(Activity activity) {
                        String str = EnvironmentCompat.MEDIA_UNKNOWN;
                        if (activity != null) {
                            str = activity.getClass().getName();
                        }
                        if (b.l == null || b.l.getName().equals(str)) {
                            an.c(">>> %s onResumed <<<", str);
                            com.tencent.bugly.crashreport.common.info.a b2 = com.tencent.bugly.crashreport.common.info.a.b();
                            if (b2 == null) {
                                return;
                            }
                            b2.J.add(b.b(str, "onResumed"));
                            b2.a(true);
                            b2.u = str;
                            b2.v = System.currentTimeMillis();
                            b2.y = b2.v - b.i;
                            long j2 = b2.v - b.h;
                            if (j2 > (b.f > 0 ? b.f : b.e)) {
                                b2.d();
                                b.g();
                                an.a("[session] launch app one times (app in background %d seconds and over %d seconds)", Long.valueOf(j2 / 1000), Long.valueOf(b.e / 1000));
                                if (b.g % b.c == 0) {
                                    b.b.a(4, b.m, 0L);
                                    return;
                                }
                                b.b.a(4, false, 0L);
                                long currentTimeMillis = System.currentTimeMillis();
                                if (currentTimeMillis - b.j > b.d) {
                                    long unused = b.j = currentTimeMillis;
                                    an.a("add a timer to upload hot start user info", new Object[0]);
                                    if (b.m) {
                                        b.b.a(b.d);
                                    }
                                }
                            }
                        }
                    }

                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivityPaused(Activity activity) {
                        String str = EnvironmentCompat.MEDIA_UNKNOWN;
                        if (activity != null) {
                            str = activity.getClass().getName();
                        }
                        if (b.l == null || b.l.getName().equals(str)) {
                            an.c(">>> %s onPaused <<<", str);
                            com.tencent.bugly.crashreport.common.info.a b2 = com.tencent.bugly.crashreport.common.info.a.b();
                            if (b2 == null) {
                                return;
                            }
                            b2.J.add(b.b(str, "onPaused"));
                            b2.a(false);
                            b2.w = System.currentTimeMillis();
                            b2.x = b2.w - b2.v;
                            long unused = b.h = b2.w;
                            if (b2.x < 0) {
                                b2.x = 0L;
                            }
                            if (activity != null) {
                                b2.u = "background";
                            } else {
                                b2.u = EnvironmentCompat.MEDIA_UNKNOWN;
                            }
                        }
                    }

                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivityDestroyed(Activity activity) {
                        String str = EnvironmentCompat.MEDIA_UNKNOWN;
                        if (activity != null) {
                            str = activity.getClass().getName();
                        }
                        if (b.l == null || b.l.getName().equals(str)) {
                            an.c(">>> %s onDestroyed <<<", str);
                            com.tencent.bugly.crashreport.common.info.a b2 = com.tencent.bugly.crashreport.common.info.a.b();
                            if (b2 != null) {
                                b2.J.add(b.b(str, "onDestroyed"));
                            }
                        }
                    }

                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivityCreated(Activity activity, Bundle bundle) {
                        String str = EnvironmentCompat.MEDIA_UNKNOWN;
                        if (activity != null) {
                            str = activity.getClass().getName();
                        }
                        if (b.l == null || b.l.getName().equals(str)) {
                            an.c(">>> %s onCreated <<<", str);
                            com.tencent.bugly.crashreport.common.info.a b2 = com.tencent.bugly.crashreport.common.info.a.b();
                            if (b2 != null) {
                                b2.J.add(b.b(str, "onCreated"));
                            }
                        }
                    }
                };
            }
            application.registerActivityLifecycleCallbacks(k);
        } catch (Exception e2) {
            if (an.a(e2)) {
                return;
            }
            e2.printStackTrace();
        }
    }

    @TargetApi(14)
    private static void d(Context context) {
        if (Build.VERSION.SDK_INT < 14) {
            return;
        }
        Application application = context.getApplicationContext() instanceof Application ? (Application) context.getApplicationContext() : null;
        if (application == null) {
            return;
        }
        try {
            if (k != null) {
                application.unregisterActivityLifecycleCallbacks(k);
            }
        } catch (Exception e2) {
            if (an.a(e2)) {
                return;
            }
            e2.printStackTrace();
        }
    }

    public static void a(Context context) {
        if (!a || context == null) {
            return;
        }
        d(context);
        a = false;
    }
}
