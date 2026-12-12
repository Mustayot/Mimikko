package com.tencent.bugly;

import android.content.Context;
import android.text.TextUtils;
import com.tencent.bugly.BuglyStrategy;
import com.tencent.bugly.crashreport.CrashReport;
import com.tencent.bugly.crashreport.common.strategy.StrategyBean;
import com.tencent.bugly.crashreport.crash.BuglyBroadcastReceiver;
import com.tencent.bugly.crashreport.crash.c;
import com.tencent.bugly.crashreport.crash.d;
import com.tencent.bugly.crashreport.crash.f;
import com.tencent.bugly.proguard.ac;
import com.tencent.bugly.proguard.an;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class CrashModule extends a {
    public static final int MODULE_ID = 1004;
    private static int c = 0;
    private static boolean d = false;
    private static CrashModule e = new CrashModule();
    private long a;
    private BuglyStrategy.a b;

    public static CrashModule getInstance() {
        e.id = 1004;
        return e;
    }

    public static boolean hasInitialized() {
        return d;
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x0067 A[Catch: all -> 0x0091, TryCatch #0 {, blocks: (B:7:0x0003, B:10:0x0009, B:12:0x0039, B:15:0x0040, B:17:0x0050, B:20:0x0057, B:22:0x0067, B:23:0x006e, B:28:0x0062, B:29:0x004b), top: B:6:0x0003 }] */
    /* JADX WARN: Removed duplicated region for block: B:27:0x006c  */
    @Override // com.tencent.bugly.a
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized void init(Context context, boolean z, BuglyStrategy buglyStrategy) {
        if (context != null) {
            if (!d) {
                an.a("Initializing crash module.", new Object[0]);
                ac a = ac.a();
                int i = c + 1;
                c = i;
                a.a(1004, i);
                d = true;
                CrashReport.setContext(context);
                a(context, buglyStrategy);
                c a2 = c.a(1004, context, z, this.b, (f) null, (String) null);
                a2.f();
                if (buglyStrategy != null && !buglyStrategy.isEnableNativeCrashMonitor()) {
                    an.a("[crash] Closed native crash monitor!", new Object[0]);
                    a2.g();
                    if (buglyStrategy != null && !buglyStrategy.isEnableANRCrashMonitor()) {
                        an.a("[crash] Closed ANR monitor!", new Object[0]);
                        a2.j();
                        long appReportDelay = buglyStrategy == null ? buglyStrategy.getAppReportDelay() : 0L;
                        a2.a(appReportDelay);
                        a2.b(appReportDelay);
                        d.a(context);
                        BuglyBroadcastReceiver buglyBroadcastReceiver = BuglyBroadcastReceiver.getInstance();
                        buglyBroadcastReceiver.addFilter("android.net.conn.CONNECTIVITY_CHANGE");
                        buglyBroadcastReceiver.register(context);
                        ac a3 = ac.a();
                        int i2 = c - 1;
                        c = i2;
                        a3.a(1004, i2);
                    }
                    a2.i();
                    if (buglyStrategy == null) {
                    }
                    a2.a(appReportDelay);
                    a2.b(appReportDelay);
                    d.a(context);
                    BuglyBroadcastReceiver buglyBroadcastReceiver2 = BuglyBroadcastReceiver.getInstance();
                    buglyBroadcastReceiver2.addFilter("android.net.conn.CONNECTIVITY_CHANGE");
                    buglyBroadcastReceiver2.register(context);
                    ac a32 = ac.a();
                    int i22 = c - 1;
                    c = i22;
                    a32.a(1004, i22);
                }
                a2.h();
                if (buglyStrategy != null) {
                    an.a("[crash] Closed ANR monitor!", new Object[0]);
                    a2.j();
                    if (buglyStrategy == null) {
                    }
                    a2.a(appReportDelay);
                    a2.b(appReportDelay);
                    d.a(context);
                    BuglyBroadcastReceiver buglyBroadcastReceiver22 = BuglyBroadcastReceiver.getInstance();
                    buglyBroadcastReceiver22.addFilter("android.net.conn.CONNECTIVITY_CHANGE");
                    buglyBroadcastReceiver22.register(context);
                    ac a322 = ac.a();
                    int i222 = c - 1;
                    c = i222;
                    a322.a(1004, i222);
                }
                a2.i();
                if (buglyStrategy == null) {
                }
                a2.a(appReportDelay);
                a2.b(appReportDelay);
                d.a(context);
                BuglyBroadcastReceiver buglyBroadcastReceiver222 = BuglyBroadcastReceiver.getInstance();
                buglyBroadcastReceiver222.addFilter("android.net.conn.CONNECTIVITY_CHANGE");
                buglyBroadcastReceiver222.register(context);
                ac a3222 = ac.a();
                int i2222 = c - 1;
                c = i2222;
                a3222.a(1004, i2222);
            }
        }
    }

    private synchronized void a(Context context, BuglyStrategy buglyStrategy) {
        if (buglyStrategy == null) {
            return;
        }
        String libBuglySOFilePath = buglyStrategy.getLibBuglySOFilePath();
        if (!TextUtils.isEmpty(libBuglySOFilePath)) {
            com.tencent.bugly.crashreport.common.info.a.a(context).r = libBuglySOFilePath;
            an.a("setted libBugly.so file path :%s", libBuglySOFilePath);
        }
        if (buglyStrategy.getCrashHandleCallback() != null) {
            this.b = buglyStrategy.getCrashHandleCallback();
            an.a("setted CrashHanldeCallback", new Object[0]);
        }
        if (buglyStrategy.getAppReportDelay() > 0) {
            this.a = buglyStrategy.getAppReportDelay();
            an.a("setted delay: %d", Long.valueOf(this.a));
        }
    }

    @Override // com.tencent.bugly.a
    public void onServerStrategyChanged(StrategyBean strategyBean) {
        c a;
        if (strategyBean == null || (a = c.a()) == null) {
            return;
        }
        a.a(strategyBean);
    }

    @Override // com.tencent.bugly.a
    public String[] getTables() {
        return new String[]{"t_cr"};
    }
}
