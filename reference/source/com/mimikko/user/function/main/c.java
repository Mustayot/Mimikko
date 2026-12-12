package com.mimikko.user.function.main;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.Resources;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.mimikko.mimikkoui.toolkit.widget.VectorCompatTextView;
import com.mimikko.user.b;
import com.mimikko.user.beans.InvitationCode;
import com.mimikko.user.beans.UserVipInfo;
import com.mimikko.user.beans.VipPrivilegeItem;
import com.mimikko.user.beans.VipViewProfile;
import com.mimikko.user.function.main.b;
import com.mimikko.user.function.main.view.AmwayDailyLayout;
import com.mimikko.user.function.main.view.VipLotteryLayout;
import com.mimikko.user.function.main.view.VipPrivilegeLayout;
import com.mimikko.user.widget.UserExtraInfoView;
import com.mimikko.user.widget.VipCardContainerView;
import com.trello.rxlifecycle2.android.FragmentEvent;
import def.atr;
import def.bfy;
import def.bfz;
import def.bgl;
import def.bgo;
import def.bgp;
import def.bgs;
import def.bgt;
import def.bhm;
import def.bht;
import def.bja;
import def.bjq;
import def.blk;
import def.bll;
import def.blo;
import def.bma;
import def.bmc;
import java.util.Date;

/* compiled from: VipPageFragment.java */
/* loaded from: classes2.dex */
public class c extends bjq implements b.InterfaceC0098b {
    private static final String TAG = "VipPageFragment";
    public static final boolean drf = false;
    private static final int drg = 1;
    blo dmn;
    private View dqL;
    private UserVipInfo dqP;
    b.a dqQ;
    private VipCardContainerView drh;
    private FrameLayout dri;
    private TextView drj;
    private LinearLayout drk;
    private TextView drl;
    private VectorCompatTextView drm;
    private UserExtraInfoView drn;
    private UserExtraInfoView dro;
    private UserExtraInfoView drp;
    private VipPrivilegeLayout drq;
    private VipLotteryLayout drr;
    private AmwayDailyLayout drs;
    ColorDrawable drt;
    blk dru;
    private boolean drv = false;
    private boolean drw = false;
    private Dialog mDialog;

    public static c aBl() {
        return new c();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // def.bjq, def.bfv, android.support.v4.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
        this.dqQ = (b.a) context;
    }

