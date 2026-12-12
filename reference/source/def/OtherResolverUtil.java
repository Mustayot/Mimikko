/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avn
 * 原始类名 : OtherResolverUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import com.mimikko.mimikkoui.desktopresolver.d;
import com.umeng.socialize.net.dplus.CommonNetImpl;

/* compiled from: OtherResolverUtil.java */
/* loaded from: classes3.dex */
public class OtherResolverUtil {
    public static void cF(Context context) {
        Intent intent = new Intent("android.settings.MANAGE_APPLICATIONS_SETTINGS");
        intent.addCategory("android.intent.category.DEFAULT");
        context.startActivity(intent);
    }

    public static void cG(Context context) {
        Intent intent = new Intent("android.settings.HOME_SETTINGS");
        intent.addCategory("android.intent.category.DEFAULT");
        context.startActivity(intent);
    }

    public static void cH(Context context) {
        Intent intent = new Intent();
        intent.setFlags(CommonNetImpl.FLAG_AUTH);
        intent.setAction("android.settings.MANAGE_APPLICATIONS_SETTINGS");
        context.startActivity(intent);
        avu.dl(context);
    }

    public static void cI(Context context) {
        IntentFilter intentFilter = new IntentFilter("android.intent.action.MAIN");
        intentFilter.addCategory("android.intent.category.HOME");
        intentFilter.addCategory("android.intent.category.DEFAULT");
        intentFilter.addAction(ave.bTX);
        Intent intent = new Intent();
        intent.setClassName("com.android.settings", "com.android.settings.applications.PreferredActivityChooser");
        intent.putExtra("filter", intentFilter);
        intent.putExtra("title", context.getResources().getString(d.e.select) + " " + context.getResources().getString(d.e.mimikko_default_set_select_imimikkoui));
        intent.putExtra("position", 0);
        context.startActivity(intent);
        avu.dm(context);
    }
}
