package com.mimikko.servant.function.myservant;

import android.R;
import android.animation.ValueAnimator;
import android.annotation.SuppressLint;
import android.app.Dialog;
import android.content.DialogInterface;
import android.graphics.Color;
import android.support.annotation.NonNull;
import android.support.annotation.StringRes;
import android.support.v4.view.GravityCompat;
import android.text.TextUtils;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.TextView;
import com.makeramen.roundedimageview.RoundedImageView;
import com.mimikko.common.ui.settinglist.ListItem;
import com.mimikko.mimikkoui.toolkit.widget.VectorCompatTextView;
import com.mimikko.mimikkoui.ui_toolkit_library.button.StateButton;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.servant.b;
import com.mimikko.servant.beans.ServantAppearanceData;
import com.mimikko.servant.beans.ServantColor;
import com.mimikko.servant.beans.VoicePackageInfo;
import com.mimikko.servant.function.myservant.a;
import com.mimikko.servant.utils.g;
import def.atr;
import def.bep;
import def.bfy;
import def.bfz;
import def.bgh;
import def.bgl;
import def.bgu;
import def.bhf;
import def.bhp;
import def.bid;
import def.blg;
import def.ff;
import def.ib;
import def.is;
import io.reactivex.functions.Consumer;
import java.util.ArrayList;
import java.util.List;

