/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axj
 * 原始类名 : QuickMenuSettingFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.R;
import android.content.DialogInterface;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.v4.content.ContextCompat;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.providers.IQuickMenuProvider;
import def.PromptDialog;

/* compiled from: QuickMenuSettingFragment.java */
/* loaded from: classes3.dex */
public class QuickMenuSettingFragment extends PreferenceFragmentCompat {
    private static final String TAG = "QuickMenuSettingFragment";
    private bit cdL;
    private bit cdM;
    private biw cdN;
    private FrameLayout cdO;
    private View cdP;
    private IQuickMenuProvider cdQ;
    private bin cdR;
    private String[] cdS;
    private int[] cdT;

    @Override // def.bis, android.support.v4.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        eO(false);
        super.onViewCreated(view, bundle);
        this.cdO = new FrameLayout(this.mContext);
        this.cdO.setLayoutParams(new ViewGroup.LayoutParams(-1, bgt.dip2px(this.mContext, 400.0f)));
        if (bja.auY().avd()) {
            this.cdO.setBackgroundColor(0);
        } else {
            this.cdO.setBackgroundColor(getResources().getColor(b.f.quick_menu_preview_bg_color));
        }
        ce(this.cdO);
        this.cdQ = (IQuickMenuProvider) ec.k(IQuickMenuProvider.class);
        kB(afQ());
        afL();
    }

    @Override // def.bis
    protected void h(ViewGroup viewGroup) {
        super.h(viewGroup);
        viewGroup.setPadding(0, 0, 0, viewGroup.getPaddingBottom());
        this.cdS = new String[]{getString(b.m.settings_item_quick_menu_animation_velocity_0), getString(b.m.settings_item_quick_menu_animation_velocity_1), getString(b.m.settings_item_quick_menu_animation_velocity_2)};
        this.cdT = new int[]{0, 1, 2};
    }

    @Override // def.bis
    protected void abU() {
        this.cdL = bit.c(0, getString(b.m.settings_item_quick_menu_version), kC(afQ()));
        b(this.cdL);
        this.cdM = bit.c(0, getString(b.m.settings_item_quick_menu_animation_velocity), kD(afP()));
        this.cdM.setVisible(afR());
        b(this.cdM);
        this.cdN = bit.a(getString(b.m.settings_item_quick_menu_app_label), afS(), true, (Object) null);
        this.cdN.setVisible(afR());
        b(this.cdN);
        if (afR()) {
            afM();
        }
    }

    @Override // def.bis
    public boolean a(@NonNull View view, @NonNull bit bitVar, int i) {
        if (bitVar == this.cdL) {
            afK();
            return true;
        }
        if (bitVar == this.cdM) {
            afO();
            return true;
        }
        if (bitVar == this.cdN) {
            boolean z = !this.cdN.checked;
            this.cdN.setChecked(z);
            di(z);
            c(bitVar);
            if (this.cdQ != null) {
                this.cdQ.c(this.cdP, z);
            }
            return true;
        }
        return super.a(view, bitVar, i);
    }

    private void afK() {
        String[] strArr = {getString(b.m.settings_item_quick_menu_version_old), getString(b.m.settings_item_quick_menu_version_new)};
        boolean afR = afR();
        bfz.a nM = new PromptDialog.a(this.mContext).nM(b.m.settings_item_quick_menu_version);
        final int i = afR ? 1 : 0;
        nM.a(strArr, afR ? 1 : 0, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axj$FQ3cL7gpOdE0a9uND96bR9b2NT8
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                axj.this.b(i, dialogInterface, i2);
            }
        }).b(R.string.cancel, (DialogInterface.OnClickListener) null).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(int i, DialogInterface dialogInterface, int i2) {
        if (i == i2) {
            dialogInterface.dismiss();
            return;
        }
        int i3 = i2 == 0 ? 0 : 1;
        kF(i3);
        this.cdL.setSummary(kC(i3));
        this.cdN.setVisible(afR());
        this.cdM.setVisible(afR());
        c(this.cdL);
        c(this.cdN);
        c(this.cdM);
        dialogInterface.dismiss();
        kB(i3);
        if (afR()) {
            afM();
        } else {
            afN();
        }
    }

    private void afL() {
        this.cWY.addItemDecoration(new HeaderSpaceDecoration(getResources().getDimensionPixelOffset(b.g.preference_header_item_space)));
    }

    private void afM() {
        this.cdR = new DividerDecoration();
        this.cdR.setDivider(ContextCompat.getDrawable(getActivity(), b.h.preference_divider));
        this.cWY.addItemDecoration(this.cdR);
    }

    private void afN() {
        if (this.cdR != null) {
            this.cWY.removeItemDecoration(this.cdR);
        }
    }

    private void afO() {
        final String[] strArr = this.cdS;
        final int[] iArr = this.cdT;
        final int afP = afP();
        new PromptDialog.a(this.mContext).nM(b.m.settings_item_quick_menu_animation_velocity).a(strArr, afP, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axj$C4BUPGBGPdZgRZdRZBTqaS_JCFc
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                axj.this.a(afP, strArr, iArr, dialogInterface, i);
            }
        }).b(R.string.cancel, (DialogInterface.OnClickListener) null).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int i, String[] strArr, int[] iArr, DialogInterface dialogInterface, int i2) {
        if (i == i2 || i2 < 0 || i2 >= strArr.length) {
            return;
        }
        kE(iArr[i2]);
        this.cdM.setSummary(strArr[i2]);
        c(this.cdM);
        dialogInterface.dismiss();
    }

    private void kB(int i) {
        if (this.cdQ == null) {
            bgl.e(TAG, "changePreviewView: not has mQuickMenuProvider");
            return;
        }
        bhr.ix("changePreviewView");
        View i2 = this.cdQ.i(this.cdO, i);
        i2.setVisibility(0);
        this.cdO.removeAllViews();
        this.cdO.addView(i2);
        this.cdP = i2;
        bhr.end("changePreviewView");
    }

    private String kC(int i) {
        return getString(i == 0 ? b.m.settings_item_quick_menu_version_old : b.m.settings_item_quick_menu_version_new);
    }

    private String kD(int i) {
        for (int i2 = 0; i2 < this.cdT.length; i2++) {
            if (i == this.cdT[i2]) {
                return this.cdS[i2];
            }
        }
        return "";
    }

    private int afP() {
        return com.mimikko.common.utils.h.d(this.mContext, com.mimikko.common.settings.b.bLf, 0);
    }

    private void kE(int i) {
        com.mimikko.common.utils.h.e(this.mContext, com.mimikko.common.settings.b.bLf, i);
    }

    private int afQ() {
        return com.mimikko.common.utils.h.d(this.mContext, com.mimikko.common.settings.b.bLe, 1);
    }

    private void kF(int i) {
        com.mimikko.common.utils.h.e(this.mContext, com.mimikko.common.settings.b.bLe, i);
    }

    private boolean afR() {
        return afQ() == 1;
    }

    private boolean afS() {
        return com.mimikko.common.utils.h.a(this.mContext, com.mimikko.common.settings.b.bLj, true);
    }

    private void di(boolean z) {
        com.mimikko.common.utils.h.b(this.mContext, com.mimikko.common.settings.b.bLj, z);
    }
}
