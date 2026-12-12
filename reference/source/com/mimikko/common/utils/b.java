package com.mimikko.common.utils;

import android.app.Activity;
import android.app.ActivityOptions;
import android.app.PendingIntent;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Rect;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.StrictMode;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.Log;
import android.view.View;
import android.widget.Toast;
import com.mimikko.common.c;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.bgl;
import def.bgp;
import def.bht;
import java.util.ArrayList;
import java.util.List;

/* compiled from: IntentUtils.java */
/* loaded from: classes.dex */
public class b {
    public static final String TAG = "IntentUtils";
    public static final String bLT = "go_which_page";
    public static final String bLU = "home_page";
    public static final String bLV = "servant_page";
    public static final String bLW = "service_page";
    private static final String bLX = "com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher";
    static final String zA = "com.android.launcher3.intent.extra.shortcut.INGORE_LAUNCH_ANIMATION";
    private static final int zv = 13;

    public static void g(Context context, Intent intent) {
        try {
            context.startActivity(intent);
        } catch (ActivityNotFoundException | SecurityException e) {
            Toast.makeText(context, c.m.activity_not_found, 0).show();
            bgl.e(TAG, "startActivitySafely", e);
        } catch (Exception e2) {
            bgl.e(TAG, "startActivitySafely", e2);
        }
    }

    public static void a(Context context, Intent intent, Bundle bundle) {
        try {
            context.startActivity(intent, bundle);
        } catch (ActivityNotFoundException | SecurityException unused) {
            Toast.makeText(context, c.m.activity_not_found, 0).show();
        }
    }

    public static void h(@NonNull Context context, @NonNull Intent intent) {
        try {
            PendingIntent.getActivity(context, 0, intent, 134217728).send();
            bgl.d(TAG, "startActivityBackground intent=" + intent);
        } catch (PendingIntent.CanceledException e) {
            bgl.e(TAG, "startActivityBackground ", e);
            g(context, intent);
        }
    }

    public static void y(@NonNull Context context, @Nullable String str) {
        try {
            bgl.d(TAG, "startLauncherSafely...");
            Intent intent = new Intent("android.intent.action.MAIN");
            intent.setPackage(context.getPackageName());
            intent.addCategory("android.intent.category.HOME");
            intent.addFlags(CommonNetImpl.FLAG_AUTH);
            intent.addFlags(2097152);
            intent.putExtra(bLT, str);
            context.startActivity(intent);
        } catch (Exception e) {
            bgl.e(TAG, "startLauncherSafely start Launcher error msg=" + e.getMessage());
            try {
                Intent intent2 = new Intent("android.intent.action.MAIN");
                intent2.setClassName(context, "com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher");
                intent2.addFlags(CommonNetImpl.FLAG_AUTH);
                intent2.addFlags(2097152);
                intent2.putExtra(bLT, str);
                context.startActivity(intent2);
            } catch (Exception unused) {
                bgl.e(TAG, "startLauncherSafely start Launcher error twice msg=" + e.getMessage());
                bht.ad(context, "无法启动桌面！");
            }
        }
    }

    public static void cq(@NonNull Context context) {
        y(context, null);
    }

    public static void b(Activity activity, Intent intent, int i) {
        try {
            activity.startActivityForResult(intent, i);
        } catch (ActivityNotFoundException unused) {
            Toast.makeText(activity, c.m.activity_not_found, 0).show();
        } catch (SecurityException e) {
            Toast.makeText(activity, c.m.activity_not_found, 0).show();
            Log.e(TAG, "Launcher does not have the permission to launch " + intent + ". Make sure to create a MAIN intent-filter for the corresponding activity or use the exported attribute for this activity.", e);
        }
    }

    public static boolean a(Context context, View view, Rect rect, Intent intent) {
        ActivityOptions makeScaleUpAnimation;
        int i;
        int i2;
        int i3;
        int i4;
        intent.addFlags(CommonNetImpl.FLAG_AUTH);
        Activity activity = (Activity) context;
        try {
            Bundle bundle = null;
            if (!intent.hasExtra(zA)) {
                if (Build.VERSION.SDK_INT >= 23) {
                    int measuredWidth = view.getMeasuredWidth();
                    int measuredHeight = view.getMeasuredHeight();
                    if (rect != null) {
                        i3 = (measuredWidth - rect.width()) / 2;
                        i4 = (measuredHeight - rect.height()) / 2;
                        i = rect.width();
                        i2 = rect.height();
                    } else {
                        i = measuredWidth;
                        i2 = measuredHeight;
                        i3 = 0;
                        i4 = 0;
                    }
                    makeScaleUpAnimation = ActivityOptions.makeClipRevealAnimation(view, i3, i4, i, i2);
                } else if (Build.VERSION.SDK_INT >= 22) {
                    makeScaleUpAnimation = ActivityOptions.makeCustomAnimation(context, c.a.task_open_enter, c.a.no_anim);
                } else {
                    makeScaleUpAnimation = Build.VERSION.SDK_INT < 21 ? ActivityOptions.makeScaleUpAnimation(view, 0, 0, view.getMeasuredWidth(), view.getMeasuredHeight()) : null;
                }
                if (makeScaleUpAnimation != null) {
                    bundle = makeScaleUpAnimation.toBundle();
                }
            }
            StrictMode.VmPolicy vmPolicy = StrictMode.getVmPolicy();
            try {
                StrictMode.setVmPolicy(new StrictMode.VmPolicy.Builder().detectAll().penaltyLog().build());
                a(activity, intent, bundle);
                return true;
            } finally {
                StrictMode.setVmPolicy(vmPolicy);
            }
        } catch (SecurityException unused) {
            if (Build.VERSION.SDK_INT >= 23 && intent.getComponent() == null && "android.intent.action.CALL".equals(intent.getAction()) && activity.checkSelfPermission("android.permission.CALL_PHONE") != 0) {
                activity.requestPermissions(new String[]{"android.permission.CALL_PHONE"}, 13);
                return false;
            }
            Toast.makeText(context, c.m.activity_not_found, 0).show();
            return false;
        }
    }

