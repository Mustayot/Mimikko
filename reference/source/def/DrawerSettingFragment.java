/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axf
 * 原始类名 : DrawerSettingFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.DialogInterface;
import android.support.annotation.NonNull;
import android.view.View;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import def.PromptDialog;
import java.util.Arrays;
import java.util.List;

/* compiled from: DrawerSettingFragment.java */
/* loaded from: classes3.dex */
public class DrawerSettingFragment extends PreferenceFragmentCompat {
    private List<String> cda = Arrays.asList("3", "4", "5");
    private bit cdb;

    @Override // def.bis
    protected void afc() {
    }

    @Override // def.bis
    protected void abU() {
        this.cdb = bit.c(0, getString(b.m.drawer_list_change_row_per_page), com.mimikko.mimikkoui.feature_launcher_settings.utils.b.agf().agg());
        b(this.cdb);
    }

    @Override // def.bis
    public boolean a(@NonNull View view, @NonNull bit bitVar, int i) {
        if (bitVar.title.equals(getString(b.m.drawer_list_change_row_per_page))) {
            fG(bitVar.summary);
            return true;
        }
        return super.a(view, bitVar, i);
    }

    private int x(String str, int i) {
        try {
            return Integer.parseInt(str);
        } catch (Exception unused) {
            return i;
        }
    }

    private void fG(final String str) {
        new PromptDialog.a(getContext()).nM(b.m.settings_title_dialog_grid).a(this.cda, x(str, this.cda.size()) - this.cda.size(), new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axf$nRdNxJ5ep93rBdFeEC8hMJAYlHM
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                axf.this.a(str, dialogInterface, i);
            }
        }).b(b.m.cancel, (DialogInterface.OnClickListener) null).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(String str, DialogInterface dialogInterface, int i) {
        if (str.equals(this.cda.get(i))) {
            return;
        }
        this.cdb.setSummary(this.cda.get(i));
        c(this.cdb);
        try {
            com.mimikko.mimikkoui.feature_launcher_settings.utils.b.agf().kI(Integer.parseInt(this.cda.get(i)));
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }
        dialogInterface.dismiss();
    }
}
