package com.tencent.bugly.beta.global;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Environment;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.WindowManager;
import com.tencent.bugly.beta.UpgradeInfo;
import com.tencent.bugly.beta.download.DownloadListener;
import com.tencent.bugly.beta.interfaces.BetaPatchListener;
import com.tencent.bugly.beta.ui.UILifecycleListener;
import com.tencent.bugly.beta.upgrade.BetaUploadStrategy;
import com.tencent.bugly.proguard.an;
import com.tencent.bugly.proguard.ap;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class e {
    public static e E = new e();
    public static int a;
    public SharedPreferences A;
    public DisplayMetrics B;
    public BetaUploadStrategy F;
    public File G;
    public File H;
    public File I;
    public BetaPatchListener W;
    public boolean ad;
    public int f;
    public int g;
    public int h;
    public int i;
    public int j;
    public UILifecycleListener<UpgradeInfo> k;
    public File l;
    public int o;
    public com.tencent.bugly.beta.download.b p;
    public DownloadListener q;
    public File r;
    public Context s;
    public File t;
    public String u;
    public String v;
    public PackageInfo z;
    public long b = 3000;
    public long c = 0;
    public boolean d = true;
    public boolean e = true;
    public final List<Class<? extends Activity>> m = new ArrayList();
    public final List<Class<? extends Activity>> n = new ArrayList();
    public int w = Integer.MIN_VALUE;
    public String x = "";
    public String y = "";
    public boolean C = true;
    public boolean D = false;
    public String J = "";
    public String K = "";
    public String L = "";
    public String M = "";
    public boolean N = false;
    public int O = 0;
    public String P = "";
    public boolean Q = false;
    public boolean R = true;
    public boolean S = false;
    public boolean T = false;
    public boolean U = true;
    public boolean V = true;
    public boolean X = false;
    public boolean Y = true;
    public boolean Z = false;
    public final List<String> aa = new ArrayList();
    public boolean ab = false;
    public boolean ac = false;
    public int ae = 1;

    /* JADX WARN: Code restructure failed: missing block: B:66:0x012e, code lost:
    
        if (r8.t.mkdirs() != false) goto L43;
     */
    /* JADX WARN: Removed duplicated region for block: B:29:0x010e  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x01cd A[Catch: all -> 0x01f9, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x000f, B:7:0x0023, B:8:0x0029, B:10:0x0031, B:11:0x0037, B:13:0x004b, B:15:0x0060, B:17:0x0071, B:19:0x0077, B:20:0x0080, B:22:0x009b, B:25:0x00a4, B:26:0x0100, B:61:0x0114, B:63:0x0120, B:65:0x0128, B:67:0x0130, B:69:0x0138, B:40:0x018d, B:42:0x01cd, B:43:0x01d2, B:45:0x01d8, B:46:0x01e0, B:48:0x01f0, B:32:0x0143, B:34:0x015b, B:36:0x0163, B:38:0x0167, B:53:0x016f, B:57:0x0184, B:59:0x018a, B:73:0x00dd, B:75:0x0057, B:77:0x005d), top: B:2:0x0001, inners: #1, #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:45:0x01d8 A[Catch: all -> 0x01f9, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x000f, B:7:0x0023, B:8:0x0029, B:10:0x0031, B:11:0x0037, B:13:0x004b, B:15:0x0060, B:17:0x0071, B:19:0x0077, B:20:0x0080, B:22:0x009b, B:25:0x00a4, B:26:0x0100, B:61:0x0114, B:63:0x0120, B:65:0x0128, B:67:0x0130, B:69:0x0138, B:40:0x018d, B:42:0x01cd, B:43:0x01d2, B:45:0x01d8, B:46:0x01e0, B:48:0x01f0, B:32:0x0143, B:34:0x015b, B:36:0x0163, B:38:0x0167, B:53:0x016f, B:57:0x0184, B:59:0x018a, B:73:0x00dd, B:75:0x0057, B:77:0x005d), top: B:2:0x0001, inners: #1, #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:48:0x01f0 A[Catch: all -> 0x01f9, TRY_LEAVE, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x000f, B:7:0x0023, B:8:0x0029, B:10:0x0031, B:11:0x0037, B:13:0x004b, B:15:0x0060, B:17:0x0071, B:19:0x0077, B:20:0x0080, B:22:0x009b, B:25:0x00a4, B:26:0x0100, B:61:0x0114, B:63:0x0120, B:65:0x0128, B:67:0x0130, B:69:0x0138, B:40:0x018d, B:42:0x01cd, B:43:0x01d2, B:45:0x01d8, B:46:0x01e0, B:48:0x01f0, B:32:0x0143, B:34:0x015b, B:36:0x0163, B:38:0x0167, B:53:0x016f, B:57:0x0184, B:59:0x018a, B:73:0x00dd, B:75:0x0057, B:77:0x005d), top: B:2:0x0001, inners: #1, #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:60:0x0114 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:72:0x0110  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized void a(Context context) {
        E.s = context.getApplicationContext();
        PackageManager packageManager = this.s.getPackageManager();
        try {
            this.z = packageManager.getPackageInfo(this.s.getPackageName(), 16384);
            if (this.w == Integer.MIN_VALUE) {
                this.w = this.z.versionCode;
            }
            if (TextUtils.isEmpty(this.x)) {
                this.x = this.z.versionName;
            }
            this.y = (String) this.z.applicationInfo.loadLabel(packageManager);
            if (TextUtils.isEmpty(this.P)) {
                this.P = a.a(this.s, "BUGLY_CHANNEL");
            }
        } catch (Exception e) {
            if (!an.b(e)) {
                e.printStackTrace();
            }
        }
        WindowManager windowManager = (WindowManager) context.getSystemService("window");
        this.B = new DisplayMetrics();
        if (windowManager != null && windowManager.getDefaultDisplay() != null) {
            windowManager.getDefaultDisplay().getMetrics(this.B);
        }
        StringBuilder sb = new StringBuilder();
        sb.append(this.s.getPackageName());
        sb.append("/.beta/");
        if (this.l != null && this.l.exists()) {
            this.t = new File(this.l, sb.toString() + "/apk/");
            this.r = new File(this.l, sb.toString() + "/res/");
            if (packageManager.checkPermission("android.permission.WRITE_EXTERNAL_STORAGE", this.z.packageName) != 0) {
                try {
                } catch (Exception e2) {
                    if (!an.b(e2)) {
                        e2.printStackTrace();
                    }
                }
                if ("mounted".equals(Environment.getExternalStorageState())) {
                    if (!this.t.exists()) {
                    }
                    if (!this.r.exists() && !this.r.mkdirs()) {
                    }
                    an.a("apkSaveDir: %s, resSaveDir: %s", this.t.getAbsolutePath(), this.r.getAbsolutePath());
                    this.A = ap.a(context.getPackageName() + ".BETA_VALUES", this.s);
                    this.C = a.b("isFirstRun", true);
                    if (this.C) {
                        a.a("isFirstRun", false);
                    }
                    if (com.tencent.bugly.crashreport.common.info.a.b() != null) {
                        this.Q = com.tencent.bugly.crashreport.common.info.a.b().K;
                    }
                    this.F = (BetaUploadStrategy) a.a("us.bch", BetaUploadStrategy.CREATOR);
                    if (this.F == null) {
                        this.F = new BetaUploadStrategy();
                    }
                }
            }
            this.t = this.s.getExternalFilesDir("apk");
            this.r = this.s.getExternalFilesDir("res");
            if (this.t != null || !this.t.exists() || this.r == null || !this.r.exists()) {
                this.t = this.s.getDir("apk", 2);
                this.r = this.s.getDir("res", 0);
            }
            an.a("apkSaveDir: %s, resSaveDir: %s", this.t.getAbsolutePath(), this.r.getAbsolutePath());
            this.A = ap.a(context.getPackageName() + ".BETA_VALUES", this.s);
            this.C = a.b("isFirstRun", true);
            if (this.C) {
            }
            if (com.tencent.bugly.crashreport.common.info.a.b() != null) {
            }
            this.F = (BetaUploadStrategy) a.a("us.bch", BetaUploadStrategy.CREATOR);
            if (this.F == null) {
            }
        }
        this.l = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), sb.toString());
        this.t = new File(this.l, "/apk/");
        this.r = new File(this.l, "/res/");
        if (packageManager.checkPermission("android.permission.WRITE_EXTERNAL_STORAGE", this.z.packageName) != 0) {
        }
        this.t = this.s.getExternalFilesDir("apk");
        this.r = this.s.getExternalFilesDir("res");
        if (this.t != null) {
        }
        this.t = this.s.getDir("apk", 2);
        this.r = this.s.getDir("res", 0);
        an.a("apkSaveDir: %s, resSaveDir: %s", this.t.getAbsolutePath(), this.r.getAbsolutePath());
        this.A = ap.a(context.getPackageName() + ".BETA_VALUES", this.s);
        this.C = a.b("isFirstRun", true);
        if (this.C) {
        }
        if (com.tencent.bugly.crashreport.common.info.a.b() != null) {
        }
        this.F = (BetaUploadStrategy) a.a("us.bch", BetaUploadStrategy.CREATOR);
        if (this.F == null) {
        }
    }
}
