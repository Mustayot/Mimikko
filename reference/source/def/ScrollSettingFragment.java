/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axk
 * 原始类名 : ScrollSettingFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.DialogInterface;
import android.content.res.Resources;
import android.support.annotation.NonNull;
import android.util.SparseArray;
import android.view.View;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import def.PromptDialog;
import java.util.ArrayList;
import java.util.List;

/* compiled from: ScrollSettingFragment.java */
/* loaded from: classes3.dex */
public class ScrollSettingFragment extends PreferenceFragmentCompat {
    private biw cdU;
    private SparseArray<String> cdV;
    private int cdW;
    private bip cdu;

    @Override // def.bis
    protected void afc() {
        eN(false);
        Resources resources = getResources();
        int[] intArray = resources.getIntArray(b.c.transition_effect_values);
        String[] stringArray = resources.getStringArray(b.c.transition_effect_entries);
        this.cdV = new SparseArray<>(intArray.length);
        for (int i = 0; i < intArray.length; i++) {
            this.cdV.put(intArray[i], stringArray[i]);
        }
        this.cdW = com.mimikko.common.utils.h.d(getActivity(), com.mimikko.common.settings.b.bKO, intArray[0]);
    }

    @Override // def.bis
    protected void abU() {
        this.cdu = bit.a(b.h.ic_menu_transition_effect_20dp, getString(b.m.text_scroll_setting_effect), getString(b.m.text_scroll_setting_effect_desc), this.cdV.get(this.cdW));
        b(this.cdu);
        boolean a = com.mimikko.common.utils.h.a((Context) getActivity(), com.mimikko.common.settings.b.bKP, false);
        this.cdU = bit.b(b.h.ic_menu_transition_servant_effect, getString(b.m.settings_transition_servant_effect), getString(b.m.settings_transition_servant_effect_desc));
        this.cdU.setChecked(a);
        b(this.cdU);
    }

    @Override // def.bis
    public boolean a(@NonNull View view, @NonNull bit bitVar, int i) {
        if (this.cdu != null && bitVar == this.cdu) {
            afT();
        } else if (this.cdU != null && bitVar == this.cdU) {
            boolean z = !this.cdU.checked;
            com.mimikko.common.utils.h.b(getActivity(), com.mimikko.common.settings.b.bKP, z);
            this.cdU.j(view, z);
            return true;
        }
        return super.a(view, bitVar, i);
    }

    private void afT() {
        final int indexOfKey = this.cdV.indexOfKey(this.cdW);
        final ArrayList arrayList = new ArrayList();
        for (int i = 0; i < this.cdV.size(); i++) {
            arrayList.add(this.cdV.valueAt(i));
        }
        new PromptDialog.a(getActivity()).nM(b.m.settings_transition_effect_dialog_title).a(arrayList, indexOfKey, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axk$Rc2uhiAfTL71p6LsfeUQloKwZX8
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                axk.this.a(indexOfKey, arrayList, dialogInterface, i2);
            }
        }).b(b.m.cancel, (DialogInterface.OnClickListener) null).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int i, List list, DialogInterface dialogInterface, int i2) {
        if (i2 == i || i2 < 0 || i2 > list.size()) {
            return;
        }
        int keyAt = this.cdV.keyAt(i2);
        com.mimikko.common.utils.h.e(getActivity(), com.mimikko.common.settings.b.bKO, keyAt);
        this.cdW = keyAt;
        this.cdu.setValue(this.cdV.get(keyAt));
        c(this.cdu);
        dialogInterface.dismiss();
    }
}
