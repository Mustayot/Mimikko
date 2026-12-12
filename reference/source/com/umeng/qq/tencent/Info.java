package com.umeng.qq.tencent;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class Info {
    private AuthAgent authAgent;
    private QQToken qqToken;

    private Info(String str) {
        this.qqToken = new QQToken(str);
        this.authAgent = new AuthAgent(this.qqToken);
    }

    public static Info get(String str, Context context) {
        try {
            PackageManager packageManager = context.getPackageManager();
            packageManager.getActivityInfo(new ComponentName(context.getPackageName(), "com.tencent.tauth.AuthActivity"), 0);
            packageManager.getActivityInfo(new ComponentName(context.getPackageName(), "com.tencent.connect.common.AssistActivity"), 0);
            return new Info(str);
        } catch (PackageManager.NameNotFoundException unused) {
            return null;
        }
    }

    public QQToken getQqToken() {
        return this.qqToken;
    }

    public int a(Activity activity, String str, IUiListener iUiListener) {
        return a(activity, str, iUiListener, "");
    }

    private int a(Activity activity, String str, IUiListener iUiListener, String str2) {
        String packageName = activity.getApplicationContext().getPackageName();
        Iterator<ApplicationInfo> it = activity.getPackageManager().getInstalledApplications(128).iterator();
        while (it.hasNext() && !packageName.equals(it.next().packageName)) {
        }
        BaseApi.isOEM = false;
        return this.authAgent.doLogin(activity, str, iUiListener, false);
    }
}
