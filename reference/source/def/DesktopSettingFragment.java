/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axd
 * 原始类名 : DesktopSettingFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.support.annotation.NonNull;
import android.util.SparseArray;
import android.view.View;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import def.PromptDialog;
import def.SeekBarPreferenceItem;
import java.util.List;

/* compiled from: DesktopSettingFragment.java */
/* loaded from: classes3.dex */
public class DesktopSettingFragment extends PreferenceFragmentCompat implements SeekBarPreferenceItem.a {
    private static final int ccE = 75;
    private static final int ccF = 125;
    private int ccA;
    private int ccB;
    private int ccC;
    private int ccD;
    private SparseArray<String> ccG;
    private int ccH;
    private bip ccx;
    private biv ccy;
    private biv ccz;

    @Override // def.bis
    protected void afc() {
        eN(false);
        afd();
    }

    @Override // android.support.v4.app.Fragment
    public void onPause() {
        super.onPause();
        if (this.ccA == this.ccC && this.ccB == this.ccD) {
            return;
        }
        SharedPreferences.Editor edit = com.mimikko.common.utils.h.cv(getContext()).edit();
        edit.putInt(com.mimikko.common.settings.b.bKY, this.ccC);
        edit.putInt(com.mimikko.common.settings.b.bKZ, this.ccD);
        edit.apply();
        aff();
    }

    @Override // def.bis
    protected void abU() {
        SharedPreferences cv = com.mimikko.common.utils.h.cv(getContext());
        if (cv != null) {
            int i = cv.getInt(com.mimikko.common.settings.b.bKY, 100);
            this.ccA = i;
            this.ccC = i;
            int i2 = cv.getInt(com.mimikko.common.settings.b.bKZ, 100);
            this.ccB = i2;
            this.ccD = i2;
        }
        this.ccx = bit.a(b.h.ic_menu_desktop_settings_20dp, getString(b.m.settings_title_grid_size), getString(b.m.settings_title_grid_size_desc), this.ccG.get(this.ccH));
        b(this.ccx);
        this.ccy = bit.a(0, getString(b.m.drawer_app_icon_scale), this.ccA, 75, ccF, this);
        c(this.ccy);
        b(this.ccy);
        this.ccz = bit.a(0, getString(b.m.drawer_app_icon_text_scale), this.ccB, 75, ccF, this);
        c(this.ccz);
        b(this.ccz);
    }

    private void afd() {
        Resources resources = getResources();
        int[] intArray = resources.getIntArray(b.c.grid_size_values);
        String[] stringArray = resources.getStringArray(b.c.grid_size_entries);
        this.ccG = new SparseArray<>(intArray.length);
        for (int i = 0; i < intArray.length; i++) {
            this.ccG.put(intArray[i], stringArray[i]);
        }
        this.ccH = com.mimikko.common.utils.h.d(getActivity(), com.mimikko.common.settings.b.bKW, 2);
        if (bhk.gq(this.mContext)) {
            return;
        }
        for (int i2 : resources.getIntArray(b.c.large_grid_size_values)) {
            this.ccG.remove(i2);
        }
    }

    @Override // def.bis
    public boolean a(@NonNull View view, @NonNull bit bitVar, int i) {
        if (bitVar != this.ccx) {
            return false;
        }
        afe();
        return true;
    }

    private void afe() {
        List<String> ve = ib.af(0, this.ccG.size()).j(new Function() { // from class: def.-$$Lambda$axd$lO9KUKwAyXXn2B58IPzI3cnPStQ
            @Override // def.is
            public final Object apply(Object obj) {
                String n;
                n = axd.this.n((Integer) obj);
                return n;
            }
        }).ve();
        final int indexOfKey = this.ccG.indexOfKey(com.mimikko.common.utils.h.d(getActivity(), com.mimikko.common.settings.b.bKW, 2));
        new PromptDialog.a(getContext()).nM(b.m.settings_title_grid_size).a(ve, indexOfKey, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axd$I3YUL3wEeFnCY99jIsfhk-cyt-E
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                axd.this.a(indexOfKey, dialogInterface, i);
            }
        }).b(b.m.cancel, (DialogInterface.OnClickListener) null).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ String n(Integer num) {
        return this.ccG.valueAt(num.intValue());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int i, DialogInterface dialogInterface, int i2) {
        if (i2 == i || i2 < 0) {
            return;
        }
        int keyAt = this.ccG.keyAt(i2);
        com.mimikko.common.utils.h.e(getActivity(), com.mimikko.common.settings.b.bKW, keyAt);
        this.ccx.setValue(this.ccG.get(keyAt));
        c(this.ccx);
        dialogInterface.dismiss();
        aff();
    }

    private void aff() {
        com.mimikko.common.settings.a.a(this.mContext.getContentResolver(), com.mimikko.common.settings.a.bKA);
    }

    @Override // def.biv.a
    public void a(@NonNull biv bivVar) {
        if (bivVar == this.ccy) {
            this.ccC = bivVar.getProgress();
        } else if (bivVar == this.ccz) {
            this.ccD = bivVar.getProgress();
        }
        c(bivVar);
    }

    private void c(biv bivVar) {
        bivVar.summary = bivVar.getProgress() + "%";
    }
}
