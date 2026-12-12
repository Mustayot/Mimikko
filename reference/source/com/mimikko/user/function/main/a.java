package com.mimikko.user.function.main;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import com.bumptech.glide.d;
import com.bumptech.glide.load.DecodeFormat;
import com.bumptech.glide.request.g;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.common.bean.e;
import com.mimikko.common.utils.AutoAdapter;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import com.mimikko.user.b;
import com.mimikko.user.beans.UserInformation;
import com.mimikko.user.beans.UserVipInfo;
import com.mimikko.user.beans.UserVipSampleInfo;
import com.mimikko.user.beans.models.UserEntity;
import com.mimikko.user.function.main.b;
import com.mimikko.user.widget.UserExtraInfoView;
import com.trello.rxlifecycle2.android.FragmentEvent;
import def.atf;
import def.ati;
import def.atr;
import def.bec;
import def.bed;
import def.bee;
import def.bfz;
import def.bgl;
import def.bgo;
import def.bgp;
import def.bgr;
import def.bgs;
import def.bgw;
import def.bhm;
import def.bhs;
import def.bht;
import def.bja;
import def.bjq;
import def.blo;
import def.blr;
import def.bma;
import def.ij;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* compiled from: MinePageFragment.java */
/* loaded from: classes.dex */
public class a extends bjq implements BaseQuickAdapter.OnItemClickListener, b.InterfaceC0098b {
    private static final String TAG = "MinePageFragment";
    public static final String dqx = "path_logout";
    private static final int dqy = 200;
    private blo dmn;
    private ImageView dqA;
    private TextView dqB;
    private ImageView dqC;
    private UserExtraInfoView dqD;
    private UserExtraInfoView dqE;
    private UserExtraInfoView dqF;
    private UserExtraInfoView dqG;
    private RecyclerView dqH;
    private View dqI;
    private TextView dqJ;
    private TextView dqK;
    private View dqL;
    private RecyclerView dqM;
    private C0097a dqN;
    private boolean dqO;
    private UserVipInfo dqP;
    b.a dqQ;
    private TextView dqz;
    private Dialog mDialog;

    @Override // com.mimikko.user.function.main.b.InterfaceC0098b
    public void aBb() {
    }

    public static a aAU() {
        return new a();
    }

    @Override // def.bfv
    protected int getLayoutId() {
        return b.l.fragment_mine_page;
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
        List asList = Arrays.asList(new b(b.h.ic_mine_card_useridcard_40dp, b.q.mine_page_card_title_user_info, "/user/info"), new b(b.h.ic_mine_card_award_40dp, b.q.mine_page_card_title_my_award, com.mimikko.user.c.dlw), new b(b.h.ic_mine_card_safe_40dp, b.q.mine_page_card_title_account_bind, "/user/securitycenter"), new b(b.h.ic_mine_card_invite_40dp, b.q.mine_page_card_title_invite_friends, "/user/invitefriends"), new b(b.h.ic_mine_card_customskin_40dp, b.q.mine_page_card_title_custom_skin, "/user/skin/seleted"), new b(b.h.ic_mine_card_feedback_40dp, b.q.mine_page_card_title_feedback, "/user/feedback"), new b(b.h.ic_mine_card_logout_40dp, b.q.mine_page_card_title_logout, dqx));
        this.dqN = new C0097a();
        this.dqN.addAll(asList);
        this.dqN.setOnItemClickListener(this);
        this.dqP = this.dqQ.aBg();
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
    }