    public static Intent b(ComponentName componentName) {
        return a(componentName, "android.intent.action.MAIN");
    }

    public static Intent a(ComponentName componentName, String str) {
        Intent intent = new Intent();
        if (str != null) {
            intent.setAction(str);
        }
        return intent.addCategory("android.intent.category.LAUNCHER").setComponent(componentName).setFlags(270532608);
    }

    public static void e(Context context, String str, String str2) {
        Intent z = z(context, str);
        if (z != null) {
            g(context, z);
            return;
        }
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setData(Uri.parse("market://search?q=" + str2));
        g(context, intent);
    }

    public static Intent z(Context context, String str) {
        String str2;
        String[] eF = eF(str);
        int length = eF.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                str2 = null;
                break;
            }
            String str3 = eF[i];
            str2 = str3 != null ? str3.trim() : null;
            if (bgp.S(context, str2)) {
                break;
            }
            i++;
        }
        if (str2 == null) {
            return null;
        }
        Intent intent = new Intent("android.intent.action.MAIN", (Uri) null);
        intent.addCategory("android.intent.category.LAUNCHER");
        intent.setPackage(str2);
        List<ResolveInfo> queryIntentActivities = context.getPackageManager().queryIntentActivities(intent, 0);
        if (queryIntentActivities.iterator().hasNext()) {
            ResolveInfo next = queryIntentActivities.iterator().next();
            Intent intent2 = new Intent("android.intent.action.MAIN");
            if (next != null) {
                String str4 = next.activityInfo.packageName;
                String str5 = next.activityInfo.name;
                intent2.addCategory("android.intent.category.LAUNCHER");
                ComponentName componentName = new ComponentName(str4, str5);
                intent2.setComponent(componentName);
                return b(componentName);
            }
        }
        return null;
    }

    public static String[] eF(String str) {
        if (str == null || str.equals("")) {
            return null;
        }
        return str.split(",");
    }

    public static ComponentName a(ResolveInfo resolveInfo) {
        if (resolveInfo.activityInfo != null) {
            return new ComponentName(resolveInfo.activityInfo.packageName, resolveInfo.activityInfo.name);
        }
        return new ComponentName(resolveInfo.serviceInfo.packageName, resolveInfo.serviceInfo.name);
    }

    public static List<ResolveInfo> A(Context context, String str) {
        PackageManager packageManager = context.getPackageManager();
        Intent intent = new Intent("android.intent.action.MAIN", (Uri) null);
        intent.addCategory("android.intent.category.LAUNCHER");
        intent.setPackage(str);
        List<ResolveInfo> queryIntentActivities = packageManager.queryIntentActivities(intent, 0);
        return queryIntentActivities != null ? queryIntentActivities : new ArrayList();
    }

    public static ResolveInfo b(List<ResolveInfo> list, ComponentName componentName) {
        String className = componentName.getClassName();
        for (ResolveInfo resolveInfo : list) {
            if (resolveInfo.activityInfo.name.equals(className)) {
                return resolveInfo;
            }
        }
        return null;
    }

    public static ResolveInfo a(Context context, @Nullable String str, @Nullable String str2, @Nullable Uri uri, @Nullable String str3) {
        Intent intent = new Intent();
        if (str2 != null) {
            intent.setAction(str2);
        }
        intent.addCategory("android.intent.category.DEFAULT");
        if (str != null) {
            intent.addCategory(str);
        }
        if (uri != null) {
            intent.setData(uri);
        }
        if (str3 != null) {
            intent.setType(str3);
        }
        List<ResolveInfo> queryIntentActivities = context.getPackageManager().queryIntentActivities(intent, 64);
        if (queryIntentActivities.isEmpty()) {
            return null;
        }
        return queryIntentActivities.get(0);
    }
}
