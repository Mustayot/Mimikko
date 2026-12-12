/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axh
 * 原始类名 : LauncherSettingFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.R;
import android.app.Dialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.ServiceConnection;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.StringRes;
import android.support.v4.app.NotificationManagerCompat;
import android.support.v4.view.GravityCompat;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.widget.ImageView;
import android.widget.TextView;
import com.mimikko.common.config.enums.Docks;
import com.mimikko.mimikkoui.feature_launcher_settings.adapters.b;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.feature_launcher_settings.beans.Dock;
import com.mimikko.mimikkoui.providers.IEyeShieldProvider;
import com.mimikko.mimikkoui.providers.IFloatBallProvider;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.PromptDialog;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: LauncherSettingFragment.java */
/* loaded from: classes3.dex */
public class LauncherSettingFragment extends PreferenceFragmentCompat implements ThemeApplyListener {
    private static final String TAG = "LauncherSettingFragment";
    private static final String cdi = "/launcher_settings/about";
    private static final String cdj = "版本 ";
    public static final boolean cdk = true;
    public static final boolean cdl = true;
    public static final boolean cdm = true;
    public static final boolean cdn = true;
    public static final boolean cdo;
    public static final int cdp = 200;
    private ViewGroup cdA;
    private View cdB;
    private View cdC;
    private bip cdq;
    private bip cdr;
    private bip cds;
    private bip cdt;
    private bip cdu;
    private bip cdv;
    private axi cdw;
    private bfa cdx;
    private Docks cdy;
    private Dock cdz;
    private Dialog mDialog;
    List<Dock> cav = new ArrayList();
    private com.mimikko.mimikkoui.desktopresolver.c mIDefaultHomeCallBack = new com.mimikko.mimikkoui.desktopresolver.c() { // from class: def.-$$Lambda$axh$nTpHTncbv0ae7AxUAoNec9Fwrhg
        @Override // com.mimikko.mimikkoui.desktopresolver.c
        public final void onSetDeskHomeEnd(boolean z) {
            axh.this.dh(z);
        }
    };

    static {
        cdo = Build.VERSION.SDK_INT >= 23;
    }

    @Override // android.support.v4.app.Fragment
    public void onResume() {
        super.onResume();
        this.cdw.onResume();
        afw();
        afx();
    }

    @Override // def.bis
    protected void afc() {
        this.cdw = new LauncherSettingPresenter(this);
        setThemeColor(bja.auY().getSkinThemeColor());
        this.cdx = bfc.atp().c(this.mContext, null);
        this.cdy = Docks.from(com.mimikko.mimikkoui.feature_launcher_settings.utils.b.agf().dL(getActivity()));
        this.cdz = new Dock(this.cdy, true);
        ib.b(Docks.values()).f(new Consumer() { // from class: def.-$$Lambda$axh$mGKw6DBy9V8TM1kxsBo7ghxSvPo
            @Override // def.ij
            public final void accept(Object obj) {
                axh.this.a((Docks) obj);
            }
        });
        if (getActivity() != null) {
            this.cdA = (ViewGroup) getActivity().findViewById(b.i.include_launcher_setting_header);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Docks docks) {
        this.cav.add(new Dock(docks, this.cdy.getType() == docks.getType()));
    }

    @Override // def.bis, android.support.v4.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.cdw.afB();
    }

    public void c(boolean z, @StringRes int i, boolean z2) {
        dismissDialog();
        this.cdt.setSummary(getString(i));
        if (z2) {
            this.cdt.setTintColor(bja.auY().getSkinThemeColor());
        }
        c(this.cdt);
    }

    public void fH(String str) {
        this.cdr.setValue(str);
        c(this.cdr);
    }

    @Override // def.bis
    protected void abU() {
        afl();
        afm();
        afn();
    }

