package com.android.launcher3.util;

import android.app.AppOpsManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.UserHandle;
import android.text.TextUtils;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import java.net.URISyntaxException;
import java.util.List;

/* compiled from: PackageManagerHelper.java */
/* loaded from: classes.dex */
public class t {
    private final PackageManager Sp;
    private final Context mContext;
    private final com.android.launcher3.compat.i xo;

    public t(Context context) {
        this.mContext = context;
        this.Sp = context.getPackageManager();
        this.xo = com.android.launcher3.compat.i.an(context);
    }

    public boolean j(String str, UserHandle userHandle) {
        ApplicationInfo applicationInfo = this.xo.getApplicationInfo(str, 8192, userHandle);
        return (applicationInfo == null || (applicationInfo.flags & 262144) == 0) ? false : true;
    }

    public boolean k(String str, UserHandle userHandle) {
        ApplicationInfo applicationInfo = this.xo.getApplicationInfo(str, 0, userHandle);
        return applicationInfo != null && c(applicationInfo);
    }

    public boolean isSafeMode() {
        return this.mContext.getPackageManager().isSafeMode();
    }

    public Intent l(String str, UserHandle userHandle) {
        List<com.android.launcher3.compat.f> activityList = this.xo.getActivityList(str, userHandle);
        if (activityList.isEmpty()) {
            return null;
        }
        return com.android.launcher3.e.a(activityList.get(0));
    }

    public static boolean a(PackageManager packageManager, String str) {
        return a(packageManager, str, 0);
    }

    public static boolean a(PackageManager packageManager, String str, int i) {
        try {
            ApplicationInfo applicationInfo = packageManager.getApplicationInfo(str, i);
            if (applicationInfo != null) {
                return applicationInfo.enabled;
            }
            return false;
        } catch (PackageManager.NameNotFoundException unused) {
            return false;
        }
    }

    public static boolean c(ApplicationInfo applicationInfo) {
        return bf.Js && (applicationInfo.flags & 1073741824) != 0;
    }

    public boolean b(Intent intent, String str) {
        ResolveInfo resolveActivity = this.Sp.resolveActivity(intent, 0);
        if (resolveActivity == null) {
            return false;
        }
        if (TextUtils.isEmpty(resolveActivity.activityInfo.permission)) {
            return true;
        }
        if (TextUtils.isEmpty(str) || this.Sp.checkPermission(resolveActivity.activityInfo.permission, str) != 0) {
            return false;
        }
        if (!bf.Jt || TextUtils.isEmpty(AppOpsManager.permissionToOp(resolveActivity.activityInfo.permission))) {
            return true;
        }
        try {
            return this.Sp.getApplicationInfo(str, 0).targetSdkVersion >= 23;
        } catch (PackageManager.NameNotFoundException unused) {
            return false;
        }
    }

    public static Intent aN(String str) {
        return new Intent("android.intent.action.VIEW").setData(new Uri.Builder().scheme("market").authority("details").appendQueryParameter("id", str).build());
    }

    public static Intent q(Context context, String str) {
        try {
            Intent parseUri = Intent.parseUri(context.getString(ba.q.market_search_intent), 0);
            if (!TextUtils.isEmpty(str)) {
                parseUri.setData(parseUri.getData().buildUpon().appendQueryParameter("q", str).build());
            }
            return parseUri;
        } catch (URISyntaxException e) {
            throw new RuntimeException(e);
        }
    }
}
