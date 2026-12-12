/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axg
 * 原始类名 : LauncherLabFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.R;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.support.annotation.NonNull;
import android.support.v4.view.GravityCompat;
import android.text.TextUtils;
import android.view.View;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import def.PromptDialog;

/* compiled from: LauncherLabFragment.java */
/* loaded from: classes3.dex */
public class LauncherLabFragment extends PreferenceFragmentCompat {
    private static final String TAG = "LauncherLabFragment";
    public static final boolean cdc = true;
    public static final boolean cdd = true;
    public static final boolean cde = true;
    private biw cdf;
    private biw cdg;
    private boolean cdh = false;
    private Dialog mDialog;

    @Override // def.bis
    protected void afc() {
        super.afc();
    }

    @Override // def.bis
    protected void abU() {
        biw b = bit.b(0, getString(b.m.settings_title_lock_home_key), getString(b.m.settings_title_lock_home_key_desc));
        b.setChecked(com.mimikko.common.utils.h.a(this.mContext, com.mimikko.common.settings.b.bLa, false));
        b(b);
        this.cdf = bit.b(0, getString(b.m.settings_title_scroll_wallpaper), null);
        this.cdf.setChecked(com.mimikko.common.utils.h.a((Context) getActivity(), com.mimikko.common.settings.b.bKR, false));
        b(this.cdf);
        this.cdg = bit.b(0, getString(b.m.settings_title_adaptation_light_wallpaper), null);
        boolean a = com.mimikko.common.utils.h.a((Context) getActivity(), com.mimikko.common.settings.b.bKT, false);
        this.cdg.setChecked(a);
        b(this.cdg);
        this.cdh = a;
        bgl.d(TAG, "previousAdaptationLightWallpaperState is " + this.cdh);
    }

    @Override // def.bis
    public boolean a(@NonNull View view, @NonNull bit bitVar, int i) {
        if (TextUtils.equals(bitVar.title, getString(b.m.settings_title_lock_home_key))) {
            final biw biwVar = (biw) bitVar;
            if (!biwVar.checked) {
                this.mDialog = new PromptDialog.a(this.mContext).l("开启须知").nO(b.m.text_open_lock_home_key_tip).nP(GravityCompat.START).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axg$VzGa5yCTonXtqNbcd3zXI621Pcc
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i2) {
                        axg.this.a(biwVar, dialogInterface, i2);
                    }
                }).b(R.string.cancel, (DialogInterface.OnClickListener) null).atN();
            } else {
                biwVar.setChecked(false);
                a(biwVar);
            }
            return true;
        }
        if (this.cdf != null && this.cdf == bitVar) {
            boolean z = !this.cdf.checked;
            com.mimikko.common.utils.h.b(this.mContext, com.mimikko.common.settings.b.bKR, z);
            this.cdf.j(view, z);
            com.mimikko.common.settings.a.a(this.mContext.getContentResolver(), com.mimikko.common.settings.a.bKz);
            return true;
        }
        if (this.cdg != null && this.cdg == bitVar) {
            boolean z2 = !this.cdg.checked;
            com.mimikko.common.utils.h.b(getActivity(), com.mimikko.common.settings.b.bKT, z2);
            this.cdg.j(view, z2);
        }
        return super.a(view, bitVar, i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(biw biwVar, DialogInterface dialogInterface, int i) {
        biwVar.setChecked(!biwVar.checked);
        a(biwVar);
    }

    protected void dismissDialog() {
        if (this.mDialog != null) {
            this.mDialog.dismiss();
            this.mDialog = null;
        }
    }

    private void a(biw biwVar) {
        c(biwVar);
        com.mimikko.common.utils.h.b(this.mContext, com.mimikko.common.settings.b.bLa, biwVar.checked);
    }

    @Override // android.support.v4.app.Fragment
    public void onDestroy() {
        dismissDialog();
        super.onDestroy();
    }
}