    private void afl() {
        b(bit.iz(getString(b.m.launcher_settings)));
        this.cdq = bit.a(b.h.ic_launcher_setting_icon_pack_28dp, getString(b.m.settings_icon_pack), getString(b.m.settings_icon_pack_desc), this.cdx.themeType == 0 ? getString(b.m.icon_pack_default) : this.cdx.name);
        b(this.cdq);
        b(bit.a(b.h.ic_launcher_setting_icon_cache_28dp, getString(b.m.settings_clear_icon_cache), getString(b.m.settings_clear_icon_cache_desc), (String) null));
        b(bit.a(b.h.ic_launcher_setting_icon_layout_28dp, getString(b.m.settings_title_desktop_setting), getString(b.m.settings_title_desktop_setting_desc), (String) null, "/launcher_settings/desktop_setting"));
        this.cdv = bit.a(b.h.ic_launcher_setting_drawer_icon_28dp, getString(b.m.settings_title_dock), getString(b.m.settings_title_dock_desc), (String) null);
        b(this.cdv);
        b(bit.a(b.h.ic_launcher_setting_drawer_layout_28dp, getString(b.m.settings_launcher_drawer), getString(b.m.settings_launcher_drawer_desc), (String) null, "/launcher_settings/drawer"));
        this.cdu = bit.a(b.h.ic_launcher_setting_slide_effect_28dp, getString(b.m.settings_transition_effect), getString(b.m.settings_transition_effect_desc), (String) null, "/launcher_settings/scroll_setting");
        b(this.cdu);
        IFloatBallProvider iFloatBallProvider = (IFloatBallProvider) ec.k(IFloatBallProvider.class);
        bgl.d(TAG, "updatePreferenceItems ballProvider=" + iFloatBallProvider);
        if (iFloatBallProvider != null && iFloatBallProvider.isEnable()) {
            b(bit.a(b.h.ic_launcher_setting_float_ball_28dp, getString(b.m.settings_title_float_ball), getString(b.m.settings_title_float_ball_desc), (String) null, "/launcher_settings/float_ball"));
        }
        if (avq.df(this.mContext)) {
            biw b = bit.b(b.h.ic_launcher_setting_debug_28dp, getString(b.m.settings_title_lock_home_key), getString(b.m.settings_title_lock_home_key_desc));
            b.setChecked(com.mimikko.common.utils.h.a(this.mContext, com.mimikko.common.settings.b.bLa, false));
            b(b);
        }
        b(bit.a(b.h.ic_launcher_setting_quick_menu_28dp, getString(b.m.settings_title_quick_menu), getString(b.m.settings_title_quick_menu_desc), (String) null, "/launcher_settings/quick_menu_setting"));
        IEyeShieldProvider iEyeShieldProvider = (IEyeShieldProvider) ec.k(IEyeShieldProvider.class);
        if (iEyeShieldProvider == null || !iEyeShieldProvider.enable()) {
            return;
        }
        b(bit.a(b.h.ic_launcher_setting_eye_shield_28dp, iEyeShieldProvider.aG(this.mContext), iEyeShieldProvider.dH(this.mContext), (String) null, iEyeShieldProvider.abR()));
    }

    private void afm() {
        b(bit.iz(getString(b.m.settings_title_system)));
        b(bit.a(b.h.ic_launcher_setting_default_desktop_28dp, getString(b.m.settings_default_launcher), getString(b.m.settings_default_launcher_desc), (String) null));
        this.cdr = bit.a(b.h.ic_launcher_setting_home_wifi_28dp, getString(b.m.settings_home_wifi), getString(b.m.settings_home_wifi_desc), (String) null);
        b(this.cdr);
        b(bit.a(b.h.ic_launcher_setting_backup_28dp, getString(b.m.settings_backup), getString(b.m.settings_backup_desc), (String) null, "/launcher_settings/backup_list"));
        b(bit.a(b.h.ic_launcher_setting_test_28dp, getString(b.m.settings_title_launcher_lab), getString(b.m.settings_launcher_test_desc), (String) null, "/launcher_settings/launcher_lab"));
        if (cdo) {
            b(bit.a(b.h.ic_launcher_setting_notice_permission_28dp, getString(b.m.text_setting_inform), getString(b.m.text_setting_inform_desc), (String) null));
        }
        if (bgp.afV()) {
            b(bit.a(b.h.ic_launcher_setting_debug_28dp, getString(b.m.settings_debug), (String) null, (String) null, "/launcher_settings/develop"));
        }
    }

    private void afn() {
        b(bit.iz(getString(b.m.setting_title_launcher)));
        b(bit.a(b.h.ic_launcher_setting_application_info_28dp, getString(b.m.settings_mimikko_application), getString(b.m.settings_mimikko_application_desc), (String) null, afq()));
        b(bit.a(b.h.ic_launcher_setting_about_28dp, getString(b.m.settings_about), getString(b.m.settings_about_desc), (String) null, cdi));
        this.cdt = bit.a(b.h.ic_launcher_setting_check_version_28dp, getString(b.m.settings_check_version), (String) null, (String) null);
        b(this.cdt);
        this.cds = bit.a(b.h.ic_launcher_setting_version_code_28dp, getString(b.m.settings_current_version), cdj + bgp.getAppVersionName(getActivity()), (String) null);
        b(this.cds);
        this.cds.setEnable(false);
    }

