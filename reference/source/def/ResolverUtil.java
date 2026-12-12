/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avq
 * 原始类名 : ResolverUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import com.mimikko.mimikkoui.desktopresolver.ResolverEmuiActivity;
import com.umeng.socialize.net.dplus.CommonNetImpl;

/* compiled from: ResolverUtil.java */
/* loaded from: classes3.dex */
public class ResolverUtil {
    public static final String TAG = "ResolverUtil";
    public static final String bUA = "com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher";
    private static final String[] bUB = {"V3.0", "V3.1", "V3.2", "V5.0", "V5.1", "V5.2"};
    private static final String[] bUC = {"Funtouch OS_4.5"};

    public static void a(Context context, com.mimikko.mimikkoui.desktopresolver.c cVar) {
        bgl.i(TAG, "setDefaultHome start");
        if (df(context)) {
            cVar.onSetDeskHomeEnd(false);
            bgl.i(TAG, "setDefaultHome current phone can not set default desktop,than do especially action.");
        } else {
            n((Activity) context);
            cVar.onSetDeskHomeEnd(true);
        }
    }

    public static void n(Activity activity) {
        if (avy.dv(activity)) {
            bgl.d(TAG, "guideOpenDskSwitchForVivo()");
            avy.o(activity);
            return;
        }
        if (dd(activity)) {
            return;
        }
        bgl.i(TAG, "hasDefaultLauncher() && !ismimikkouiCurrentDefault()");
        if (avp.eD()) {
            bgl.i(TAG, "startMiuiHomeResolver()");
            avv.ds(activity);
        } else if (avp.abc()) {
            bgl.i(TAG, "startEmuiHomeResolver()");
            avv.dr(activity);
        } else {
            cZ(activity);
        }
    }

    public static void cZ(Context context) {
        bgl.i(TAG, "in setDefaultLauncher");
        if (avr.Jy) {
            bgl.d(TAG, "LauncherApplication.sIsShow16");
            if (avp.aaO()) {
                avy.du(context);
                avu.dk(context);
                return;
            }
            if (avp.abs()) {
                avn.cF(context);
                avu.dk(context);
                return;
            }
            if (avp.abx()) {
                avn.cG(context);
                avu.dn(context);
                return;
            }
            if (avp.aaP()) {
                avn.cG(context);
                avu.m304do(context);
                return;
            }
            if (avp.abh() || avp.abo() || avp.aaN()) {
                Log.e(TAG, "isSpecialMiui() || isSpecialVivo() || is360Moto()");
                da(context);
                return;
            }
            if (avp.abl()) {
                avv.dt(context);
                avz.dw(context.getApplicationContext()).jU(4);
                return;
            }
            if (avp.abw()) {
                avv.dt(context);
                if (Build.VERSION.SDK_INT < 23) {
                    avu.p(context, ResolverEmuiActivity.d);
                    return;
                } else {
                    avu.dk(context);
                    return;
                }
            }
            if (avp.aaW()) {
                avn.cH(context);
                return;
            }
            if (avp.abb()) {
                avn.cI(context);
                return;
            }
            if (avp.abB()) {
                boolean cJ = avp.cJ(context);
                boolean abg = avp.abg();
                if (!cJ || abg) {
                    dc(context);
                }
                if (abg) {
                    db(context);
                    if (avp.cT(context) || avp.abf() || avp.abv()) {
                        avz.dw(context.getApplicationContext()).jU(-1);
                    }
                } else {
                    g(context, true);
                    avz.dw(context.getApplicationContext()).jU(2);
                }
                da(context);
                return;
            }
            da(context);
            g(context, true);
            return;
        }
        da(context);
        g(context, true);
    }

    public static boolean da(Context context) {
        try {
            Intent intent = new Intent();
            intent.setAction("android.intent.action.MAIN");
            intent.addCategory("android.intent.category.HOME");
            intent.setFlags(CommonNetImpl.FLAG_AUTH);
            intent.setComponent(new ComponentName("android", "com.android.internal.app.ResolverActivity"));
            context.startActivity(intent);
            return true;
        } catch (Exception unused) {
            bgl.d(TAG, "startDefaultHomeResolver error");
            return false;
        }
    }

