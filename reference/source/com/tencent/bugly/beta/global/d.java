package com.tencent.bugly.beta.global;

import android.content.ComponentName;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageManager;
import android.text.TextUtils;
import com.tencent.bugly.beta.Beta;
import com.tencent.bugly.beta.UpgradeInfo;
import com.tencent.bugly.beta.download.BetaReceiver;
import com.tencent.bugly.beta.download.DownloadListener;
import com.tencent.bugly.beta.download.DownloadTask;
import com.tencent.bugly.beta.ui.BetaActivity;
import com.tencent.bugly.beta.ui.g;
import com.tencent.bugly.beta.ui.h;
import com.tencent.bugly.beta.upgrade.BetaGrayStrategy;
import com.tencent.bugly.beta.upgrade.UpgradeListener;
import com.tencent.bugly.beta.upgrade.UpgradeStateListener;
import com.tencent.bugly.proguard.an;
import com.tencent.bugly.proguard.ap;
import com.tencent.bugly.proguard.p;
import com.tencent.bugly.proguard.w;
import com.tencent.bugly.proguard.x;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class d implements Runnable {
    int a;
    public final Object[] b;

    public d(int i, Object... objArr) {
        this.a = i;
        this.b = objArr;
    }

    /* JADX WARN: Removed duplicated region for block: B:268:0x063f  */
    /* JADX WARN: Removed duplicated region for block: B:270:? A[RETURN, SYNTHETIC] */
    @Override // java.lang.Runnable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void run() {
        ArrayList arrayList;
        try {
            UpgradeInfo upgradeInfo = null;
            switch (this.a) {
                case 1:
                    try {
                        an.a("Beta async init start...", new Object[0]);
                        e eVar = e.E;
                        synchronized (e.E) {
                            try {
                                eVar.v = ap.a(new File(eVar.z.applicationInfo.publicSourceDir), "MD5");
                            } catch (Exception unused) {
                                eVar.v = null;
                            }
                            if (TextUtils.isEmpty(eVar.v)) {
                                eVar.v = "null";
                                an.e("无法获取md5值", new Object[0]);
                            }
                            if (eVar.C) {
                                a.a(eVar.t);
                            }
                            BetaGrayStrategy betaGrayStrategy = (BetaGrayStrategy) a.a("st.bch", BetaGrayStrategy.CREATOR);
                            if (betaGrayStrategy != null && betaGrayStrategy.a != null) {
                                if (TextUtils.equals(betaGrayStrategy.a.e.i.toUpperCase(), eVar.v)) {
                                    if (a.a("st.bch")) {
                                        String b = a.b("installApkMd5", (String) null);
                                        if (!TextUtils.isEmpty(b) && TextUtils.equals(b, eVar.v)) {
                                            p.a.a(new w("active", System.currentTimeMillis(), (byte) 0, 0L, null, betaGrayStrategy.a.m, betaGrayStrategy.a.p, null));
                                        } else {
                                            an.a("activated from the other way", new Object[0]);
                                        }
                                        eVar.A.edit().remove("installApkMd5").apply();
                                        eVar.p.a(betaGrayStrategy.a.f.b, eVar.t.getAbsolutePath(), null, null).delete(true);
                                        a.a(eVar.t);
                                        f.a.a();
                                        an.a("upgrade success", new Object[0]);
                                    } else {
                                        an.d("delete strategy failed", new Object[0]);
                                    }
                                }
                                an.a("[this md5:%s] [strategy md5:%s]", eVar.v, betaGrayStrategy.a.e.i);
                            }
                            e.E.notifyAll();
                        }
                        eVar.s.registerReceiver(new BetaReceiver(), new IntentFilter("android.net.conn.CONNECTIVITY_CHANGE"));
                        if (eVar.d) {
                            Beta.checkUpgrade(false, false);
                        }
                        if (e.E.F.a.b && (arrayList = (ArrayList) p.a.a()) != null && !arrayList.isEmpty()) {
                            com.tencent.bugly.beta.upgrade.b.a.a(new x(arrayList), true);
                        }
                        an.a("Beta async init end...", new Object[0]);
                        return;
                    } catch (Exception e) {
                        if (an.b(e)) {
                            return;
                        }
                        e.printStackTrace();
                        return;
                    }
                case 2:
                    g.a((com.tencent.bugly.beta.ui.b) this.b[0], ((Boolean) this.b[1]).booleanValue());
                    return;
                case 3:
                    BetaGrayStrategy betaGrayStrategy2 = (BetaGrayStrategy) this.b[0];
                    DownloadTask downloadTask = (DownloadTask) this.b[1];
                    if (!betaGrayStrategy2.d) {
                        betaGrayStrategy2.d = true;
                        betaGrayStrategy2.c = System.currentTimeMillis();
                        a.a("st.bch", betaGrayStrategy2);
                    }
                    if (downloadTask.getStatus() != 2) {
                        if (downloadTask.getStatus() == 1) {
                            p.a.a(new w("pop", System.currentTimeMillis(), (byte) 4, 0L, betaGrayStrategy2.a.e, betaGrayStrategy2.a.m, betaGrayStrategy2.a.p, null));
                            return;
                        } else {
                            p.a.a(new w("pop", System.currentTimeMillis(), (byte) 3, 0L, betaGrayStrategy2.a.e, betaGrayStrategy2.a.m, betaGrayStrategy2.a.p, null));
                            return;
                        }
                    }
                    return;
                case 4:
                    BetaGrayStrategy betaGrayStrategy3 = (BetaGrayStrategy) this.b[0];
                    DownloadTask downloadTask2 = (DownloadTask) this.b[1];
                    boolean booleanValue = ((Boolean) this.b[2]).booleanValue();
                    if (downloadTask2.getStatus() != 2) {
                        betaGrayStrategy3.d = false;
                        betaGrayStrategy3.c = System.currentTimeMillis();
                        if (!booleanValue && betaGrayStrategy3.a.g != 2) {
                            betaGrayStrategy3.b++;
                        }
                        a.a("st.bch", betaGrayStrategy3);
                        p.a.a(new w("pop", System.currentTimeMillis(), (byte) 2, 0L, betaGrayStrategy3.a.e, betaGrayStrategy3.a.m, betaGrayStrategy3.a.p, null));
                        return;
                    }
                    return;
                case 5:
                    com.tencent.bugly.beta.utils.f.a(e.E.s, (String) this.b[0]);
                    return;
                case 6:
                    synchronized (this) {
                        if (!((Boolean) this.b[0]).booleanValue()) {
                            this.b[0] = true;
                            ((Runnable) this.b[1]).run();
                        }
                    }
                    return;
                case 7:
                    ((h) this.b[0]).c();
                    return;
                case 8:
                    List<DownloadListener> list = (List) this.b[0];
                    if (list != null) {
                        for (DownloadListener downloadListener : list) {
                            if (downloadListener != null) {
                                downloadListener.onCompleted((DownloadTask) this.b[1]);
                            }
                        }
                        return;
                    }
                    return;
                case 9:
                    List<DownloadListener> list2 = (List) this.b[0];
                    if (list2 != null) {
                        for (DownloadListener downloadListener2 : list2) {
                            if (downloadListener2 != null) {
                                downloadListener2.onReceive((DownloadTask) this.b[1]);
                            }
                        }
                    }
                    if (e.E.W == null || e.E.ae != 3) {
                        return;
                    }
                    DownloadTask downloadTask3 = (DownloadTask) this.b[1];
                    e.E.W.onDownloadReceived(downloadTask3.getSavedLength(), downloadTask3.getTotalLength());
                    return;
                case 10:
                    List<DownloadListener> list3 = (List) this.b[0];
                    if (list3 != null) {
                        for (DownloadListener downloadListener3 : list3) {
                            if (downloadListener3 != null) {
                                downloadListener3.onFailed((DownloadTask) this.b[1], ((Integer) this.b[2]).intValue(), (String) this.b[3]);
                            }
                        }
                        return;
                    }
                    return;
                case 11:
                    g.a((com.tencent.bugly.beta.ui.b) this.b[0], ((Boolean) this.b[1]).booleanValue(), ((Boolean) this.b[2]).booleanValue(), ((Long) this.b[3]).longValue());
                    an.a("BetaAct TYPE_actCanShow checking : " + this.b[0].hashCode(), new Object[0]);
                    return;
                case 12:
                    boolean booleanValue2 = ((Boolean) this.b[0]).booleanValue();
                    com.tencent.bugly.beta.upgrade.a aVar = (com.tencent.bugly.beta.upgrade.a) this.b[1];
                    synchronized (this.b[1]) {
                        if (!booleanValue2) {
                            try {
                                if (!aVar.d) {
                                    this.b[0] = true;
                                    aVar.a(aVar.b, null, 0L, 0L, false, "request is not finished");
                                    aVar.c[1] = true;
                                    aVar.d = false;
                                    an.a("request is not finished", new Object[0]);
                                }
                            } finally {
                            }
                        }
                    }
                    return;
                case 13:
                    DownloadTask downloadTask4 = (DownloadTask) this.b[0];
                    BetaGrayStrategy betaGrayStrategy4 = (BetaGrayStrategy) this.b[1];
                    if (downloadTask4 != null && betaGrayStrategy4 != null) {
                        switch (downloadTask4.getStatus()) {
                            case 0:
                            case 1:
                            case 3:
                            case 4:
                            case 5:
                                if (!betaGrayStrategy4.d) {
                                    betaGrayStrategy4.d = true;
                                    betaGrayStrategy4.c = System.currentTimeMillis();
                                    a.a("st.bch", betaGrayStrategy4);
                                }
                                if (downloadTask4.getStatus() != 2) {
                                    if (downloadTask4.getStatus() == 1) {
                                        p.a.a(new w("pop", System.currentTimeMillis(), (byte) 4, 0L, betaGrayStrategy4.a.e, betaGrayStrategy4.a.m, betaGrayStrategy4.a.p, null));
                                    } else {
                                        p.a.a(new w("pop", System.currentTimeMillis(), (byte) 3, 0L, betaGrayStrategy4.a.e, betaGrayStrategy4.a.m, betaGrayStrategy4.a.p, null));
                                    }
                                }
                                if (downloadTask4.getStatus() == 1 && a.a(e.E.s, downloadTask4.getSaveFile(), betaGrayStrategy4.a.f.a)) {
                                    p.a.a(new w("install", System.currentTimeMillis(), (byte) 0, 0L, betaGrayStrategy4.a.e, betaGrayStrategy4.a.m, betaGrayStrategy4.a.p, null));
                                    return;
                                } else {
                                    downloadTask4.download();
                                    return;
                                }
                            case 2:
                                downloadTask4.stop();
                                return;
                            default:
                                return;
                        }
                    }
                    an.a("strategyTask or betaStrategy is null", new Object[0]);
                    return;
                case 14:
                    DownloadTask downloadTask5 = (DownloadTask) this.b[0];
                    BetaGrayStrategy betaGrayStrategy5 = (BetaGrayStrategy) this.b[1];
                    boolean booleanValue3 = ((Boolean) this.b[2]).booleanValue();
                    if (downloadTask5 != null && betaGrayStrategy5 != null) {
                        if (downloadTask5.getStatus() != 2) {
                            betaGrayStrategy5.d = false;
                            betaGrayStrategy5.c = System.currentTimeMillis();
                            if (!booleanValue3 && betaGrayStrategy5.a.g != 2) {
                                betaGrayStrategy5.b++;
                            }
                            a.a("st.bch", betaGrayStrategy5);
                            p.a.a(new w("pop", System.currentTimeMillis(), (byte) 2, 0L, betaGrayStrategy5.a.e, betaGrayStrategy5.a.m, betaGrayStrategy5.a.p, null));
                            return;
                        }
                        return;
                    }
                    an.a("strategyTask or betaStrategy is null", new Object[0]);
                    return;
                case 15:
                    if (!((com.tencent.bugly.beta.ui.b) this.b[0]).b() && !TextUtils.equals(g.a(), BetaActivity.class.getCanonicalName())) {
                        g.a((com.tencent.bugly.beta.ui.b) this.b[0], ((Boolean) this.b[1]).booleanValue(), ((Boolean) this.b[2]).booleanValue(), ((Long) this.b[3]).longValue());
                        return;
                    }
                    com.tencent.bugly.beta.utils.e.a(this, 3000L);
                    return;
                case 16:
                    UpgradeListener upgradeListener = (UpgradeListener) this.b[0];
                    int intValue = ((Integer) this.b[1]).intValue();
                    BetaGrayStrategy betaGrayStrategy6 = (BetaGrayStrategy) this.b[2];
                    boolean booleanValue4 = ((Boolean) this.b[3]).booleanValue();
                    boolean booleanValue5 = ((Boolean) this.b[4]).booleanValue();
                    if (betaGrayStrategy6 != null) {
                        upgradeInfo = new UpgradeInfo(betaGrayStrategy6.a);
                    }
                    upgradeListener.onUpgrade(intValue, upgradeInfo, booleanValue4, booleanValue5);
                    return;
                case 17:
                    try {
                        PackageManager packageManager = e.E.s.getPackageManager();
                        if (packageManager != null) {
                            ComponentName componentName = new ComponentName(e.E.s, BetaActivity.class.getName());
                            if (packageManager.getComponentEnabledSetting(componentName) == 2) {
                                packageManager.setComponentEnabledSetting(componentName, 1, 1);
                            }
                        }
                        ((Map) this.b[0]).put((Integer) this.b[1], (com.tencent.bugly.beta.ui.b) this.b[2]);
                        Intent intent = new Intent(e.E.s, (Class<?>) BetaActivity.class);
                        intent.putExtra("frag", (Integer) this.b[1]);
                        intent.setFlags(CommonNetImpl.FLAG_AUTH);
                        e.E.s.startActivity(intent);
                        return;
                    } catch (Exception e2) {
                        an.e("无法正常弹窗，请在AndroidManifest.xml中添加BetaActivity声明：\n<activity\n    android:name=\"com.tencent.bugly.beta.ui.BetaActivity\"\n    android:theme=\"@android:style/Theme.Translucent\" />", new Object[0]);
                        if (an.b(e2)) {
                            return;
                        }
                        e2.printStackTrace();
                        return;
                    }
                case 18:
                    UpgradeStateListener upgradeStateListener = (UpgradeStateListener) this.b[0];
                    int intValue2 = ((Integer) this.b[1]).intValue();
                    boolean booleanValue6 = ((Boolean) this.b[2]).booleanValue();
                    switch (intValue2) {
                        case -1:
                            upgradeStateListener.onUpgradeFailed(booleanValue6);
                            return;
                        case 0:
                            upgradeStateListener.onUpgradeSuccess(booleanValue6);
                            return;
                        case 1:
                            upgradeStateListener.onUpgradeNoVersion(booleanValue6);
                            return;
                        case 2:
                            upgradeStateListener.onUpgrading(booleanValue6);
                            return;
                        case 3:
                            upgradeStateListener.onDownloadCompleted(booleanValue6);
                            return;
                        default:
                            return;
                    }
                case 19:
                    Beta.checkUpgrade(((Boolean) this.b[0]).booleanValue(), ((Boolean) this.b[1]).booleanValue());
                    return;
                default:
                    return;
            }
        } catch (Exception e3) {
            if (an.b(e3)) {
            }
        }
        if (an.b(e3)) {
            e3.printStackTrace();
        }
    }
}
