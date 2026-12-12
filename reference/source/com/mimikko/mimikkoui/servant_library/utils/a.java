package com.mimikko.mimikkoui.servant_library.utils;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Process;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import def.bgl;
import java.util.List;

/* compiled from: ProcessInfoUtil.java */
/* loaded from: classes2.dex */
public class a {
    private static final String TAG = "ProcessInfoUtil";
    private static String cOt;

    public static String fu(Context context) {
        if (cOt != null) {
            return cOt;
        }
        int myPid = Process.myPid();
        ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses = activityManager != null ? activityManager.getRunningAppProcesses() : null;
        if (runningAppProcesses == null) {
            return null;
        }
        for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : runningAppProcesses) {
            if (runningAppProcessInfo.pid == myPid) {
                String str = runningAppProcessInfo.processName;
                bgl.d(TAG, "getCurrentProcessName=" + str);
                cOt = str;
                return str;
            }
        }
        return "";
    }

    public static String N(Context context, String str) {
        if (context == null) {
            return "";
        }
        return context.getPackageName() + str;
    }

    public static Boolean O(@NonNull Context context, String str) {
        String fu = fu(context);
        if (fu == null) {
            return null;
        }
        return Boolean.valueOf(TextUtils.equals(fu, context.getPackageName() + str));
    }
}