    public static void db(Context context) {
        try {
            Intent intent = new Intent("android.intent.action.MAIN");
            intent.addFlags(1073741824);
            intent.addCategory("android.intent.category.HOME");
            if (avp.abh() || avp.abc() || avp.cR(context) || avp.cV(context) || avp.abf() || avp.cS(context) || avp.aby()) {
                intent.setComponent(new ComponentName("android", "com.android.internal.app.ResolverActivity"));
            }
            context.startActivity(intent);
        } catch (Exception e) {
            bgl.e(TAG, "startSystemHomeResolver", e);
        }
    }

    public static void g(Context context, boolean z) {
        SharedPreferences.Editor edit = context.getSharedPreferences("com.mimikkoui.action.resolver.preferences", 0).edit();
        edit.putBoolean("resolvershowwindow", z);
        edit.commit();
    }

    public static void dc(Context context) {
        try {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("android.intent.action.MAIN");
            intentFilter.addCategory("android.intent.category.HOME");
            intentFilter.addCategory("android.intent.category.DEFAULT");
            Intent intent = new Intent("android.intent.action.MAIN");
            intent.addCategory("android.intent.category.HOME");
            intent.setComponent(new ComponentName(context.getPackageName(), bUA));
            Class<?> cls = Class.forName("android.app.AppGlobals");
            Class.forName("android.content.pm.IPackageManager").getMethod("setLastChosenActivity", Intent.class, String.class, Integer.TYPE, IntentFilter.class, Integer.TYPE, ComponentName.class).invoke(cls.getMethod("getPackageManager", new Class[0]).invoke(cls, (Object[]) null), intent, intent.resolveTypeIfNeeded(context.getContentResolver()), 65536, intentFilter, 1081344, intent.getComponent());
        } catch (Exception e) {
            bgl.e(TAG, "setLastChosenActivity", e);
        }
    }

    public static boolean dd(Context context) {
        bgl.i(TAG, "in openHomeSettingsSuccess");
        if (!avr.Jv) {
            return false;
        }
        if (!avo.bUx && !avp.aba() && !avp.cT(context) && !avp.cV(context) && !avp.abC() && !avp.abq() && !avp.aby()) {
            return false;
        }
        bgl.i(TAG, "LauncherApplication.sIsXiaoMi || isSamsungManu() || isSpecialOppoOS() || isSpecialVivoOS() || isLollipopEnterSettingHome() || isSpecialYunosFlyme() || isZUK()");
        Intent intent = new Intent("android.intent.action.MAIN");
        intent.addFlags(1073741824);
        intent.setAction("android.settings.HOME_SETTINGS");
        intent.setClassName("com.android.settings", "com.android.settings.Settings$HomeSettingsActivity");
        if (context.getPackageManager().queryIntentActivities(intent, 65536).size() > 0) {
            if (!avp.aaX()) {
                bgl.i(TAG, "!isOppoR9sSystem() = true");
                context.startActivity(intent);
            } else {
                bgl.i(TAG, "isOppoR9sSystem() = true");
                ((Activity) context).startActivityForResult(intent, avd.bTV);
            }
            if (avp.cQ(context)) {
                bgl.i(TAG, "openHomeSettingsSuccess():isColorOS300()");
                return true;
            }
            if (avp.cT(context) && !avp.abk()) {
                bgl.i(TAG, "isSpecialOppoOS() && !isSpecialOppoColor3OS()");
                avu.p(context, ResolverEmuiActivity.f);
                return true;
            }
            if (avp.abq()) {
                bgl.i(TAG, "ResolverUtil.isSpecialYunosFlyme()");
                avu.p(context, ResolverEmuiActivity.g);
                return true;
            }
            if (avp.abA()) {
                bgl.i(TAG, "isMIUI8System()");
                avu.p(context, ResolverEmuiActivity.i);
                return true;
            }
            if (avy.abK()) {
                avu.dn(context);
                return true;
            }
            avu.p(context, ResolverEmuiActivity.e);
            return true;
        }
        bgl.i(TAG, "SD_HomeScreen_OpenFail_CX");
        return false;
    }