    @Override // def.bis
    public boolean a(@NonNull View view, @NonNull bit bitVar, int i) {
        if (bitVar == this.cdr) {
            afp();
            return true;
        }
        if (bitVar.title.equals(getString(b.m.settings_default_launcher))) {
            com.mimikko.mimikkoui.desktopresolver.b.aal().a(getActivity(), this.mIDefaultHomeCallBack);
            return true;
        }
        if (bitVar.title.equals(getString(b.m.settings_check_version))) {
            acz();
            view.postDelayed(new Runnable() { // from class: def.-$$Lambda$axh$uv0MevNPrdmOpS_DKjAN9zfT1gY
                @Override // java.lang.Runnable
                public final void run() {
                    axh.afA();
                }
            }, 200L);
            return true;
        }
        if (bitVar.title.equals(getString(b.m.settings_icon_pack))) {
            afr();
            return true;
        }
        if (TextUtils.equals(bitVar.title, getString(b.m.settings_clear_icon_cache))) {
            afs();
            return true;
        }
        if (bitVar.title.equals(getString(b.m.settings_title_dock))) {
            afo();
        } else if (bitVar.title.equals(getString(b.m.text_setting_inform))) {
            afz();
        } else if (TextUtils.equals(bitVar.title, getString(b.m.settings_title_lock_home_key))) {
            final biw biwVar = (biw) bitVar;
            if (!biwVar.checked) {
                this.mDialog = new PromptDialog.a(this.mContext).l("开启须知").nO(b.m.text_open_lock_home_key_tip).nP(GravityCompat.START).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axh$uE4hZ5S7QJyJRDBrWx7CFku6Z-I
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i2) {
                        axh.this.b(biwVar, dialogInterface, i2);
                    }
                }).b(R.string.cancel, (DialogInterface.OnClickListener) null).atN();
            } else {
                biwVar.setChecked(false);
                a(biwVar);
            }
            return true;
        }
        if (TextUtils.isEmpty(bitVar.cXe)) {
            return false;
        }
        atr.XL().eA(bitVar.cXe).cn(getActivity());
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void afA() {
        bfq.atz().jL(4);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(biw biwVar, DialogInterface dialogInterface, int i) {
        biwVar.setChecked(!biwVar.checked);
        a(biwVar);
    }

    private void a(biw biwVar) {
        c(biwVar);
        com.mimikko.common.utils.h.b(this.mContext, com.mimikko.common.settings.b.bLa, biwVar.checked);
    }

    private void afo() {
        ViewGroup viewGroup = (ViewGroup) getLayoutInflater().inflate(b.l.layout_recycleview, (ViewGroup) null);
        RecyclerView recyclerView = (RecyclerView) viewGroup.findViewById(b.i.layout_recycler);
        recyclerView.setLayoutManager(new GridLayoutManager(getActivity(), 2));
        recyclerView.setHasFixedSize(true);
        recyclerView.setNestedScrollingEnabled(false);
        final com.mimikko.mimikkoui.feature_launcher_settings.adapters.b bVar = new com.mimikko.mimikkoui.feature_launcher_settings.adapters.b(getActivity(), this.cav);
        recyclerView.setAdapter(bVar);
        bVar.a(new ArchTaskExecutor.InterfaceC0045b() { // from class: def.-$$Lambda$axh$F5WsVg_RHkFbylAAZKPPHgFlS7Y
            @Override // com.mimikko.mimikkoui.feature_launcher_settings.adapters.b.InterfaceC0045b
            public final void onItemClick(Dock dock, int i) {
                axh.this.a(dock, i);
            }
        });
        new PromptDialog.a(getContext()).nM(b.m.settings_title_dock_dialog_title).bW(viewGroup).a(b.m.ok, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axh$tmyCXRdagy8ScTKc6KRv1w2Z4tc
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                axh.this.h(dialogInterface, i);
            }
        }).b(b.m.cancel, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axh$LvW0F9fPjfP9W9Rvue3df6zlS_w
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                axh.this.a(bVar, dialogInterface, i);
            }
        }).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Dock dock, int i) {
        this.cdz = dock;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void h(DialogInterface dialogInterface, int i) {
        this.cdy = Docks.from(this.cdz.getType());
        com.mimikko.mimikkoui.feature_launcher_settings.utils.b.agf().t(getActivity(), this.cdy.getType());
        dialogInterface.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(com.mimikko.mimikkoui.feature_launcher_settings.adapters.b bVar, DialogInterface dialogInterface, int i) {
        ib.c(this.cav).f(new Consumer() { // from class: def.-$$Lambda$axh$c6XKb9pB0m-KlHJHBACarngA1rk
            @Override // def.ij
            public final void accept(Object obj) {
                axh.this.a((Dock) obj);
            }
        });
        bVar.notifyDataSetChanged();
        dialogInterface.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Dock dock) {
        dock.setSeleted(false);
        if (dock.getType() == this.cdy.getType()) {
            dock.setSeleted(true);
        }
    }

    private void afp() {
        if (com.mimikko.common.utils.e.ct(getActivity())) {
            atr.XL().eA("/launcher_settings/homewifi").cn(getActivity());
        } else {
            atr.XL().eA("/launcher_settings/locationpermission").cn(getActivity());
        }
    }

    private Intent afq() {
        Intent data = new Intent().setAction("android.settings.APPLICATION_DETAILS_SETTINGS").setData(Uri.fromParts("package", getActivity().getPackageName(), null));
        data.setFlags(32768);
        data.setFlags(CommonNetImpl.FLAG_AUTH);
        return data;
    }

    private void afr() {
        final ArrayList<bfh> fP = bfi.fP(getActivity());
        bfa bfaVar = this.cdx;
        final ArrayList arrayList = new ArrayList();
        arrayList.add(getString(b.m.icon_pack_default));
        int i = 0;
        final int i2 = 0;
        for (bfh bfhVar : fP) {
            arrayList.add(bfhVar.name);
            i++;
            if (bfhVar.pkg.equals(bfaVar.packageName)) {
                i2 = i;
            }
        }
        arrayList.add(getString(b.m.icon_pack_get_more));
        new PromptDialog.a(getActivity()).nM(b.m.icon_pack_dailog_title).b(b.m.cancel, (DialogInterface.OnClickListener) null).a(arrayList, i2, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axh$7ETuoxr37DAddawFDdsS2KSom1M
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                axh.this.a(i2, arrayList, fP, dialogInterface, i3);
            }
        }).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int i, List list, List list2, DialogInterface dialogInterface, int i2) {
        if (i2 == i || i2 < 0) {
            return;
        }
        String str = null;
        if (i2 > 0 && i2 < list.size() - 1) {
            str = (String) list.get(i2);
            new ThemeApplyEvent().nI(2).hV(((bfh) list2.get(i2 - 1)).pkg).hX(str).a(this).ab(getActivity());
        } else if (i2 == 0) {
            str = getString(b.m.icon_pack_default);
            new ThemeApplyEvent().nI(0).hX(str).a(this).ab(getActivity());
        } else if (i2 == list.size() - 1) {
            bfi.fR(getActivity());
        }
        if (!TextUtils.isEmpty(str)) {
            this.cdq.setValue(str);
            c(this.cdq);
        }
        dialogInterface.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void dh(boolean z) {
        if (z) {
            return;
        }
        atr.XL().eA("/launcher/set_default_guide").cn(getActivity());
    }

    private void afs() {
        dismissDialog();
        new PromptDialog.a(getActivity()).nR(b.h.ic_prompt_clean_100dp).nO(b.m.agree_clear_icon_cache).b(b.m.cancel, (DialogInterface.OnClickListener) null).a(b.m.ok, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$axh$NqOXFivxwU1DWpOUapbRhlSvxl4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                axh.this.g(dialogInterface, i);
            }
        }).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void g(DialogInterface dialogInterface, int i) {
        this.cdw.aft();
    }

    private void aft() {
        new ThemeApplyEvent().nI(this.cdx.themeType).hV(this.cdx.packageName).hX(this.cdx.name).a(this).ab(getActivity());
    }

    public void a(ServiceConnection serviceConnection) {
        getActivity().unbindService(serviceConnection);
    }

    @Override // def.bfg
    public void afu() {
        acz();
    }

    @Override // def.bfg
    public void afv() {
        if (getActivity() == null || getActivity().isDestroyed()) {
            return;
        }
        bht.K(getActivity(), b.m.icon_pack_change_finish);
        dismissDialog();
        com.mimikko.common.utils.b.cq(getActivity());
        getActivity().finish();
    }

    public void acz() {
        dismissDialog();
        this.mDialog = bfy.fU(getActivity());
    }

    protected void dismissDialog() {
        if (this.mDialog != null) {
            this.mDialog.dismiss();
            this.mDialog = null;
        }
    }

    public void onFinish() {
        if (getActivity() == null || getActivity().isDestroyed()) {
            return;
        }
        getActivity().finish();
    }

    @Override // android.support.v4.app.Fragment
    public void onDestroy() {
        dismissDialog();
        this.cdw.onDestroy();
        super.onDestroy();
    }

    private void afw() {
        if (this.cdA == null) {
            return;
        }
        boolean z = (com.mimikko.common.utils.h.a(this.mContext, com.mimikko.common.settings.b.bLc, false) || com.mimikko.mimikkoui.desktopresolver.b.aal().cD(this.mContext) || avq.df(this.mContext)) ? false : true;
        if (this.cdB == null && z) {
            View findViewById = this.cdA.findViewById(b.i.tip_launcher_default);
            if (findViewById instanceof ViewStub) {
                View inflate = ((ViewStub) findViewById).inflate();
                this.cdB = inflate;
                inflate.findViewById(b.i.icon);
                ImageView imageView = (ImageView) inflate.findViewById(b.i.icon);
                TextView textView = (TextView) inflate.findViewById(b.i.title);
                TextView textView2 = (TextView) inflate.findViewById(b.i.summary);
                inflate.findViewById(b.i.icon_frame).setVisibility(0);
                imageView.setImageResource(b.h.ic_launcher_setting_tip_28dp);
                bhs.a(imageView, -1);
                textView.setText(b.m.launcher_setting_tip_launcher_default_title);
                textView2.setText(b.m.launcher_setting_tip_launcher_default_summary);
                inflate.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$axh$6vZYIyE3henHmtO-LBqB2LlcW6E
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        axh.this.bh(view);
                    }
                });
                inflate.findViewById(b.i.delete).setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$axh$RptuI-c_pgVs-yZz78kApwFOjKc
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        axh.this.bg(view);
                    }
                });
                return;
            }
            return;
        }
        if (this.cdB != null) {
            this.cdB.setVisibility(z ? 0 : 8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bh(View view) {
        com.mimikko.mimikkoui.desktopresolver.b.aal().a(getActivity(), this.mIDefaultHomeCallBack);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bg(View view) {
        bgl.d(TAG, "tryShowDefaultLauncherTip: tryShowDefaultLauncherTip close tip");
        com.mimikko.common.utils.h.b(this.mContext, com.mimikko.common.settings.b.bLc, true);
        this.cdB.setVisibility(8);
    }

    private void afx() {
        if (this.cdA == null) {
            return;
        }
        boolean z = (!cdo || com.mimikko.common.utils.h.a(this.mContext, com.mimikko.common.settings.b.bLd, false) || afy()) ? false : true;
        if (this.cdC == null && z) {
            View findViewById = this.cdA.findViewById(b.i.tip_launcher_notification);
            if (findViewById instanceof ViewStub) {
                View inflate = ((ViewStub) findViewById).inflate();
                this.cdC = inflate;
                inflate.findViewById(b.i.icon);
                ImageView imageView = (ImageView) inflate.findViewById(b.i.icon);
                TextView textView = (TextView) inflate.findViewById(b.i.title);
                TextView textView2 = (TextView) inflate.findViewById(b.i.summary);
                inflate.findViewById(b.i.icon_frame).setVisibility(0);
                imageView.setImageResource(b.h.ic_launcher_setting_tip_28dp);
                bhs.a(imageView, -1);
                textView.setText(b.m.launcher_setting_tip_launcher_notification_title);
                textView2.setText(b.m.launcher_setting_tip_launcher_notification_summary);
                inflate.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$axh$lGwDDySKwLPWLK07nmAILf_k36s
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        axh.this.bf(view);
                    }
                });
                inflate.findViewById(b.i.delete).setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$axh$wGuSSYafCUBKilZvYlqZdpkpOQo
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        axh.this.be(view);
                    }
                });
                return;
            }
            return;
        }
        if (this.cdC != null) {
            this.cdC.setVisibility(z ? 0 : 8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bf(View view) {
        afz();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void be(View view) {
        bgl.d(TAG, "tryShowLauncherNotificationTip: tryShowDefaultLauncherTip close tip");
        com.mimikko.common.utils.h.b(this.mContext, com.mimikko.common.settings.b.bLd, true);
        this.cdC.setVisibility(8);
    }

    private boolean afy() {
        boolean z = false;
        if (Build.VERSION.SDK_INT < 23) {
            return false;
        }
        Iterator<String> it = NotificationManagerCompat.getEnabledListenerPackages(this.mContext).iterator();
        while (it.hasNext()) {
            z |= it.next().equals(this.mContext.getPackageName());
        }
        return z;
    }

    private void afz() {
        com.mimikko.common.utils.b.g(getActivity(), new Intent("android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"));
    }
}
