/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avy
 * 原始类名 : VivoResolverUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.util.Log;
import com.mimikko.mimikkoui.desktopresolver.d;
import com.tencent.sonic.sdk.SonicSession;
import java.util.ArrayList;

/* compiled from: VivoResolverUtil.java */
/* loaded from: classes3.dex */
public class VivoResolverUtil {
    public static avi bUO;

    public static void du(Context context) {
        Intent intent = new Intent("com.iqoo.secure.DEFAULTAPPSETTING");
        intent.addCategory("android.intent.category.DEFAULT");
        context.startActivity(intent);
    }

    public static boolean dv(Context context) {
        Log.e("HongLi", "isVivoOpenDskSwitch()");
        if (abJ()) {
            if (avr.Jw) {
                Log.e("HongLi", "LauncherApplication.sIsShow19 = true");
                avq.dc(context.getApplicationContext());
            }
            String dh = avq.dh(context);
            Log.e("HongLi", "currentHome = " + dh);
            if (!"android".equals(dh)) {
                Log.e("HongLi", "!\"android\".equals(currentHome) = true");
                Log.e("HongLi", "isVivoOpenDskSwitch() = true");
                return true;
            }
        }
        Log.e("HongLi", "isVivoOpenDskSwitch() = false");
        return false;
    }

    private static boolean abJ() {
        if (!abo() || Build.VERSION.SDK_INT < 21) {
            return false;
        }
        Log.e("HongLi", "isVivoMobileForOpenDskSwitch ()");
        return true;
    }

    private static boolean abo() {
        if (!"vivo".equals(Build.BRAND.toLowerCase())) {
            return false;
        }
        Log.e("HongLi", "isSpecialVivo()");
        return true;
    }

    public static final void o(Activity activity) {
        Log.e("HongLi", "guideOpenDskSwitchForVivo()");
        try {
            if (bUO != null) {
                Log.e("HongLi", "sVivoOpenDskSwitchToast != null");
                bUO.release();
                bUO = null;
            }
            Intent intent = new Intent();
            intent.setAction("android.settings.SETTINGS.SUB_SETTINGS");
            intent.putExtra(SonicSession.WEB_RESPONSE_EXTRA, "fragment:com.vivo.settings.DesktopUsageRightsFragment");
            activity.startActivityForResult(intent, avd.bTW);
            Log.e("HongLi", "Send Intent with Launcher.RESULT_DEFAULT_LAUNCHER_DESK_VIVO_SWITCH");
            ArrayList<avg> arrayList = new ArrayList<>();
            arrayList.add(new DefDskGuideItem(d.b.mimikkoui_resolver_guide_step_first, d.e.set_defdsk_vivo_dsk_switch_step1));
            arrayList.add(new DefDskGuideItem(d.b.mimikkoui_resolver_guide_step_second, d.e.set_defdsk_vivo_dsk_switch_step2));
            arrayList.add(new DefDskGuideItem(d.b.mimikkoui_resolver_guide_step_third, d.e.set_defdsk_vivo_dsk_switch_step3));
            avh avhVar = new GuideViewBuilder(activity);
            avhVar.s(arrayList);
            bUO = new GuideWindow(activity, avhVar.aaz());
            bUO.show();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static boolean abK() {
        if (!abo() || Build.VERSION.SDK_INT < 21) {
            return false;
        }
        Log.e("HongLi", "needToastGuideVivo() =  true");
        return true;
    }

    public static void abL() {
        Log.e("HongLi", "cancelOpenDskSwitchForVivoGuideToast()");
        if (bUO != null) {
            bUO.release();
            bUO = null;
        }
    }
}