    public static final void b(Activity activity, boolean z) {
        int i = Build.VERSION.SDK_INT;
        Intent intent = new Intent();
        if (i < 9) {
            return;
        }
        try {
            intent.setAction("android.settings.APPLICATION_DETAILS_SETTINGS");
            intent.setData(Uri.fromParts("package", dh(activity), null));
        } catch (Exception e) {
            e.printStackTrace();
        }
        activity.startActivityForResult(intent, i);
        avu.dp(activity);
    }

    public static boolean de(Context context) {
        return D(context, dh(context));
    }

    public static boolean D(Context context, String str) {
        try {
            ApplicationInfo applicationInfo = context.getPackageManager().getApplicationInfo(str, 0);
            if ((applicationInfo.flags & 1) != 0) {
                return (applicationInfo.flags & CommonNetImpl.FLAG_SHARE_JUMP) == 0;
            }
            return false;
        } catch (PackageManager.NameNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }

    public static boolean df(Context context) {
        if (avp.eC() && avr.Jp) {
            bgl.d(TAG, "isNotCanSetDefPhone isHuawei and sdk is OREO_MR1");
            return true;
        }
        String cN = avp.cN(context);
        if (!TextUtils.isEmpty(cN)) {
            bgl.d(TAG, "isNotCanSetDefPhone colorOsVersion = " + cN);
            for (String str : bUB) {
                if (cN.startsWith(str)) {
                    bgl.i(TAG, "isNotCanSetDefPhone is true");
                    return true;
                }
            }
            bgl.i(TAG, "isNotCanSetDefPhone is false");
            return false;
        }
        String cO = avp.cO(context);
        if (!TextUtils.isEmpty(cO)) {
            bgl.d(TAG, "isNotCanSetDefPhone vivoOsVersion = " + cO);
            for (String str2 : bUC) {
                if (cO.startsWith(str2)) {
                    bgl.i(TAG, "isNotCanSetDefPhone is true");
                    return true;
                }
            }
            bgl.i(TAG, "isNotCanSetDefPhone is false");
            return false;
        }
        if (!Build.DISPLAY.contains("Flyme") && awa.abN()) {
            String[] strArr = {"3.1.0", "3.0.1", "3.0.3", xb.VERSION_NAME, com.makeramen.roundedimageview.a.VERSION_NAME, "3.2.0"};
            String abO = awa.abO();
            for (String str3 : strArr) {
                if (str3.equals(abO)) {
                    bgl.d(TAG, "isNotCanSetDefPhone yunOsVersion=" + abO);
                    return true;
                }
            }
        }
        bgl.i(TAG, "isNotCanSetDefPhone false");
        return false;
    }

    public static boolean cD(Context context) {
        String dh = dh(context);
        return !TextUtils.isEmpty(dh) && dh.equals(getPackageName(context));
    }

    public static boolean dg(Context context) {
        String dh = dh(context);
        bgl.i(TAG, "hasDefaultLauncher currentHomePackage = " + dh);
        if (dh != null && dh.contains(".")) {
            bgl.i(TAG, "hasDefaultLauncher() = true");
            return true;
        }
        bgl.i(TAG, "hasDefaultLauncher() = false");
        return false;
    }

    public static String dh(Context context) {
        Intent intent = new Intent("android.intent.action.MAIN");
        intent.addCategory("android.intent.category.HOME");
        ResolveInfo resolveActivity = context.getPackageManager().resolveActivity(intent, 65536);
        return (resolveActivity == null || resolveActivity.activityInfo == null) ? "" : resolveActivity.activityInfo.packageName.equals("android") ? "android" : resolveActivity.activityInfo.packageName;
    }

    public static String getPackageName(Context context) {
        try {
            return context.getPackageManager().getPackageInfo(context.getPackageName(), 0).packageName;
        } catch (PackageManager.NameNotFoundException e) {
            e.printStackTrace();
            return "";
        }
    }
}
