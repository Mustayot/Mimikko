package com.android.launcher3.compat;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageInstaller;
import android.support.annotation.NonNull;
import com.android.launcher3.bf;
import java.util.HashMap;
import java.util.List;

/* compiled from: PackageInstallerCompat.java */
/* loaded from: classes.dex */
public abstract class m {
    public static final int SA = 0;
    public static final int SB = 1;
    private static m SC = null;
    public static final int STATUS_FAILED = 2;
    private static final Object Ss = new Object();

    public abstract HashMap<String, Integer> oP();

    public abstract List<PackageInstaller.SessionInfo> oQ();

    public abstract void onStop();

    public static m ao(Context context) {
        m mVar;
        synchronized (Ss) {
            if (SC == null) {
                if (bf.Jv) {
                    SC = new o(context);
                } else {
                    SC = new n(context);
                }
            }
            mVar = SC;
        }
        return mVar;
    }

    /* compiled from: PackageInstallerCompat.java */
    public static final class a {
        public final ComponentName componentName;
        public final String packageName;
        public final int progress;
        public final int state;

        private a(@NonNull PackageInstaller.SessionInfo sessionInfo) {
            this.state = 1;
            this.packageName = sessionInfo.getAppPackageName();
            this.componentName = new ComponentName(this.packageName, "");
            this.progress = (int) (sessionInfo.getProgress() * 100.0f);
        }

        public a(String str, int i, int i2) {
            this.state = i;
            this.packageName = str;
            this.componentName = new ComponentName(str, "");
            this.progress = i2;
        }

        public static a a(PackageInstaller.SessionInfo sessionInfo) {
            return new a(sessionInfo);
        }

        public static a d(int i, String str) {
            return new a(str, i, 0);
        }
    }
}
