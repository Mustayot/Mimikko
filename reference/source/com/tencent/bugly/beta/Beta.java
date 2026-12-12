package com.tencent.bugly.beta;

import android.app.Activity;
import android.content.ContentValues;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.os.Looper;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import com.tencent.bugly.BuglyStrategy;
import com.tencent.bugly.a;
import com.tencent.bugly.beta.download.DownloadListener;
import com.tencent.bugly.beta.download.DownloadTask;
import com.tencent.bugly.beta.global.ResBean;
import com.tencent.bugly.beta.global.d;
import com.tencent.bugly.beta.global.e;
import com.tencent.bugly.beta.global.f;
import com.tencent.bugly.beta.interfaces.BetaPatchListener;
import com.tencent.bugly.beta.tinker.TinkerApplicationLike;
import com.tencent.bugly.beta.tinker.TinkerManager;
import com.tencent.bugly.beta.ui.UILifecycleListener;
import com.tencent.bugly.beta.ui.h;
import com.tencent.bugly.beta.upgrade.BetaGrayStrategy;
import com.tencent.bugly.beta.upgrade.UpgradeListener;
import com.tencent.bugly.beta.upgrade.UpgradeStateListener;
import com.tencent.bugly.beta.upgrade.c;
import com.tencent.bugly.proguard.ac;
import com.tencent.bugly.proguard.am;
import com.tencent.bugly.proguard.an;
import com.tencent.bugly.proguard.ap;
import com.tencent.bugly.proguard.p;
import com.tencent.bugly.proguard.q;
import com.tencent.bugly.proguard.r;
import com.tencent.bugly.proguard.s;
import com.tencent.bugly.proguard.u;
import com.tencent.bugly.proguard.v;
import com.tencent.bugly.proguard.w;
import com.tencent.bugly.proguard.y;
import java.io.File;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class Beta extends a {
    public static final String TAG_CANCEL_BUTTON = "beta_cancel_button";
    public static final String TAG_CONFIRM_BUTTON = "beta_confirm_button";
    public static final String TAG_IMG_BANNER = "beta_upgrade_banner";
    public static final String TAG_TIP_MESSAGE = "beta_tip_message";
    public static final String TAG_TITLE = "beta_title";
    public static final String TAG_UPGRADE_FEATURE = "beta_upgrade_feature";
    public static final String TAG_UPGRADE_INFO = "beta_upgrade_info";
    public static boolean autoCheckUpgrade = true;
    public static boolean autoInit = true;
    public static BetaPatchListener betaPatchListener = null;
    public static int defaultBannerId = 0;
    public static DownloadListener downloadListener = null;
    public static long initDelay = 3000;
    public static String initProcessName = null;
    public static int largeIconId = 0;
    public static boolean showInterruptedStrategy = true;
    public static int smallIconId = 0;
    public static File storageDir = null;
    public static String strNetworkTipsCancelBtn = "取消";
    public static String strNetworkTipsConfirmBtn = "继续下载";
    public static String strNetworkTipsMessage = "你已切换到移动网络，是否继续当前下载？";
    public static String strNetworkTipsTitle = "网络提示";
    public static String strNotificationClickToContinue = "继续下载";
    public static String strNotificationClickToInstall = "点击安装";
    public static String strNotificationClickToRetry = "点击重试";
    public static String strNotificationClickToView = "点击查看";
    public static String strNotificationDownloadError = "下载失败";
    public static String strNotificationDownloadSucc = "下载完成";
    public static String strNotificationDownloading = "正在下载";
    public static String strNotificationHaveNewVersion = "有新版本";
    public static String strToastCheckUpgradeError = "检查新版本失败，请稍后重试";
    public static String strToastCheckingUpgrade = "正在检查，请稍候...";
    public static String strToastYourAreTheLatestVersion = "你已经是最新版了";
    public static String strUpgradeDialogCancelBtn = "下次再说";
    public static String strUpgradeDialogContinueBtn = "继续";
    public static String strUpgradeDialogFeatureLabel = "更新说明";
    public static String strUpgradeDialogFileSizeLabel = "包大小";
    public static String strUpgradeDialogInstallBtn = "安装";
    public static String strUpgradeDialogRetryBtn = "重试";
    public static String strUpgradeDialogUpdateTimeLabel = "更新时间";
    public static String strUpgradeDialogUpgradeBtn = "立即更新";
    public static String strUpgradeDialogVersionLabel = "版本";
    public static int tipsDialogLayoutId;
    public static long upgradeCheckPeriod;
    public static int upgradeDialogLayoutId;
    public static UILifecycleListener<UpgradeInfo> upgradeDialogLifecycleListener;
    public static UpgradeListener upgradeListener;
    public static UpgradeStateListener upgradeStateListener;
    public static List<Class<? extends Activity>> canShowUpgradeActs = Collections.synchronizedList(new ArrayList());
    public static List<Class<? extends Activity>> canNotShowUpgradeActs = Collections.synchronizedList(new ArrayList());
    public static boolean enableHotfix = false;
    public static boolean enableNotification = true;
    public static boolean autoDownloadOnWifi = false;
    public static boolean canShowApkInfo = true;
    public static boolean canAutoDownloadPatch = true;
    public static boolean canAutoPatch = true;
    public static String appVersionName = null;
    public static int appVersionCode = Integer.MIN_VALUE;
    public static String appChannel = null;
    public static boolean canNotifyUserRestart = false;
    public static List<String> soBlackList = Collections.synchronizedList(new ArrayList());
    public static boolean dialogFullScreen = false;
    public static boolean autoInstallApk = true;
    public static boolean autoDownloadOn4g = false;
    public static boolean setPatchRestartOnScreenOff = true;
    public static Beta instance = new Beta();
    private static DownloadTask a = null;

    @Override // com.tencent.bugly.a
    public void onDbDowngrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
    }

    public static Beta getInstance() {
        instance.id = 1002;
        instance.version = "1.3.5";
        instance.versionKey = "G10";
        return instance;
    }

    public static void checkUpgrade() {
        checkUpgrade(true, false);
    }

    public static void checkUpgrade(boolean z, boolean z2) {
        try {
            if (TextUtils.isEmpty(e.E.v)) {
                if (Looper.myLooper() == Looper.getMainLooper()) {
                    am.a().a(new d(19, Boolean.valueOf(z), Boolean.valueOf(z2)));
                    return;
                }
                synchronized (e.E) {
                    while (TextUtils.isEmpty(e.E.v)) {
                        try {
                            e.E.wait();
                        } catch (InterruptedException unused) {
                            an.e("wait error", new Object[0]);
                        }
                    }
                }
            }
            if (!z) {
                if (TextUtils.isEmpty(e.E.v)) {
                    an.e("[beta] BetaModule is uninitialized", new Object[0]);
                } else {
                    BetaGrayStrategy betaGrayStrategy = (BetaGrayStrategy) com.tencent.bugly.beta.global.a.a("st.bch", BetaGrayStrategy.CREATOR);
                    if (betaGrayStrategy != null && betaGrayStrategy.a != null && System.currentTimeMillis() - betaGrayStrategy.e <= e.E.c && betaGrayStrategy.a.p != 3) {
                        c.a.a(z, z2, 0, null, "");
                    }
                    c.a.a(z, z2, 0);
                }
            }
            if (z) {
                if (TextUtils.isEmpty(e.E.v)) {
                    an.e("[beta] BetaModule is uninitialized", new Object[0]);
                    if (upgradeStateListener != null) {
                        com.tencent.bugly.beta.utils.e.a(new d(18, upgradeStateListener, -1, Boolean.valueOf(z)));
                        return;
                    } else {
                        com.tencent.bugly.beta.utils.e.a(new d(5, strToastCheckUpgradeError));
                        return;
                    }
                }
                c.a.a(z, z2, 1);
                if (upgradeStateListener != null) {
                    com.tencent.bugly.beta.utils.e.a(new d(18, upgradeStateListener, 2, Boolean.valueOf(z)));
                } else {
                    com.tencent.bugly.beta.utils.e.a(new d(5, strToastCheckingUpgrade));
                }
            }
        } catch (Exception e) {
            if (an.b(e)) {
                return;
            }
            e.printStackTrace();
        }
    }

    public static UpgradeInfo getUpgradeInfo() {
        try {
            c.a.b = (BetaGrayStrategy) com.tencent.bugly.beta.global.a.a("st.bch", BetaGrayStrategy.CREATOR);
            if (c.a.b != null) {
                return new UpgradeInfo(c.a.b.a);
            }
            return null;
        } catch (Exception unused) {
            return null;
        }
    }

    public static synchronized void init(Context context, boolean z) {
        synchronized (Beta.class) {
            an.a("Beta init start....", new Object[0]);
            ac a2 = ac.a();
            int i = instance.id;
            int i2 = e.a + 1;
            e.a = i2;
            a2.a(i, i2);
            if (TextUtils.isEmpty(initProcessName)) {
                initProcessName = context.getPackageName();
            }
            an.a("Beta will init at: %s", initProcessName);
            String str = com.tencent.bugly.crashreport.common.info.a.b().e;
            an.a("current process: %s", str);
            if (TextUtils.equals(initProcessName, str)) {
                e eVar = e.E;
                if (!TextUtils.isEmpty(eVar.v)) {
                    an.d("Beta has been initialized [apkMD5 : %s]", eVar.v);
                    return;
                }
                an.a("current upgrade sdk version:1.3.5", new Object[0]);
                eVar.D = z;
                if (upgradeCheckPeriod < 0) {
                    an.d("upgradeCheckPeriod cannot be negative", new Object[0]);
                } else {
                    eVar.c = upgradeCheckPeriod;
                    an.a("setted upgradeCheckPeriod: %d", Long.valueOf(upgradeCheckPeriod));
                }
                if (initDelay < 0) {
                    an.d("initDelay cannot be negative", new Object[0]);
                } else {
                    eVar.b = initDelay;
                    an.a("setted initDelay: %d", Long.valueOf(initDelay));
                }
                if (smallIconId != 0) {
                    try {
                        if (context.getResources().getDrawable(smallIconId) != null) {
                            eVar.f = smallIconId;
                            an.a("setted smallIconId: %d", Integer.valueOf(smallIconId));
                        }
                    } catch (Exception e) {
                        an.e("smallIconId is not available:\n %s", e.toString());
                    }
                }
                if (largeIconId != 0) {
                    try {
                        if (context.getResources().getDrawable(largeIconId) != null) {
                            eVar.g = largeIconId;
                            an.a("setted largeIconId: %d", Integer.valueOf(largeIconId));
                        }
                    } catch (Exception e2) {
                        an.e("largeIconId is not available:\n %s", e2.toString());
                    }
                }
                if (defaultBannerId != 0) {
                    try {
                        if (context.getResources().getDrawable(defaultBannerId) != null) {
                            eVar.h = defaultBannerId;
                            an.a("setted defaultBannerId: %d", Integer.valueOf(defaultBannerId));
                        }
                    } catch (Exception e3) {
                        an.e("defaultBannerId is not available:\n %s", e3.toString());
                    }
                }
                if (upgradeDialogLayoutId != 0) {
                    try {
                        XmlResourceParser layout = context.getResources().getLayout(upgradeDialogLayoutId);
                        if (layout != null) {
                            eVar.i = upgradeDialogLayoutId;
                            an.a("setted upgradeDialogLayoutId: %d", Integer.valueOf(upgradeDialogLayoutId));
                            layout.close();
                        }
                    } catch (Exception e4) {
                        an.e("upgradeDialogLayoutId is not available:\n %s", e4.toString());
                    }
                }
                if (tipsDialogLayoutId != 0) {
                    try {
                        XmlResourceParser layout2 = context.getResources().getLayout(tipsDialogLayoutId);
                        if (layout2 != null) {
                            eVar.j = tipsDialogLayoutId;
                            an.a("setted tipsDialogLayoutId: %d", Integer.valueOf(tipsDialogLayoutId));
                            layout2.close();
                        }
                    } catch (Exception e5) {
                        an.e("tipsDialogLayoutId is not available:\n %s", e5.toString());
                    }
                }
                if (upgradeDialogLifecycleListener != null) {
                    try {
                        eVar.k = upgradeDialogLifecycleListener;
                        an.a("setted upgradeDialogLifecycleListener:%s" + upgradeDialogLifecycleListener, new Object[0]);
                    } catch (Exception e6) {
                        an.e("upgradeDialogLifecycleListener is not available:\n %", e6.toString());
                    }
                }
                if (canShowUpgradeActs != null && !canShowUpgradeActs.isEmpty()) {
                    for (Class<? extends Activity> cls : canShowUpgradeActs) {
                        if (cls != null) {
                            eVar.m.add(cls);
                        }
                    }
                    an.a("setted canShowUpgradeActs: %s", eVar.m);
                }
                if (canNotShowUpgradeActs != null && !canNotShowUpgradeActs.isEmpty()) {
                    for (Class<? extends Activity> cls2 : canNotShowUpgradeActs) {
                        if (cls2 != null) {
                            eVar.n.add(cls2);
                        }
                    }
                    an.a("setted canNotShowUpgradeActs: %s", eVar.n);
                }
                eVar.d = autoCheckUpgrade;
                Object[] objArr = new Object[1];
                objArr[0] = eVar.d ? "is opened" : "is closed";
                an.a("autoCheckUpgrade %s", objArr);
                eVar.ad = autoInstallApk;
                Object[] objArr2 = new Object[1];
                objArr2[0] = eVar.ad ? "is opened" : "is closed";
                an.a("autoInstallApk %s", objArr2);
                eVar.T = autoDownloadOn4g;
                Object[] objArr3 = new Object[1];
                objArr3[0] = eVar.T ? "is opened" : "is closed";
                an.a("autoDownloadOn4g %s", objArr3);
                eVar.e = showInterruptedStrategy;
                Object[] objArr4 = new Object[1];
                objArr4[0] = eVar.e ? "is opened" : "is closed";
                an.a("showInterruptedStrategy %s", objArr4);
                Object[] objArr5 = new Object[1];
                objArr5[0] = upgradeListener != null ? "is opened" : "is closed";
                an.a("isDIY %s", objArr5);
                if (storageDir != null) {
                    if (!storageDir.exists() && !storageDir.mkdirs()) {
                        an.a("storageDir is not exists: %s", storageDir.getAbsolutePath());
                    } else {
                        eVar.l = storageDir;
                        an.a("setted storageDir: %s", storageDir.getAbsolutePath());
                    }
                }
                if (eVar.p == null) {
                    eVar.p = s.a;
                }
                if (TextUtils.isEmpty(eVar.u)) {
                    eVar.u = com.tencent.bugly.crashreport.common.info.a.b().f();
                }
                eVar.R = enableNotification;
                an.a("enableNotification %s", enableNotification + "");
                eVar.S = autoDownloadOnWifi;
                an.a("autoDownloadOnWifi %s", autoDownloadOnWifi + "");
                eVar.U = canShowApkInfo;
                an.a("canShowApkInfo %s", canShowApkInfo + "");
                eVar.V = canAutoPatch;
                an.a("canAutoPatch %s", canAutoPatch + "");
                eVar.W = betaPatchListener;
                eVar.x = appVersionName;
                eVar.w = appVersionCode;
                eVar.X = canNotifyUserRestart;
                an.a("canNotifyUserRestart %s", canNotifyUserRestart + "");
                eVar.Y = canAutoDownloadPatch;
                an.a("canAutoDownloadPatch %s", canAutoDownloadPatch + "");
                eVar.Z = enableHotfix;
                an.a("enableHotfix %s", enableHotfix + "");
                TinkerManager.setPatchRestartOnScreenOff(setPatchRestartOnScreenOff);
                an.a("setPatchRestartOnScreenOff %s", setPatchRestartOnScreenOff + "");
                if (soBlackList != null && !soBlackList.isEmpty()) {
                    for (String str2 : soBlackList) {
                        if (str2 != null) {
                            eVar.aa.add(str2);
                        }
                    }
                    an.a("setted soBlackList: %s", eVar.aa);
                }
                if (appChannel != null) {
                    eVar.P = appChannel;
                    an.a("Beta channel %s", appChannel);
                }
                eVar.a(context);
                ResBean.a = (ResBean) com.tencent.bugly.beta.global.a.a("rb.bch", ResBean.CREATOR);
                if (ResBean.a == null) {
                    ResBean.a = new ResBean();
                }
                c.a.e = upgradeListener;
                c.a.f = upgradeStateListener;
                c.a.d = downloadListener;
                if (getStrategyTask() != null && downloadListener != null) {
                    getStrategyTask().addListener(c.a.d);
                }
                if (enableHotfix) {
                    an.a("enableHotfix %s", "1");
                    ap.b("D4", "1");
                    r.a(context);
                }
                Resources resources = context.getResources();
                DisplayMetrics displayMetrics = resources.getDisplayMetrics();
                Configuration configuration = resources.getConfiguration();
                configuration.locale = Locale.getDefault();
                if (configuration.locale.equals(Locale.US) || configuration.locale.equals(Locale.ENGLISH)) {
                    strToastYourAreTheLatestVersion = context.getResources().getString(R.string.strToastYourAreTheLatestVersion);
                    strToastCheckUpgradeError = context.getResources().getString(R.string.strToastCheckUpgradeError);
                    strToastCheckingUpgrade = context.getResources().getString(R.string.strToastCheckingUpgrade);
                    strNotificationDownloading = context.getResources().getString(R.string.strNotificationDownloading);
                    strNotificationClickToView = context.getResources().getString(R.string.strNotificationClickToView);
                    strNotificationClickToInstall = context.getResources().getString(R.string.strNotificationClickToInstall);
                    strNotificationClickToContinue = context.getResources().getString(R.string.strNotificationClickToContinue);
                    strNotificationClickToRetry = context.getResources().getString(R.string.strNotificationClickToRetry);
                    strNotificationDownloadSucc = context.getResources().getString(R.string.strNotificationDownloadSucc);
                    strNotificationDownloadError = context.getResources().getString(R.string.strNotificationDownloadError);
                    strNotificationHaveNewVersion = context.getResources().getString(R.string.strNotificationHaveNewVersion);
                    strNetworkTipsMessage = context.getResources().getString(R.string.strNetworkTipsMessage);
                    strNetworkTipsTitle = context.getResources().getString(R.string.strNetworkTipsTitle);
                    strNetworkTipsConfirmBtn = context.getResources().getString(R.string.strNetworkTipsConfirmBtn);
                    strNetworkTipsCancelBtn = context.getResources().getString(R.string.strNetworkTipsCancelBtn);
                    strUpgradeDialogVersionLabel = context.getResources().getString(R.string.strUpgradeDialogVersionLabel);
                    strUpgradeDialogFileSizeLabel = context.getResources().getString(R.string.strUpgradeDialogFileSizeLabel);
                    strUpgradeDialogUpdateTimeLabel = context.getResources().getString(R.string.strUpgradeDialogUpdateTimeLabel);
                    strUpgradeDialogFeatureLabel = context.getResources().getString(R.string.strUpgradeDialogFeatureLabel);
                    strUpgradeDialogUpgradeBtn = context.getResources().getString(R.string.strUpgradeDialogUpgradeBtn);
                    strUpgradeDialogInstallBtn = context.getResources().getString(R.string.strUpgradeDialogInstallBtn);
                    strUpgradeDialogRetryBtn = context.getResources().getString(R.string.strUpgradeDialogRetryBtn);
                    strUpgradeDialogContinueBtn = context.getResources().getString(R.string.strUpgradeDialogContinueBtn);
                    strUpgradeDialogCancelBtn = context.getResources().getString(R.string.strUpgradeDialogCancelBtn);
                }
                resources.updateConfiguration(configuration, displayMetrics);
                am.a().a(new d(1, new Object[0]), eVar.b);
                ac a3 = ac.a();
                int i3 = instance.id;
                int i4 = e.a - 1;
                e.a = i4;
                a3.a(i3, i4);
                an.a("Beta init finished...", new Object[0]);
            }
        }
    }

    @Override // com.tencent.bugly.a
    public synchronized void init(Context context, boolean z, BuglyStrategy buglyStrategy) {
        com.tencent.bugly.crashreport.common.info.a.b().c("G10", "1.3.5");
        if (autoInit) {
            init(context, z);
        }
    }

    @Override // com.tencent.bugly.a
    public String[] getTables() {
        return new String[]{"dl_1002", "ge_1002", "st_1002"};
    }

    @Override // com.tencent.bugly.a
    public void onDbUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        Cursor cursor;
        Throwable th;
        while (i < i2) {
            if (i == 10) {
                try {
                    StringBuilder sb = new StringBuilder();
                    sb.setLength(0);
                    sb.append(" CREATE TABLE  IF NOT EXISTS ");
                    sb.append("st_1002");
                    sb.append(" ( ");
                    sb.append(FileDownloadModel.ID);
                    sb.append(" ");
                    sb.append("integer");
                    sb.append(" , ");
                    sb.append("_tp");
                    sb.append(" ");
                    sb.append("text");
                    sb.append(" , ");
                    sb.append("_tm");
                    sb.append(" ");
                    sb.append("int");
                    sb.append(" , ");
                    sb.append("_dt");
                    sb.append(" ");
                    sb.append("blob");
                    sb.append(",primary key(");
                    sb.append(FileDownloadModel.ID);
                    sb.append(",");
                    sb.append("_tp");
                    sb.append(" )) ");
                    an.c("create %s", sb.toString());
                    sQLiteDatabase.execSQL(sb.toString());
                } catch (Throwable th2) {
                    if (!an.b(th2)) {
                        th2.printStackTrace();
                    }
                }
                try {
                    cursor = sQLiteDatabase.query("t_pf", null, "_id = 1002", null, null, null, null);
                } catch (Throwable th3) {
                    cursor = null;
                    th = th3;
                }
                if (cursor == null) {
                    if (cursor != null) {
                        cursor.close();
                        return;
                    }
                    return;
                }
                while (cursor.moveToNext()) {
                    try {
                        try {
                            ContentValues contentValues = new ContentValues();
                            if (cursor.getLong(cursor.getColumnIndex(FileDownloadModel.ID)) > 0) {
                                contentValues.put(FileDownloadModel.ID, Long.valueOf(cursor.getLong(cursor.getColumnIndex(FileDownloadModel.ID))));
                            }
                            contentValues.put("_tm", Long.valueOf(cursor.getLong(cursor.getColumnIndex("_tm"))));
                            contentValues.put("_tp", cursor.getString(cursor.getColumnIndex("_tp")));
                            contentValues.put("_dt", cursor.getBlob(cursor.getColumnIndex("_dt")));
                            sQLiteDatabase.replace("st_1002", null, contentValues);
                        } catch (Throwable th4) {
                            th = th4;
                            if (!an.b(th)) {
                                th.printStackTrace();
                            }
                            if (cursor == null) {
                                i++;
                            }
                            cursor.close();
                            i++;
                        }
                    } catch (Throwable th5) {
                        th = th5;
                        if (cursor != null) {
                            cursor.close();
                        }
                        throw th;
                    }
                }
                if (cursor == null) {
                }
                cursor.close();
            }
            i++;
        }
    }

    public static void registerDownloadListener(DownloadListener downloadListener2) {
        e.E.q = downloadListener2;
        if (e.E.q == null || c.a.c == null) {
            return;
        }
        c.a.c.addListener(downloadListener2);
    }

    public static void unregisterDownloadListener() {
        if (c.a.c != null) {
            c.a.c.removeListener(e.E.q);
        }
        e.E.q = null;
    }

    public static DownloadTask startDownload() {
        if (c.a.h == null || c.a.h.b[0] != c.a.c) {
            c.a.h = new d(13, c.a.c, c.a.b);
        }
        c.a.h.run();
        return c.a.c;
    }

    public static void cancelDownload() {
        if (c.a.i == null || c.a.i.b[0] != c.a.c || c.a.i.b[1] != c.a.b || ((Boolean) c.a.i.b[2]).booleanValue() != c.a.g) {
            c.a.i = new d(14, c.a.c, c.a.b, Boolean.valueOf(c.a.g));
        }
        c.a.i.run();
    }

    public static DownloadTask getStrategyTask() {
        if (a == null) {
            c.a.b = (BetaGrayStrategy) com.tencent.bugly.beta.global.a.a("st.bch", BetaGrayStrategy.CREATOR);
            if (c.a.b != null) {
                a = e.E.p.a(c.a.b.a.f.b, e.E.t.getAbsolutePath(), null, c.a.b.a.f.a);
                c.a.c = a;
            }
        }
        return c.a.c;
    }

    public static synchronized void showUpgradeDialog(String str, int i, String str2, long j, int i2, int i3, String str3, String str4, long j2, String str5, String str6, int i4, DownloadListener downloadListener2, Runnable runnable, Runnable runnable2, boolean z) {
        y yVar;
        synchronized (Beta.class) {
            HashMap hashMap = new HashMap();
            hashMap.put("IMG_title", str6);
            hashMap.put("VAL_style", String.valueOf(i4));
            y yVar2 = new y(str, str2, j, 0, new v(e.E.u, (byte) 1, i3, str3, i2, "", 1L, "", str5, "1.3.5", ""), new u(str5, str4, "", j2, ""), (byte) i, 0, 0L, null, "", hashMap, null, 1, System.currentTimeMillis(), 1);
            if (a != null && !a.getDownloadUrl().equals(str4)) {
                a.delete(true);
                a = null;
            }
            if (a == null) {
                yVar = yVar2;
                a = e.E.p.a(yVar.f.b, e.E.t.getAbsolutePath(), null, yVar.f.a);
            } else {
                yVar = yVar2;
            }
            a.addListener(downloadListener2);
            h.v.a(yVar, a);
            h.v.r = runnable;
            h.v.s = runnable2;
            f.a.a(e.E.p, yVar.l);
            if (z) {
                f fVar = f.a;
                Object[] objArr = new Object[2];
                objArr[0] = h.v;
                objArr[1] = Boolean.valueOf(yVar.g == 2);
                fVar.a(new d(2, objArr), 3000);
            } else {
                f fVar2 = f.a;
                Object[] objArr2 = new Object[2];
                objArr2[0] = h.v;
                objArr2[1] = Boolean.valueOf(yVar.g == 2);
                fVar2.a(new d(2, objArr2));
            }
        }
    }

    public static synchronized void onUpgradeReceived(String str, int i, String str2, long j, int i2, int i3, String str3, String str4, long j2, String str5, String str6, int i4, int i5, long j3, String str7, boolean z, boolean z2, int i6, String str8, long j4) {
        synchronized (Beta.class) {
            HashMap hashMap = new HashMap();
            hashMap.put("IMG_title", str6);
            hashMap.put("VAL_style", String.valueOf(i4));
            c.a.a(z, z2, i6, new y(str, str2, j, 0, new v(e.E.u, (byte) 1, i3, str3, i2, "", 1L, "", str5, "", ""), new u(str5, str4, "", j2, ""), (byte) i, i5, j3, null, "", hashMap, str7, 1, j4, 1), str8 == null ? "" : str8);
        }
    }

    public static synchronized y getUpgradeStrategy() {
        synchronized (Beta.class) {
            c.a.b = (BetaGrayStrategy) com.tencent.bugly.beta.global.a.a("st.bch", BetaGrayStrategy.CREATOR);
            try {
                if (c.a.b != null) {
                    return (y) c.a.b.a.clone();
                }
            } catch (Exception unused) {
            }
            return null;
        }
    }

    public static synchronized void installApk(File file) {
        synchronized (Beta.class) {
            try {
                y upgradeStrategy = getUpgradeStrategy();
                if (upgradeStrategy != null && com.tencent.bugly.beta.global.a.a(e.E.s, file, upgradeStrategy.f.a)) {
                    p.a.a(new w("install", System.currentTimeMillis(), (byte) 0, 0L, upgradeStrategy.e, upgradeStrategy.m, upgradeStrategy.p, null));
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    public static synchronized void saveInstallEvent(boolean z) {
        synchronized (Beta.class) {
            try {
                y upgradeStrategy = getUpgradeStrategy();
                if (upgradeStrategy != null && z) {
                    com.tencent.bugly.beta.global.a.a("installApkMd5", upgradeStrategy.f.a);
                    p.a.a(new w("install", System.currentTimeMillis(), (byte) 0, 0L, upgradeStrategy.e, upgradeStrategy.m, upgradeStrategy.p, null));
                    an.a("安装事件保存成功", new Object[0]);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    public static void applyTinkerPatch(Context context, String str) {
        TinkerManager.getInstance().applyPatch(context, str);
    }

    public static void downloadPatch() {
        q.a.b = q.a.a(null);
        try {
            if (q.a.b != null) {
                q.a.a(0, q.a.b.a, true);
            }
        } catch (Exception unused) {
        }
    }

    public static void applyDownloadedPatch() {
        if (new File(e.E.H.getAbsolutePath()).exists()) {
            TinkerManager.getInstance().applyPatch(e.E.H.getAbsolutePath(), true);
        } else {
            an.c(Beta.class, "[applyDownloadedPatch] patch file not exist", new Object[0]);
        }
    }

    public static void installTinker() {
        enableHotfix = true;
        installTinker(TinkerApplicationLike.getTinkerPatchApplicationLike());
    }

    public static void installTinker(Object obj) {
        enableHotfix = true;
        TinkerManager.installTinker(obj);
    }

    public static void installTinker(Object obj, Object obj2, Object obj3, Object obj4, TinkerManager.TinkerPatchResultListener tinkerPatchResultListener, Object obj5) {
        enableHotfix = true;
        TinkerManager.installTinker(obj, obj2, obj3, obj4, tinkerPatchResultListener, obj5);
    }

    public static void cleanTinkerPatch(boolean z) {
        com.tencent.bugly.beta.global.a.a("IS_PATCH_ROLL_BACK", false);
        TinkerManager.getInstance().cleanPatch(z);
    }

    public static void loadArmLibrary(Context context, String str) {
        TinkerManager.loadArmLibrary(context, str);
    }

    public static void loadArmV7Library(Context context, String str) {
        TinkerManager.loadArmV7Library(context, str);
    }

    public static void loadLibraryFromTinker(Context context, String str, String str2) {
        TinkerManager.loadLibraryFromTinker(context, str, str2);
    }

    public static void loadLibrary(String str) {
        e eVar = e.E;
        if (str != null) {
            try {
                if (!str.isEmpty()) {
                    if (com.tencent.bugly.beta.global.a.b("LoadSoFileResult", true)) {
                        com.tencent.bugly.beta.global.a.a("LoadSoFileResult", false);
                        String b = com.tencent.bugly.beta.global.a.b(str, "");
                        boolean b2 = com.tencent.bugly.beta.global.a.b("PatchResult", false);
                        if (!TextUtils.isEmpty(b) && b2) {
                            TinkerManager.loadLibraryFromTinker(eVar.s, "lib/" + b, str);
                        } else {
                            System.loadLibrary(str);
                        }
                        com.tencent.bugly.beta.global.a.a("LoadSoFileResult", true);
                        return;
                    }
                    System.loadLibrary(str);
                    com.tencent.bugly.beta.global.a.a("IS_PATCH_ROLL_BACK", true);
                    cleanTinkerPatch(true);
                    return;
                }
            } catch (Exception e) {
                e.printStackTrace();
                com.tencent.bugly.beta.global.a.a("LoadSoFileResult", false);
                return;
            }
        }
        an.e("libName is invalid", new Object[0]);
    }

    public static void unInit() {
        if (com.tencent.bugly.beta.global.a.b("IS_PATCH_ROLL_BACK", false)) {
            com.tencent.bugly.beta.global.a.a("IS_PATCH_ROLL_BACK", false);
            TinkerManager.getInstance().cleanPatch(true);
        }
    }
}