@ff(path = "/servant/my")
/* loaded from: classes2.dex */
public class MyServantActivity extends MvpActivity<b> implements a.b {
    private static final String TAG = "MyServantActivity";
    public static final int dgP = 1;
    public static final int dgQ = 2;
    public static final int dgR = 3;
    private Dialog bXI;
    VectorCompatTextView dgS;
    VectorCompatTextView dgT;
    TextView dgU;
    RoundedImageView dgV;
    ImageView dgW;
    TextView dgX;
    TextView dgY;
    TextView dgZ;
    TextView dha;
    ProgressBar dhb;
    ProgressBar dhc;
    StateButton dhd;
    ListItem dhe;
    ListItem dhf;
    ListItem dhg;
    ListItem dhh;
    ListItem dhi;
    ListItem dhj;
    ListItem dhk;
    TextView dhl;
    TextView dhm;
    private List<VoicePackageInfo> dhn;
    final Runnable dho = new Runnable() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$4pozvtM4-Dz4pxkY4au-ZawBgds
        @Override // java.lang.Runnable
        public final void run() {
            MyServantActivity.this.afE();
        }
    };
    private Dialog mDialog;
    private int mType;

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void afE() {
        blg.an(this);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: axS, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_my_servant;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dhh.setIconViewColor(i);
        this.dhf.setIconViewColor(i);
        this.dhg.setIconViewColor(i);
        this.dhi.setIconViewColor(i);
        this.dhe.setIconViewColor(i);
        this.dhk.setIconViewColor(i);
        this.dhj.setIconViewColor(i);
        this.dgW.setColorFilter(i);
        this.dgS.setDrawableTint(i);
        this.dgT.setDrawableTint(i);
        this.dgX.setTextColor(bgu.bM(getResources().getColor(b.f.textColorGray_custom), i));
        this.dhd.setNormalBackgroundColor(i);
        this.dhd.setPressedBackgroundColor(i2);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        eP(false);
        this.dgS = (VectorCompatTextView) findViewById(b.i.tv_servant_info_title);
        this.dgT = (VectorCompatTextView) findViewById(b.i.tv_servant_data_title);
        this.dgU = (TextView) findViewById(b.i.tv_servant_info_exchange_rule);
        this.dgV = (RoundedImageView) findViewById(b.i.riv_servant_info_avatar);
        this.dgW = (ImageView) findViewById(b.i.iv_servant_info_level_upgrade_icon);
        this.dgX = (TextView) findViewById(b.i.tv_servant_info_level_upgrade);
        this.dgY = (TextView) findViewById(b.i.tv_servant_info_level);
        this.dgZ = (TextView) findViewById(b.i.tv_servant_info_love_value);
        this.dhb = (ProgressBar) findViewById(b.i.pb_servant_info_love);
        this.dha = (TextView) findViewById(b.i.tv_servant_info_energy_value);
        this.dhc = (ProgressBar) findViewById(b.i.pb_servant_info_energy_value);
        this.dhd = (StateButton) findViewById(b.i.btn_servant_love_award);
        this.dhe = (ListItem) findViewById(b.i.layout_servant);
        this.dhf = (ListItem) findViewById(b.i.layout_servant_appearance);
        this.dhg = (ListItem) findViewById(b.i.layout_servant_appearance_color);
        this.dhh = (ListItem) findViewById(b.i.layout_servant_voice_language);
        this.dhi = (ListItem) findViewById(b.i.layout_servant_setting);
        this.dhj = (ListItem) findViewById(b.i.layout_servant_voice_level);
        this.dhk = (ListItem) findViewById(b.i.layout_servant_voice_nickname);
        this.dhl = (TextView) findViewById(b.i.tv_servant_info_notice);
        this.dhm = (TextView) findViewById(b.i.tv_servant_info_download);
        getWindow().getDecorView().post(new Runnable() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$PWFqUVxD7SCWxEqkeFztLx6rSCs
            @Override // java.lang.Runnable
            public final void run() {
                MyServantActivity.this.acb();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acb() {
        blg.am(this);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        if (g.azo() == null) {
            com.mimikko.mimikkoui.servant_library.utils.b.fw(this).edit().putInt(bep.cNB, 6).apply();
            fB(getString(b.n.msg_servant_reunzip_data));
            finish();
            return;
        }
        ((b) this.cYO).ZQ();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    @SuppressLint({"CheckResult"})
    public void acf() {
        aX(this.dhi).subscribe(new Consumer() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$qt7MbG2ujuvT16ToLTqGReV02fw
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                MyServantActivity.this.bh(obj);
            }
        });
        aX(this.dhd).subscribe(new Consumer() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$f2yrTpBfeTX-OYcy8hQGkOlNQw4
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                MyServantActivity.this.bg(obj);
            }
        });
        aX(this.dhf).subscribe(new Consumer() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$XAWGvwMEHzerw8lnB96MhAzT9ic
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                MyServantActivity.this.aU(obj);
            }
        });
        aX(this.dhg).subscribe(new Consumer() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$K9Td2pRbRIoH6Tg8RnxcMX9Omis
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                MyServantActivity.this.bf(obj);
            }
        });
        aX(this.dhh).subscribe(new Consumer() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$WOc19WJDdevjkcTMND7_Wfzhe08
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                MyServantActivity.this.be(obj);
            }
        });
        aX(this.dhj).subscribe(new Consumer() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$Jw4eyZyH2p-zYLPeB2lFkAa7Jis
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                MyServantActivity.this.bd(obj);
            }
        });
        aX(this.dhk).subscribe(new Consumer() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$bsbmpTwQrU32OU41W7KkQ-jfXxU
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                MyServantActivity.this.bc(obj);
            }
        });
        aX(this.dgX).subscribe(new Consumer() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$fPvGaJMI0XGGYuqjzoREWHT0-5o
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                MyServantActivity.this.bb(obj);
            }
        });
        aX(this.dhm).subscribe(new Consumer() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$Vwwx58HnednO1tOgJtJ0fL4ZGh8
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                MyServantActivity.this.ba(obj);
            }
        });
        aX(this.dgU).subscribe(new Consumer() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$9m6FFUAsklz_UcU3tUZflGElzKU
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                MyServantActivity.this.aZ(obj);
            }
        });
        aX(this.dhe).subscribe(new Consumer() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$bzvZLgzFMkBPdhYoVqjg8GoziRU
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                MyServantActivity.this.aY(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bh(Object obj) throws Exception {
        atr.XL().eA("/servant/settings").cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bg(Object obj) throws Exception {
        ((b) this.cYO).axU();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(Object obj) throws Exception {
        ((b) this.cYO).axX();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bf(Object obj) throws Exception {
        ((b) this.cYO).axY();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void be(Object obj) throws Exception {
        ((b) this.cYO).axZ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bd(Object obj) throws Exception {
        ((b) this.cYO).aya();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bc(Object obj) throws Exception {
        ((b) this.cYO).ayb();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bb(Object obj) throws Exception {
        ((b) this.cYO).axV();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ba(Object obj) throws Exception {
        ((b) this.cYO).axW();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aZ(Object obj) throws Exception {
        axT();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aY(Object obj) throws Exception {
        atr.XL().eA("/servant/choose").cn(this);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        ((b) this.cYO).onResume();
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void oJ(int i) {
        int i2;
        switch (i) {
            case 1:
                i2 = b.n.servant_info_vpk_verify;
                break;
            case 2:
                i2 = b.n.servant_upgrade;
                break;
            case 3:
                i2 = b.n.servant_info_vpk_need_download;
                break;
            case 4:
            default:
                i2 = 0;
                break;
            case 5:
                i2 = b.n.servant_info_vpk_download_failed;
                break;
            case 6:
                i2 = b.n.servant_info_vpk_unzip_failed;
                break;
            case 7:
                i2 = b.n.servant_info_vpk_downloading;
                break;
            case 8:
                i2 = b.n.servant_info_vpk_unzipping;
                break;
            case 9:
                i2 = b.n.servant_info_vpk_verify_failed;
                break;
        }
        if (i2 != 0) {
            this.dgX.setText(i2);
        } else {
            this.dgX.setText((CharSequence) null);
        }
        this.dgW.setVisibility(i2 != b.n.servant_upgrade ? 8 : 0);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void jr(String str) {
        bid.auF().a(this, str, this.dgV);
        this.dgV.post(this.dho);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void k(String str, boolean z) {
        this.dgS.setText(str);
        this.dhe.setContent(str);
        this.dhe.setClickable(z);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void bZ(int i, int i2) {
        a(this.dhb, this.dgZ, b.n.servant_love, i, i2);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void ca(int i, int i2) {
        a(this.dhc, this.dha, b.n.servant_energy, i, i2);
        bhp.d(this.dho, 400L);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void l(String str, boolean z) {
        this.dhf.setContent(str);
        this.dhf.setClickable(z);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void m(String str, boolean z) {
        this.dhg.setContent(str);
        this.dhg.setClickable(z);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void n(String str, boolean z) {
        this.dhh.setContent(str);
        this.dhh.setClickable(z);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void o(String str, boolean z) {
        this.dhk.setContent(str);
        this.dhk.setClickable(z);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void p(String str, boolean z) {
        this.dhj.setContent(str);
        this.dhj.setClickable(z);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void fd(boolean z) {
        this.dhj.setVisibility(z ? 0 : 8);
        findViewById(b.i.v_line_voice_level).setVisibility(z ? 0 : 8);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void fe(boolean z) {
        this.dhk.setVisibility(z ? 0 : 8);
        findViewById(b.i.v_line_voice_nickname).setVisibility(z ? 0 : 8);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void js(String str) {
        this.dhl.setVisibility(TextUtils.isEmpty(str) ? 8 : 0);
        this.dhl.setText(str);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void jt(String str) {
        this.dgY.setText(str);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void ju(String str) {
        this.dhm.setVisibility(TextUtils.isEmpty(str) ? 8 : 0);
        this.dhm.setText(str);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void a(ServantAppearanceData servantAppearanceData, int i) {
        final List<ServantColor> appearanceColors = servantAppearanceData.getAppearanceColors();
        List<String> ve = ib.c(appearanceColors).j(new is() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$znOHxCWrpVnwrJOlmPGP0KzAy1g
            @Override // def.is
            public final Object apply(Object obj) {
                return ((ServantColor) obj).getDisplayName();
            }
        }).ve();
        List<Integer> ve2 = ib.c(appearanceColors).j(new is() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$oUHVGBiR7NgrhxAR-ppy3ElH2xg
            @Override // def.is
            public final Object apply(Object obj) {
                return ((ServantColor) obj).getColor();
            }
        }).j(new is() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$LVae7uiKjDJ2iWlYJZiE-8fZV0o
            @Override // def.is
            public final Object apply(Object obj) {
                Integer jv;
                jv = MyServantActivity.this.jv((String) obj);
                return jv;
            }
        }).ve();
        dismissDialog();
        this.mDialog = new bfz.a(this).nM(b.n.servant_appearance_color).a(ve, ve2, i, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$k1KcOni7eFxLYMbw-BAlZmF24Vs
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                MyServantActivity.this.b(appearanceColors, dialogInterface, i2);
            }
        }).b(b.n.cancel, (DialogInterface.OnClickListener) null).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Integer jv(String str) {
        try {
            return Integer.valueOf(Color.parseColor(str));
        } catch (IllegalArgumentException unused) {
            return Integer.valueOf(getResources().getColor(b.f.normal));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(List list, DialogInterface dialogInterface, int i) {
        if (i < 0 || i >= list.size()) {
            return;
        }
        ((b) this.cYO).a((ServantColor) list.get(i));
        dialogInterface.dismiss();
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void a(final List<VoicePackageInfo> list, int i, int i2) {
        this.mType = i2;
        this.dhn = list;
        final bgh bghVar = new bgh(i);
        List<String> br = br(list);
        dismissDialog();
        this.mDialog = new bfz.a(this).nM(this.mType == 2 ? b.n.servant_language : this.mType == 1 ? b.n.servant_level : b.n.servant_nickname).a(br, i, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$rCFGo9Nv-J_cd2NXFeoTfO4YsWs
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                bgh.this.value = i3;
            }
        }).a(b.n.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$jrsSMw-hBhNOMujvOtblxcLZSfc
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                MyServantActivity.this.c(bghVar, list, dialogInterface, i3);
            }
        }).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$CyEkW7FOtKJ7JJWhgNFlVHchBvM
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                MyServantActivity.this.j(dialogInterface);
            }
        }).b(b.n.cancel, (DialogInterface.OnClickListener) null).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(bgh bghVar, List list, DialogInterface dialogInterface, int i) {
        if (bghVar.value < 0 || bghVar.value >= list.size()) {
            return;
        }
        if (this.mType != 3) {
            ((b) this.cYO).d((VoicePackageInfo) list.get(bghVar.value));
        } else {
            ((b) this.cYO).e((VoicePackageInfo) list.get(bghVar.value));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void j(DialogInterface dialogInterface) {
        this.mDialog = null;
        this.dhn = null;
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void a(final VoicePackageInfo voicePackageInfo) {
        dismissDialog();
        this.mDialog = new bfz.a(this).nR(b.h.ic_prompt_download_100dp).n(getString(b.n.servant_package_format, new Object[]{com.mimikko.mimikkoui.servant_library.utils.b.hR(voicePackageInfo.getServantId()), voicePackageInfo.getLanguage().getDisplayName(), Integer.valueOf(voicePackageInfo.getLevel())})).b(b.n.cancel, (DialogInterface.OnClickListener) null).a(b.n.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$xGXcgNf69AOenmNqFAj_OKinS4I
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MyServantActivity.this.b(voicePackageInfo, dialogInterface, i);
            }
        }).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$FXOXPSIsG3sHsLhhWrFRTO_AhUw
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                MyServantActivity.this.i(dialogInterface);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(VoicePackageInfo voicePackageInfo, DialogInterface dialogInterface, int i) {
        if (bhf.a(this, 2001, "android.permission.WRITE_EXTERNAL_STORAGE")) {
            ((b) this.cYO).f(voicePackageInfo);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void i(DialogInterface dialogInterface) {
        this.mDialog = null;
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void b(final VoicePackageInfo voicePackageInfo) {
        dismissDialog();
        this.mDialog = new bfz.a(this).nR(b.h.ic_prompt_download_100dp).n(getString(b.n.servant_nickname_package_format, new Object[]{com.mimikko.mimikkoui.servant_library.utils.b.hR(voicePackageInfo.getServantId()), voicePackageInfo.getLanguage().getDisplayName(), voicePackageInfo.getNickName()})).b(b.n.cancel, (DialogInterface.OnClickListener) null).a(b.n.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$3nGpbq24ew5KBM1nYI-Zkb6IPpQ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MyServantActivity.this.a(voicePackageInfo, dialogInterface, i);
            }
        }).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$yoPZK5mAFT7O8lhka8Bpy_vloA4
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                MyServantActivity.this.h(dialogInterface);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(VoicePackageInfo voicePackageInfo, DialogInterface dialogInterface, int i) {
        if (bhf.a(this, 2001, "android.permission.WRITE_EXTERNAL_STORAGE")) {
            ((b) this.cYO).g(voicePackageInfo);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void h(DialogInterface dialogInterface) {
        this.mDialog = null;
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void ah(String str, String str2) {
        dismissDialog();
        this.mDialog = new bfz.a(this).nR(b.h.ic_image_tip_alert).nO(b.n.servant_need_buy_sound_tip).b(R.string.cancel, (DialogInterface.OnClickListener) null).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$5Nb6b4lvGiWW6RxLVSMs2O7Kx_c
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MyServantActivity.this.o(dialogInterface, i);
            }
        }).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$F35aGiC0MdYPyL4_p2PiGnfJhSU
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                MyServantActivity.this.g(dialogInterface);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void o(DialogInterface dialogInterface, int i) {
        atr.XL().eA("/store/shopcenter").cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void g(DialogInterface dialogInterface) {
        this.mDialog = null;
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void c(VoicePackageInfo voicePackageInfo) {
        if (this.dhn == null || this.mDialog == null || !this.mDialog.isShowing()) {
            return;
        }
        if (!this.dhn.contains(voicePackageInfo)) {
            bgl.d(TAG, " notifyVoicePackageStatusChanged: not found vpk " + voicePackageInfo);
            return;
        }
        bgl.d(TAG, " notifyVoicePackageStatusChanged: " + voicePackageInfo);
        ((bfz) this.mDialog).bi(br(this.dhn));
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void ach() {
        if (isDestroyed()) {
            return;
        }
        axt();
        this.bXI = bfy.fU(this);
    }

    @Override // com.mimikko.servant.function.myservant.a.b
    public void axt() {
        if (this.bXI != null && this.bXI.isShowing()) {
            this.bXI.dismiss();
        }
        this.bXI = null;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        axt();
        bhp.G(this.dho);
        super.onDestroy();
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (com.mimikko.mimikkoui.task.b.asG().fJ(this)) {
            return;
        }
        super.onBackPressed();
    }

    private List<String> br(List<VoicePackageInfo> list) {
        String displayName;
        ArrayList arrayList = new ArrayList();
        for (VoicePackageInfo voicePackageInfo : list) {
            if (this.mType == 1) {
                displayName = voicePackageInfo.getLevelDisplayName();
            } else {
                displayName = this.mType == 2 ? voicePackageInfo.getLanguage().getDisplayName() : voicePackageInfo.getNickName();
            }
            arrayList.add(displayName + " " + oK(voicePackageInfo.getStatus()));
        }
        return arrayList;
    }

    private String oK(int i) {
        int i2;
        if (i == 1) {
            i2 = b.n.servant_dialog_vpk_verify;
        } else {
            switch (i) {
                case 3:
                    i2 = b.n.servant_dialog_vpk_need_download;
                    break;
                case 4:
                    i2 = b.n.servant_dialog_vpk_need_update;
                    break;
                case 5:
                    i2 = b.n.servant_dialog_vpk_download_failed;
                    break;
                case 6:
                    i2 = b.n.servant_dialog_vpk_unzip_failed;
                    break;
                case 7:
                    i2 = b.n.servant_dialog_vpk_downloading;
                    break;
                case 8:
                    i2 = b.n.servant_dialog_vpk_unzipping;
                    break;
                case 9:
                    i2 = b.n.servant_dialog_vpk_verify_failed;
                    break;
                default:
                    i2 = -1;
                    break;
            }
        }
        return i2 != -1 ? getString(i2) : "";
    }

    private void axT() {
        dismissDialog();
        this.mDialog = new bfz.a(this).nM(b.n.servant_love_rule_label).nO(b.n.servant_love_rule).nP(GravityCompat.START).b(b.n.know, (DialogInterface.OnClickListener) null).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$QnFOYoKKwauf-Ug42OQObn3Jzo0
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                MyServantActivity.this.f(dialogInterface);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f(DialogInterface dialogInterface) {
        this.mDialog = null;
    }

    private void dismissDialog() {
        if (this.mDialog != null) {
            this.mDialog.dismiss();
            this.mDialog = null;
        }
    }

    private void a(@NonNull final ProgressBar progressBar, final TextView textView, @StringRes final int i, int i2, int i3) {
        ValueAnimator valueAnimator = (ValueAnimator) progressBar.getTag(b.i.tag_progress_animation);
        if (valueAnimator != null && valueAnimator.isRunning()) {
            valueAnimator.cancel();
        }
        progressBar.setMax(i3);
        if (isDestroyed() || i3 <= 0) {
            progressBar.setProgress(i2);
            textView.setText(textView.getResources().getString(i, Integer.valueOf(i2)));
        } else {
            ValueAnimator ofInt = ValueAnimator.ofInt(progressBar.getProgress(), i2);
            ofInt.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$MyServantActivity$2_nfes5zO_HvcCDGNQSZvP_QNzA
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator2) {
                    MyServantActivity.a(progressBar, textView, i, valueAnimator2);
                }
            });
            ofInt.setDuration(400L);
            ofInt.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(ProgressBar progressBar, TextView textView, int i, ValueAnimator valueAnimator) {
        int intValue = ((Integer) valueAnimator.getAnimatedValue()).intValue();
        progressBar.setProgress(intValue);
        textView.setText(textView.getResources().getString(i, Integer.valueOf(intValue)));
    }
}