    @Override // def.bjq, def.bfw, android.support.v4.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.dqP = this.dqQ.aBg();
    }

    @Override // def.bfv
    protected int getLayoutId() {
        return b.l.fragment_vip_page;
    }

    @Override // def.bjq, def.bfw, android.support.v4.app.Fragment
    public void onViewCreated(@NonNull View view, @Nullable Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.dmn = (blo) com.mimikko.common.network.a.cl(getActivity()).create(blo.class);
        this.dri = (FrameLayout) view.findViewById(b.i.layout_vip_parent);
        this.drk = (LinearLayout) view.findViewById(b.i.layout_vip_content);
        this.drk.setPadding(this.drk.getPaddingLeft(), bhm.fn(this.mContext), this.drk.getPaddingRight(), this.drk.getPaddingBottom());
        this.dqL = view.findViewById(b.i.header_bg);
        this.drt = new ColorDrawable();
        this.dqL.setBackground(new LayerDrawable(new Drawable[]{this.drt, getResources().getDrawable(b.h.img_user_center_bg_chara)}));
        this.dqL.setVisibility(bja.auY().avd() ? 8 : 0);
        this.drh = (VipCardContainerView) view.findViewById(b.i.vip_card_view);
        this.drj = (TextView) view.findViewById(b.i.tv_center_vip_top_title);
        this.drl = (TextView) view.findViewById(b.i.tv_vip_info_title);
        this.drm = (VectorCompatTextView) view.findViewById(b.i.tv_vip_info_sub_title);
        this.drn = (UserExtraInfoView) view.findViewById(b.i.layout_extra_info_first);
        this.dro = (UserExtraInfoView) view.findViewById(b.i.layout_extra_info_second);
        this.drp = (UserExtraInfoView) view.findViewById(b.i.layout_extra_info_third);
        this.drq = (VipPrivilegeLayout) view.findViewById(b.i.layout_vip_privilege);
        this.drr = (VipLotteryLayout) view.findViewById(b.i.layout_vip_lottery);
        this.drs = (AmwayDailyLayout) view.findViewById(b.i.layout_vip_amway_daily);
        this.drs.setVisibility(8);
        aBm();
        if (this.dru != null) {
            aBr();
        }
        ZR();
    }

    private void aBm() {
        String str;
        VipViewProfile T = bmc.T(this.mContext, this.dqP.level);
        this.drt.setColor(T.headerMaskColor);
        this.drh.setGradientColors(T.cardStartColor, T.cardEndColor);
        this.drh.setCharaDrawable(ContextCompat.getDrawable(this.mContext, T.cardCharaDrawableRes));
        this.drj.setText(T.level > 0 ? b.q.vip_top_title_msg : b.q.not_vip_top_title_msg);
        this.drl.setText(isVip() ? getString(b.q.mimikko_vip_level, Integer.valueOf(this.dqP.level)) : getString(b.q.common_user));
        VectorCompatTextView vectorCompatTextView = this.drm;
        if (!isVip() || this.dqP == null) {
            str = "了解会员等级及福利";
        } else {
            str = bgs.a(this.mContext, new Date(this.dqP.expireTime), b.q.mine_page_vip_expire_time_format) + "过期";
        }
        vectorCompatTextView.setText(str);
        this.drm.setCompoundDrawables(null, null, isVip() ? null : bgo.getDrawable(this.mContext, b.h.ic_arrow_right_15dp), null);
        this.drl.setTextColor(T.isDark ? getResources().getColor(b.f.textColorBlackTint) : getResources().getColor(b.f.textColorWhite));
        a(this.drn, T.isDark);
        a(this.dro, T.isDark);
        a(this.drp, T.isDark);
        this.drq.pd(this.dqP.level);
        this.drs.fz(isVip());
        if (this.dqP.isCanUpLevel) {
            this.drq.aBy();
        }
        aBs();
        aBt();
        aBu();
    }

    private void a(UserExtraInfoView userExtraInfoView, boolean z) {
        int color;
        int color2;
        int color3;
        Resources resources = getResources();
        TextView primaryView = userExtraInfoView.getPrimaryView();
        if (z) {
            color = resources.getColor(b.f.textColorBlackTint);
        } else {
            color = resources.getColor(b.f.textColorWhite);
        }
        primaryView.setTextColor(color);
        TextView secondaryView = userExtraInfoView.getSecondaryView();
        if (z) {
            color2 = resources.getColor(b.f.textColorBlackTint);
        } else {
            color2 = resources.getColor(b.f.textColorWhite);
        }
        secondaryView.setTextColor(color2);
        TextView tertiaryView = userExtraInfoView.getTertiaryView();
        if (z) {
            color3 = resources.getColor(b.f.textColorBlackTint);
        } else {
            color3 = resources.getColor(b.f.textColorWhite);
        }
        tertiaryView.setTextColor(color3);
    }

    private void ZR() {
        this.drq.setOnClickOpenVipListener(new View.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$c$k4-dgzX1bLQOF7biHEpv_J1EiL4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                c.this.aG(view);
            }
        });
        this.drq.setOnClickVipPrivilegeListener(new View.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$c$urGCz_CnjXy0PPBeE9eCNKR1OCs
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                c.this.bJ(view);
            }
        });
        this.drr.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$c$BXOTkBPJ8tcPjNyzEeKY0JWe3cs
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                c.this.aF(view);
            }
        });
        this.drm.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$c$uFHEDy7_w8LatYPGJi0preJCQdo
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                c.this.cH(view);
            }
        });
        this.drs.setOnClickTodayAmwayListener(new View.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$c$_UbGkgkVjD41i-q1nA271qyhfQc
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                c.this.cG(view);
            }
        });
        this.drs.setOnClickHistoryAmwayListener(new View.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$c$B66XYCgOwCvCo9DEMcTeSdvo2W0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                c.this.cF(view);
            }
        });
        this.drp.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$c$PLyI8RqOYaXu6mDjxn44YCt_gpk
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                c.this.cE(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aG(View view) {
        if (isVip()) {
            aBo();
        } else {
            aBq();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bJ(View view) {
        atr.XL().eA("/user/vip_detail").p("vipLevel", this.dqP.level).cn(this.mContext);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aF(View view) {
        if (!isVip()) {
            aBv();
        } else {
            aBn();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cH(View view) {
        if (isVip()) {
            return;
        }
        atr.XL().eA("/user/vip_detail").p("vipLevel", this.dqP.level).cn(this.mContext);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cG(View view) {
        if (!isVip()) {
            aBv();
        } else {
            atr.XL().eA("/information/dailyAmwayDetail").Q(com.mimikko.mimikkoui.information_feature.b.chN, this.dru.getDayRecommendId()).jm(268468224).bh(b.a.activity_open_enter, b.a.activity_open_exit).cn(getActivity());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cF(View view) {
        if (isVip()) {
            atr.XL().eA("/information/dailyAmwayList").cn(getActivity());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cE(View view) {
        if (isVip()) {
            if (this.dqP.invitationCodeCount <= 0) {
                bht.K(this.mContext, b.q.invite_code_none);
            } else {
                if (this.drv) {
                    return;
                }
                aBp();
            }
        }
    }

    private void aBn() {
        act();
        com.mimikko.common.network.a.a(this.dmn.aCI(), new com.mimikko.common.network.c<com.mimikko.common.bean.c<bll>>() { // from class: com.mimikko.user.function.main.c.1
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.c<bll> cVar) {
                bgl.d(c.TAG, "rollReward onSuccess: " + cVar);
                if (c.this.isDestroyed()) {
                    return;
                }
                bll value = cVar.getValue();
                if (value.success) {
                    c.this.dqP.rollNum--;
                    bma.aCU().a(c.this.dqP);
                    c.this.dismissDialog();
                    bfz atM = new bfz.a(c.this.getActivity()).nR(b.h.ic_prompt_success_100dp).eJ(false).n(c.this.getString(b.q.vip_lotter_success_tip_msg, value.description)).a(b.q.confirm, (DialogInterface.OnClickListener) null).atM();
                    atM.show();
                    c.this.mDialog = atM;
                    if (!TextUtils.isEmpty(value.cover)) {
                        int dip2px = bgt.dip2px(c.this.mContext, 100.0f);
                        com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().a(c.this.mContext, value.cover, atM.atK(), dip2px, dip2px);
                    }
                    c.this.dqQ.fy(true);
                    return;
                }
                c.this.pb(1);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                super.cE(z);
                if (z) {
                    return;
                }
                c.this.aBw();
            }
        }, az(FragmentEvent.DESTROY));
    }

    private void aBo() {
        act();
        com.mimikko.common.network.a.a(this.dmn.aCK(), new com.mimikko.common.network.c<com.mimikko.common.bean.c<Boolean>>() { // from class: com.mimikko.user.function.main.c.2
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.c<Boolean> cVar) {
                bht.a(c.this.mContext, cVar.getValue().booleanValue() ? "升级成功~" : "升级失败~");
                if (c.this.isDestroyed()) {
                    return;
                }
                if (cVar.getValue().booleanValue()) {
                    c.this.drw = true;
                    c.this.act();
                    c.this.dqQ.fx(true);
                    c.this.drq.aBz();
                    return;
                }
                c.this.dismissDialog();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                super.cE(z);
                if (z) {
                    return;
                }
                c.this.dismissDialog();
            }
        }, az(FragmentEvent.DESTROY));
    }

    private void aBp() {
        com.mimikko.common.network.a.a(this.dmn.lt("Vip"), new com.mimikko.common.network.c<com.mimikko.common.bean.c<InvitationCode>>(getContext()) { // from class: com.mimikko.user.function.main.c.3
            @Override // com.mimikko.common.network.c
            public void onStart() {
                c.this.drv = true;
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.c<InvitationCode> cVar) {
                if (cVar != null) {
                    c.this.a(cVar.getValue());
                    UserVipInfo userVipInfo = c.this.dqP;
                    userVipInfo.invitationCodeCount--;
                    bma.aCU().a(c.this.dqP);
                    c.this.aBu();
                }
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                c.this.drv = false;
            }
        }, az(FragmentEvent.DESTROY));
    }

    @Override // def.bfw
    /* renamed from: ahz */
    public void and() {
        if (this.dqP == null || this.dqP.isEmpty()) {
            act();
        }
        this.dqQ.fx(false);
    }

    private void aBq() {
        atr.XL().eA("/store/shopcenter").Q("WhichPage", "Vip").cn(getActivity());
    }

    private void aBr() {
        this.drs.a(this.dru);
    }

    private void aBs() {
        if (isVip()) {
            VipPrivilegeItem U = bmc.U(this.mContext, this.dqP.level);
            int i = bmc.hr(this.mContext).level;
            int i2 = U.level < i ? (U.remarkDays - this.dqP.activeDays) + 1 : 0;
            UserExtraInfoView userExtraInfoView = this.drn;
            int i3 = b.q.how_day;
            Object[] objArr = new Object[1];
            objArr[0] = Integer.valueOf(this.dqP == null ? 0 : this.dqP.activeDays);
            userExtraInfoView.setPrimaryText(getString(i3, objArr));
            this.drn.setSecondaryText(getString(b.q.vip_active_day_dsc));
            if (this.dqP.level == i) {
                this.drn.setTertiaryText(b.q.vip_subtitle_max_level);
                return;
            } else if (!this.dqP.isCanUpLevel) {
                this.drn.setTertiaryText(getString(b.q.vip_upgrade_dist_day, Integer.valueOf(i2)));
                return;
            } else {
                this.drn.setTertiaryText(b.q.vip_upgrade_dist_ready);
                return;
            }
        }
        this.drn.setPrimaryText(getString(b.q.add_percent, 0));
        this.drn.setSecondaryText(getString(b.q.vip_coin));
        this.drn.setTertiaryText(getString(b.q.vip_detail_extra_coins_desc_no_add));
    }

    private void aBt() {
        if (isVip()) {
            this.dro.setPrimaryText(getString(b.q.how_pieces, Integer.valueOf(this.dqP.resignTimes)));
            this.dro.setSecondaryText(getString(b.q.resgin_card));
            this.dro.setTertiaryText(getString(b.q.next_resign_card_get_time, bgs.format(new Date(this.dqP.resignNextGetTime))));
        } else {
            this.dro.setPrimaryText(getString(b.q.add_percent, 0));
            this.dro.setSecondaryText(getString(b.q.vip_love));
            this.dro.setTertiaryText(getString(b.q.vip_detail_extra_love_desc_no_add));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aBu() {
        if (isVip()) {
            this.drp.setPrimaryText(getString(b.q.several, Integer.valueOf(Math.max(this.dqP.invitationCodeCount, 0))));
            this.drp.setSecondaryText(getString(b.q.invite_code));
            this.drp.setTertiaryText(getString(b.q.click_creat_invitation_code));
        } else {
            this.drp.setPrimaryText(getString(b.q.add_percent, 0));
            this.drp.setSecondaryText(getString(b.q.vip_exp));
            this.drp.setTertiaryText(getString(b.q.vip_detail_extra_exp_desc_no_add));
        }
    }

    private boolean isVip() {
        return this.dqP.level > 0;
    }

    @Override // com.mimikko.user.function.main.b.InterfaceC0098b
    public void aBa() {
        this.dqP = this.dqQ.aBg();
        if (this.drw) {
            this.drw = false;
            pc(this.dqP.level);
        }
        aBm();
    }

    @Override // com.mimikko.user.function.main.b.InterfaceC0098b
    public void aBb() {
        dismissDialog();
    }

    @Override // com.mimikko.user.function.main.b.InterfaceC0098b
    public void aBc() {
        this.dqP = this.dqQ.aBg();
        aBm();
    }

    private void aBv() {
        dismissDialog();
        this.mDialog = new bfz.a(getActivity()).nR(b.h.ic_vip_dialog_tip_img).nO(b.q.vip_open_vip_privilege_tip_msg).a(b.q.open_vip, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$c$-hBXFjsT_823DAOfKFltlsHR5QM
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                c.this.s(dialogInterface, i);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void s(DialogInterface dialogInterface, int i) {
        aBq();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pb(int i) {
        dismissDialog();
        this.mDialog = new bfz.a(getActivity()).nR(b.h.ic_vip_dialog_tip_img).n(getString(b.q.msg_vip_lotter_count_none, Integer.valueOf(i))).a(b.q.know, (DialogInterface.OnClickListener) null).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aBw() {
        dismissDialog();
        this.mDialog = new bfz.a(getActivity()).nR(b.h.ic_prompt_network_failed_100dp).nO(b.q.vip_lotter_failed_tip_msg).a(b.q.confirm, (DialogInterface.OnClickListener) null).atN();
    }

    private void pc(int i) {
        dismissDialog();
        this.mDialog = new bfz.a(getActivity()).nR(b.h.ic_prompt_success_100dp).n(getString(b.q.msg_vip_upgrade_succcess, Integer.valueOf(i))).a(b.q.know, (DialogInterface.OnClickListener) null).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(InvitationCode invitationCode) {
        View inflate = getLayoutInflater().inflate(b.l.dialog_invitation, (ViewGroup) null, false);
        TextView textView = (TextView) inflate.findViewById(b.i.invitation_code);
        final String invitationCodeId = invitationCode.getInvitationCodeId();
        textView.setText(String.valueOf(invitationCodeId));
        q(invitationCodeId, false);
        this.mDialog = new bfz.a(getActivity()).bW(inflate).eJ(false).a(b.q.copy, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$c$4ZNdBEaaDhb1Q5V2vrwc7Eu8j98
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                c.this.e(invitationCodeId, dialogInterface, i);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void e(String str, DialogInterface dialogInterface, int i) {
        q(str, true);
        dialogInterface.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void act() {
        this.mDialog = bfy.fU(this.mContext);
    }

    private void q(String str, boolean z) {
        bgp.W(this.mContext, str);
        if (z) {
            bht.ad(this.mContext, getString(b.q.copy_success));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void dismissDialog() {
        if (this.mDialog != null && this.mDialog.isShowing()) {
            this.mDialog.dismiss();
        }
        this.mDialog = null;
    }

    @Override // def.bjq, def.bfw, android.support.v4.app.Fragment
    public void onDestroyView() {
        dismissDialog();
        super.onDestroyView();
    }

    @Override // def.bjq, android.support.v4.app.Fragment
    public void onResume() {
        super.onResume();
        bgl.d(TAG, "onResume: ");
        if (com.mimikko.common.b.Xm()) {
            bgl.d(TAG, "onResume: requestVipInfo");
            if (atI()) {
                act();
                this.dqQ.fx(true);
            }
        }
    }
}