    @Override // def.bjq, def.bfw, android.support.v4.app.Fragment
    public void onViewCreated(@NonNull View view, @Nullable Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.dmn = (blo) com.mimikko.common.network.a.cl(this.mContext).create(blo.class);
        ViewGroup viewGroup = (ViewGroup) view.findViewById(b.i.main_content);
        viewGroup.setPadding(viewGroup.getPaddingLeft(), bhm.fn(this.mContext), viewGroup.getPaddingRight(), viewGroup.getPaddingBottom());
        this.dqL = view.findViewById(b.i.header_bg);
        this.dqz = (TextView) view.findViewById(b.i.share_card_btn);
        this.dqA = (ImageView) view.findViewById(b.i.user_avatar);
        this.dqA.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$a$aVHu__-hio5nx2WVnsq0dLVc9dk
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                a.this.bx(view2);
            }
        });
        this.dqB = (TextView) view.findViewById(b.i.user_name);
        this.dqC = (ImageView) view.findViewById(b.i.user_name_profile);
        this.dqD = (UserExtraInfoView) view.findViewById(b.i.extra_info_days);
        this.dqE = (UserExtraInfoView) view.findViewById(b.i.extra_info_coins);
        this.dqF = (UserExtraInfoView) view.findViewById(b.i.extra_info_level);
        this.dqG = (UserExtraInfoView) view.findViewById(b.i.extra_info_exp);
        this.dqH = (RecyclerView) view.findViewById(b.i.rlv_user_titles);
        this.dqH.setLayoutManager(new LinearLayoutManager(this.mContext, 0, false));
        this.dqI = view.findViewById(b.i.user_vip_content);
        this.dqJ = (TextView) view.findViewById(b.i.user_vip_level);
        this.dqK = (TextView) view.findViewById(b.i.user_vip_expire_time);
        this.dqM = (RecyclerView) view.findViewById(b.i.function_list);
        this.dqM.setLayoutManager(new GridLayoutManager(this.mContext, 4));
        this.dqM.setAdapter(this.dqN);
        int skinThemeColor = bja.auY().getSkinThemeColor();
        bhs.a((View) this.dqz, bgr.s(R.attr.state_pressed, skinThemeColor, bgr.nV(skinThemeColor)));
        this.dqz.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.user.function.main.a.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                bht.a(a.this.mContext, "you click SharedCardBtn");
            }
        });
        this.dqL.setBackground(new LayerDrawable(new Drawable[]{new ColorDrawable(ContextCompat.getColor(this.mContext, bja.auY().avd() ? b.f.toolbarBackgroundCustom : b.f.colorPrimary)), getResources().getDrawable(b.h.img_user_center_bg_chara)}));
        if (!bma.aCU().Xq()) {
            if (getActivity() != null) {
                getActivity().finish();
            }
        } else {
            kQ(bma.aCU().avA());
            aAW();
            b(this.dqQ.aBi());
            aAY();
            aeq();
            this.dqM.post(new Runnable() { // from class: com.mimikko.user.function.main.-$$Lambda$a$bLdqTkUwY3OA_QhK5QYzwNYMWQo
                @Override // java.lang.Runnable
                public final void run() {
                    a.this.aBd();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bx(View view) {
        aAZ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aBd() {
        blr.u((Activity) this.mContext);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void kQ(String str) {
        d.a(this).aO(str).b(new g().cX(500).b(DecodeFormat.PREFER_RGB_565).Av().AD().cU(b.h.default_avatar)).a(this.dqA);
    }

    private boolean aAV() {
        UserEntity aCW = bma.aCU().aCW();
        return (aCW == null || aCW.isModifyUserName()) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aAW() {
        final String userName = bma.aCU().getUserName();
        if (aAV()) {
            this.dqB.setText(b.q.setting_user_name);
            this.dqC.setImageResource(b.h.ic_profile_user);
            this.dqO = false;
        } else {
            this.dqB.setText(userName);
            this.dqC.setImageResource(b.h.ic_btn_copy_14dp);
            this.dqO = true;
        }
        this.dqB.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$a$Pi37Bswrz3RzC1fU0v8FdWQWJlw
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                a.this.cD(view);
            }
        });
        this.dqC.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$a$4K-hgZyJMYjj77pEO9YbB0EAWWY
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                a.this.c(userName, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cD(View view) {
        if (this.dqO) {
            return;
        }
        aAX();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(String str, View view) {
        if (this.dqO) {
            bgp.W(this.mContext, str);
            bht.K(this.mContext, b.q.msg_copy_id_suc);
        } else {
            aAX();
        }
    }

    private void aAX() {
        View inflate = View.inflate(this.mContext, b.l.dialog_setting_user_id, null);
        ((TextView) inflate.findViewById(b.i.setting_user_id_count)).setTextColor(bja.auY().getSkinThemeColor());
        final EditText editText = (EditText) inflate.findViewById(b.i.setting_user_id);
        editText.requestFocus();
        this.mDialog = new bfz.a(this.mContext).nM(b.q.setting_user_id).bW(inflate).a(b.q.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$a$O6ju_b9izqfuqh0pukLrGl-e8qE
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                a.this.b(editText, dialogInterface, i);
            }
        }).b(b.q.cancel, (DialogInterface.OnClickListener) null).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.user.function.main.-$$Lambda$a$2a9UDQRE4dK0Mq3RtYG8jneo4k0
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                a.this.m(dialogInterface);
            }
        }).atN();
        if (this.mDialog.getWindow() != null) {
            this.mDialog.getWindow().clearFlags(131080);
            this.mDialog.getWindow().setSoftInputMode(4);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(EditText editText, DialogInterface dialogInterface, int i) {
        kR(editText.getText().toString());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void m(DialogInterface dialogInterface) {
        this.mDialog = null;
    }

    private void kR(String str) {
        if (TextUtils.isEmpty(str)) {
            bht.a(this.mContext, "用户名称不能为空！");
        } else {
            com.mimikko.common.network.a.a(this.dmn.lu(str), new com.mimikko.common.network.c<UserEntity>() { // from class: com.mimikko.user.function.main.a.2
                @Override // com.mimikko.common.network.c
                /* renamed from: a, reason: merged with bridge method [inline-methods] */
                public void onSuccess(UserEntity userEntity) {
                    String id = userEntity.getId();
                    bma.aCU().lC(id);
                    bma.aCU().fD(userEntity.isModifyUserName());
                    a.this.aAW();
                    com.mimikko.common.utils.eventbus.a.XT().h(atf.bIb, id);
                }
            }, az(FragmentEvent.DESTROY));
        }
    }

    private void b(UserInformation userInformation) {
        if (userInformation == null) {
            return;
        }
        bE(userInformation.getTitleList());
        Date ie = bgs.ie(userInformation.getCreationTime());
        if (ie != null) {
            Calendar calendar = Calendar.getInstance();
            calendar.setTime(ie);
            int e = bgs.e(calendar, Calendar.getInstance());
            this.dqD.setPrimaryText(String.valueOf(e >= 0 ? Integer.valueOf(e) : "0"));
        }
        this.dqD.setSecondaryText(b.q.mine_page_extra_info_days);
        this.dqE.setPrimaryText(String.valueOf(userInformation.getCoins()));
        this.dqE.setSecondaryText(b.q.mine_page_extra_info_coins);
        this.dqF.setPrimaryText(String.valueOf(userInformation.getLevel()));
        this.dqF.setSecondaryText(b.q.mine_page_extra_info_level);
        this.dqG.setPrimaryText(String.valueOf(userInformation.getExp()));
        this.dqG.setSecondaryText(b.q.mine_page_extra_info_exp);
    }

    private void bE(@NonNull List<e> list) {
        this.dqH.setVisibility(list.isEmpty() ? 8 : 0);
        AutoAdapter.a.cp(this.mContext).ag(list).jq(b.l.item_user_title_icon).b(b.i.image, new ij() { // from class: com.mimikko.user.function.main.-$$Lambda$a$UeYBAU0rk0-qTf_fogdTrM0u0Tw
            @Override // def.ij
            public final void accept(Object obj) {
                a.this.f((Map.Entry) obj);
            }
        }).a(this.dqH).XQ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f(Map.Entry entry) {
        com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().b(this.mContext, ((e) entry.getKey()).getValue(), (ImageView) entry.getValue());
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIc, XW = EventThread.MAIN_THREAD)
    public void ef(boolean z) {
        UserInformation aCX = bma.aCU().aCX();
        if (aCX != null) {
            bE(aCX.getTitleList());
        }
    }

    public void aAY() {
        this.dqI.setVisibility((this.dqP == null || this.dqP.level <= 0) ? 8 : 0);
        if (this.dqP == null || this.dqP.level <= 0) {
            return;
        }
        this.dqJ.setText(getString(b.q.mine_page_vip_level_text, Integer.valueOf(this.dqP.level)));
        this.dqK.setText(getString(b.q.mine_page_vip_expire_time_text, bgs.a(this.mContext, new Date(this.dqP.expireTime), b.q.mine_page_vip_expire_time_format)));
    }

    private void aAZ() {
        bee.a(this.mContext, new bed<ArrayList<AlbumFile>>() { // from class: com.mimikko.user.function.main.a.3
            @Override // def.bed
            public void onCancel(int i, String str) {
            }

            @Override // def.bed
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public void i(int i, ArrayList<AlbumFile> arrayList) {
                ArrayList arrayList2 = new ArrayList();
                if (arrayList.size() > 0) {
                    Iterator<AlbumFile> it = arrayList.iterator();
                    while (it.hasNext()) {
                        arrayList2.add(it.next().getPath());
                    }
                    bec.a((Activity) a.this.mContext, (String) arrayList2.get(0), bgw.e(bgw.asm(), ati.bJx), 200, 200, 1, 1);
                }
            }
        });
    }

    @Override // android.support.v4.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i != 200 || intent == null) {
            return;
        }
        final String p = bec.p(intent);
        bgl.d(TAG, "onActivityResult: avatarPath=" + p);
        try {
            com.mimikko.common.network.a.a(this.dmn.a(com.mimikko.common.network.a.N(new File(p)), bgw.getName(p), true), new com.mimikko.common.network.c<com.mimikko.common.bean.c<UserInformation>>(this.mContext) { // from class: com.mimikko.user.function.main.a.4
                @Override // com.mimikko.common.network.c
                /* renamed from: a, reason: merged with bridge method [inline-methods] */
                public void onSuccess(com.mimikko.common.bean.c<UserInformation> cVar) {
                    UserInformation value = cVar.getValue();
                    bgl.d(a.TAG, "onActivityResult onSuccess: information=" + value);
                    if (value == null || TextUtils.isEmpty(value.getAvatarUrl())) {
                        return;
                    }
                    String avatarUrl = value.getAvatarUrl();
                    a.this.kQ(avatarUrl);
                    bma.aCU().lB(avatarUrl);
                    com.mimikko.common.utils.eventbus.a.XT().h(atf.bHZ, avatarUrl);
                }

                @Override // com.mimikko.common.network.c
                public void cE(boolean z) {
                    super.cE(z);
                    bgw.deleteFile(p);
                    if (z) {
                        return;
                    }
                    bht.K(a.this.mContext, b.q.user_info_avatar_change_failed);
                }
            }, az(FragmentEvent.DESTROY));
        } catch (Exception e) {
            bgl.e(TAG, "onActivityResult: avatarPath=" + p, e);
        }
    }

    @Override // def.bfw
    /* renamed from: ahz */
    public void and() {
        this.dqQ.fy(false);
        com.mimikko.common.network.a.a(this.dmn.aCB(), new com.mimikko.common.network.c<com.mimikko.common.bean.c<UserVipSampleInfo>>() { // from class: com.mimikko.user.function.main.a.5
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.c<UserVipSampleInfo> cVar) {
                if (cVar == null || cVar.getValue() != null) {
                    return;
                }
                bgl.d(a.TAG, "fetchData getUserVipSampleInfo onSuccess: info=" + cVar);
                long m348if = bgs.m348if(cVar.getValue().expireTime);
                a.this.dqP = a.this.dqQ.aBg();
                if (cVar.getValue().vipLevel != a.this.dqP.level || a.this.dqP.expireTime != m348if) {
                    bgl.d(a.TAG, "fetchData getUserVipSampleInfo onSuccess: mUserVipInfo=" + a.this.dqP);
                    a.this.dqP.level = cVar.getValue().vipLevel;
                    a.this.dqP.expireTime = m348if;
                    a.this.aAY();
                }
                com.mimikko.common.b.cA(cVar.getValue().vipLevel > 0);
                com.mimikko.common.b.bW(System.currentTimeMillis());
            }
        });
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
    public void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        b item = this.dqN.getItem(i);
        if (item == null) {
            return;
        }
        if (TextUtils.equals(item.path, dqx)) {
            this.mDialog = new bfz.a(this.mContext).nR(b.h.ic_prompt_warning_100dp).nO(b.q.loginout_tip).b(b.q.cancel, (DialogInterface.OnClickListener) null).a(b.q.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.main.-$$Lambda$a$vT1RZzMTAyN_wobROKvGol4WxGU
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    a.r(dialogInterface, i2);
                }
            }).atN();
        } else {
            atr.XL().eA(item.path).o(this.mContext, 300);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void r(DialogInterface dialogInterface, int i) {
        bgl.d(TAG, " onItemClick exit login");
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bHY, (Object) true);
    }

    @Override // def.bjq, android.support.v4.app.Fragment
    public void onDestroy() {
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
        if (this.mDialog != null && this.mDialog.isShowing()) {
            this.mDialog.dismiss();
        }
        this.mDialog = null;
        super.onDestroy();
    }

    @Override // com.mimikko.user.function.main.b.InterfaceC0098b
    public void aBa() {
        this.dqP = this.dqQ.aBg();
        aAY();
    }

    @Override // com.mimikko.user.function.main.b.InterfaceC0098b
    public void aBc() {
        b(this.dqQ.aBi());
    }

    public void aeq() {
        int color;
        boolean avd = bja.auY().avd();
        if (avd) {
            color = getResources().getColor(b.f.textColorBlackTint_custom);
        } else {
            color = getResources().getColor(b.f.textColorBlackTint);
        }
        this.dqD.getPrimaryView().setTextColor(color);
        this.dqD.getSecondaryView().setTextColor(color);
        this.dqE.getPrimaryView().setTextColor(color);
        this.dqE.getSecondaryView().setTextColor(color);
        this.dqG.getPrimaryView().setTextColor(color);
        this.dqG.getSecondaryView().setTextColor(color);
        this.dqF.getPrimaryView().setTextColor(color);
        this.dqF.getSecondaryView().setTextColor(color);
        this.dqL.setVisibility(avd ? 8 : 0);
    }

    /* compiled from: MinePageFragment.java */
    /* loaded from: classes2.dex */
    static class b {
        public int bVH;
        public int iconResId;
        public String path;

        public b(int i, int i2, String str) {
            this.iconResId = i;
            this.bVH = i2;
            this.path = str;
        }
    }

    /* compiled from: MinePageFragment.java */
    /* renamed from: com.mimikko.user.function.main.a$a, reason: collision with other inner class name */
    /* loaded from: classes2.dex */
    static class C0097a extends BaseRecyclerAdapter<b> {
        int cvG;

        public C0097a() {
            super(b.l.item_mine_page_fun_card);
            this.cvG = bja.auY().getSkinThemeColor();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.chad.library.adapter.base.BaseQuickAdapter
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void convert(BaseViewHolder baseViewHolder, b bVar) {
            TextView textView = (TextView) baseViewHolder.getView(b.i.item_title);
            textView.setText(bVar.bVH);
            textView.setTag(Integer.valueOf(bVar.bVH));
            if (bVar.iconResId != 0) {
                textView.setCompoundDrawablesWithIntrinsicBounds((Drawable) null, bgo.getDrawable(textView.getContext(), bVar.iconResId), (Drawable) null, (Drawable) null);
            }
            bhs.a(textView, this.cvG);
        }
    }
}
