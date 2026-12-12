package com.android.launcher3.compat;

import android.content.Context;
import android.content.pm.PackageInstaller;
import android.os.Handler;
import android.os.Process;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.SparseArray;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.ad;
import com.android.launcher3.compat.m;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* compiled from: PackageInstallerCompatVL.java */
/* loaded from: classes.dex */
public class o extends m {
    private static final boolean DEBUG = false;
    final PackageInstaller SE;
    private final com.android.launcher3.t SF;
    private final Context mAppContext;
    final SparseArray<String> SD = new SparseArray<>();
    private final HashMap<String, Boolean> SH = new HashMap<>();
    private final PackageInstaller.SessionCallback SJ = new PackageInstaller.SessionCallback() { // from class: com.android.launcher3.compat.o.1
        @Override // android.content.pm.PackageInstaller.SessionCallback
        public void onActiveChanged(int i, boolean z) {
        }

        @Override // android.content.pm.PackageInstaller.SessionCallback
        public void onCreated(int i) {
            aW(i);
        }

        @Override // android.content.pm.PackageInstaller.SessionCallback
        public void onFinished(int i, boolean z) {
            String str = o.this.SD.get(i);
            o.this.SD.remove(i);
            if (str != null) {
                o.this.c(m.a.d(z ? 0 : 2, str));
            }
        }

        @Override // android.content.pm.PackageInstaller.SessionCallback
        public void onProgressChanged(int i, float f) {
            PackageInstaller.SessionInfo b = o.this.b(o.this.SE.getSessionInfo(i));
            if (b == null || b.getAppPackageName() == null) {
                return;
            }
            o.this.c(m.a.a(b));
        }

        @Override // android.content.pm.PackageInstaller.SessionCallback
        public void onBadgingChanged(int i) {
            aW(i);
        }

        private PackageInstaller.SessionInfo aW(int i) {
            PackageInstaller.SessionInfo b = o.this.b(o.this.SE.getSessionInfo(i));
            if (b == null || b.getAppPackageName() == null) {
                return null;
            }
            o.this.SD.put(i, b.getAppPackageName());
            o.this.a(b, Process.myUserHandle());
            ad kv = ad.kv();
            if (kv != null) {
                kv.kx().az(b.getAppPackageName());
            }
            return b;
        }
    };
    private final Handler SG = new Handler(LauncherModel.lf());

    o(Context context) {
        this.mAppContext = context.getApplicationContext();
        this.SE = context.getPackageManager().getPackageInstaller();
        this.SF = ad.T(context).kw();
        this.SE.registerSessionCallback(this.SJ, this.SG);
    }

    @Override // com.android.launcher3.compat.m
    public HashMap<String, Integer> oP() {
        HashMap<String, Integer> hashMap = new HashMap<>();
        UserHandle myUserHandle = Process.myUserHandle();
        for (PackageInstaller.SessionInfo sessionInfo : oQ()) {
            a(sessionInfo, myUserHandle);
            if (sessionInfo.getAppPackageName() != null) {
                hashMap.put(sessionInfo.getAppPackageName(), Integer.valueOf((int) (sessionInfo.getProgress() * 100.0f)));
                this.SD.put(sessionInfo.getSessionId(), sessionInfo.getAppPackageName());
            }
        }
        return hashMap;
    }

    void a(PackageInstaller.SessionInfo sessionInfo, UserHandle userHandle) {
        String appPackageName = sessionInfo.getAppPackageName();
        if (appPackageName != null) {
            this.SF.a(appPackageName, userHandle, sessionInfo.getAppIcon(), sessionInfo.getAppLabel());
        }
    }

    @Override // com.android.launcher3.compat.m
    public void onStop() {
        this.SE.unregisterSessionCallback(this.SJ);
    }

    void c(m.a aVar) {
        ad kv = ad.kv();
        if (kv != null) {
            kv.kx().a(aVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public PackageInstaller.SessionInfo b(PackageInstaller.SessionInfo sessionInfo) {
        if (sessionInfo == null || sessionInfo.getInstallerPackageName() == null || TextUtils.isEmpty(sessionInfo.getAppPackageName())) {
            return null;
        }
        String installerPackageName = sessionInfo.getInstallerPackageName();
        synchronized (this.SH) {
            if (!this.SH.containsKey(installerPackageName)) {
                boolean z = true;
                if (i.an(this.mAppContext).getApplicationInfo(installerPackageName, 1, Process.myUserHandle()) == null) {
                    z = false;
                }
                this.SH.put(installerPackageName, Boolean.valueOf(z));
            }
        }
        if (this.SH.get(installerPackageName).booleanValue()) {
            return sessionInfo;
        }
        return null;
    }

    @Override // com.android.launcher3.compat.m
    public List<PackageInstaller.SessionInfo> oQ() {
        ArrayList arrayList = new ArrayList(this.SE.getAllSessions());
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            if (b((PackageInstaller.SessionInfo) it.next()) == null) {
                it.remove();
            }
        }
        return arrayList;
    }
}
