/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azr
 * 原始类名 : ThemeModel
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.UiThread;
import def.ThemeUpdateManager;

/* compiled from: ThemeModel.java */
/* loaded from: classes3.dex */
public class ThemeModel implements ThemeUpdateManager.a {
    private static final String TAG = "ThemeModel";
    private bfa cdx = new ThemeInfo();

    static {
        bfn.a(new R());
    }

    public void eE(Context context) {
        bfn.i(TAG, "start");
        azs.clearAll();
        bfa c = bfc.atp().c(context, this.cdx);
        bfa bfaVar = (bfa) c.clone();
        if (!bfl.aty().b(context, c)) {
            eF(context);
        }
        if (bfaVar.versionCode != c.versionCode || bfc.atp().fO(context)) {
            com.android.launcher3.ad.T(context).iB();
        }
    }

    private boolean amy() {
        com.android.launcher3.ad kv = com.android.launcher3.ad.kv();
        if (kv == null) {
            return false;
        }
        Context context = kv.getContext();
        bfa c = bfc.atp().c(context, this.cdx);
        if (!bfl.aty().b(context, c)) {
            eF(context);
            bfn.e(TAG, "appTheme notifyThemeChanged error info=" + c);
            return false;
        }
        bfc.atp().d(context, c);
        kv.iB();
        azs.amE();
        bfl.aty().E(context, 0);
        return true;
    }

    public bfa eF(Context context) {
        bfa bfaVar = new ThemeInfo();
        bfaVar.themeType = 0;
        bfaVar.name = "无";
        this.cdx = bfaVar;
        bfc.atp().d(context, bfaVar);
        return bfaVar;
    }

    @Nullable
    public String amz() {
        if (this.cdx != null) {
            return this.cdx.packageName;
        }
        return null;
    }

    public int amA() {
        if (this.cdx != null) {
            return this.cdx.versionCode;
        }
        return 0;
    }

    @Override // def.bfc.a
    public void amB() {
        amy();
    }

    @Override // def.bfc.a
    public void amC() {
        azs.amF();
    }

    @UiThread
    public void a(@NonNull Activity activity, bfg bfgVar) {
        int T = this.cdx.packageName != null ? bgp.T(activity, this.cdx.packageName) : 0;
        this.cdx.versionCode = T;
        bfn.d(TAG, "updateThemePack mThemeInfo=" + this.cdx);
        new ThemeApplyEvent().hX(this.cdx.name).nI(this.cdx.themeType).hV(this.cdx.packageName).nJ(T).a(bfgVar).ab(activity);
    }

    /* compiled from: ThemeModel.java */
    static class R implements IThemeLog {
        a() {
        }

        @Override // def.bev
        public void d(String str, String str2) {
            bjm.d(str, str2);
        }

        @Override // def.bev
        public void i(String str, String str2) {
            bjm.i(str, str2);
        }

        @Override // def.bev
        public void w(String str, String str2) {
            bjm.w(str, str2);
        }

        @Override // def.bev
        public void e(String str, String str2) {
            bjm.e(str, str2);
        }

        @Override // def.bev
        public void e(String str, String str2, Throwable th) {
            bjm.e(str + "" + str2, th);
        }
    }
}
