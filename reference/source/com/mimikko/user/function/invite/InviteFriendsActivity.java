package com.mimikko.user.function.invite;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.support.v4.content.res.ResourcesCompat;
import android.support.v4.graphics.drawable.DrawableCompat;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.common.bean.f;
import com.mimikko.common.network.c;
import com.mimikko.mimikkoui.ui_toolkit_library.button.StateButton;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.user.adapter.ExchangeInviteAdapter;
import com.mimikko.user.b;
import com.mimikko.user.beans.InvitationCode;
import com.mimikko.user.beans.InviteExchangeItem;
import com.mimikko.user.beans.InviteExchangeResponse;
import com.mimikko.user.beans.UserInvitationExchange;
import com.mimikko.user.function.invite.InviteFriendsActivity;
import com.mimikko.user.function.invite.a;
import def.bfz;
import def.bht;
import def.blo;
import def.bly;
import def.ff;
import def.ib;
import def.jr;
import io.reactivex.disposables.CompositeDisposable;
import io.reactivex.functions.Consumer;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;

@ff(path = "/user/invitefriends")
/* loaded from: classes2.dex */
public class InviteFriendsActivity extends MvpActivity<b> implements a.InterfaceC0095a {
    private blo dmG;
    private TextView dpA;
    private TextView dpB;
    private View dpC;
    private StateButton dpD;
    private ExchangeInviteAdapter dpH;
    private RecyclerView dpx;
    private int dpz;
    private int skinThemeColor;
    private int dlC = 0;
    private int dpy = 0;
    private List<String> dpE = new ArrayList();
    private List<InviteExchangeItem> dpF = new ArrayList();
    protected CompositeDisposable cWK = new CompositeDisposable();
    private boolean dpG = true;
    private c dpI = new AnonymousClass1(this);
    private c dpJ = new c<com.mimikko.common.bean.c<Integer>>(this) { // from class: com.mimikko.user.function.invite.InviteFriendsActivity.2
        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
            InviteFriendsActivity.this.cWK.add(XI());
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(com.mimikko.common.bean.c<Integer> cVar) {
            if (cVar == null || cVar.getValue() == null) {
                return;
            }
            InviteFriendsActivity.this.oX(cVar.getValue().intValue());
        }
    };
    private c dpK = new c<f<InviteExchangeItem>>(this) { // from class: com.mimikko.user.function.invite.InviteFriendsActivity.3
        @Override // com.mimikko.common.network.c
        public void onStart() {
            InviteFriendsActivity.this.cWK.add(XI());
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(f<InviteExchangeItem> fVar) {
            if (fVar != null) {
                InviteFriendsActivity.this.dpF = fVar.getRows();
            }
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            com.mimikko.common.network.a.a(InviteFriendsActivity.this.dmG.aCE(), InviteFriendsActivity.this.dpL);
        }
    };
    private c<com.mimikko.common.bean.c<UserInvitationExchange>> dpL = new AnonymousClass4(this);

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: aAB, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_invite_friends;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.skinThemeColor = i;
        this.dpA.setTextColor(i);
        this.dpB.setTextColor(i);
        this.dpC.setBackgroundColor(i);
        this.dpD.setNormalBackgroundColor(i);
        this.dpD.setPressedBackgroundColor(i2);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        eP(true);
        ((TextView) kf(b.i.reward_header).findViewById(b.i.tv_header_label)).setText(b.q.reward);
        ((TextView) kf(b.i.reward_header).findViewById(b.i.tv_header_right)).setVisibility(8);
        this.dpB = (TextView) kf(b.i.invite_success_count);
        this.dpA = (TextView) kf(b.i.invitation_code_count);
        this.dpC = kf(b.i.reward_header).findViewById(b.i.iv_header_line);
        this.dpx = (RecyclerView) findViewById(b.i.invite_award_recyclerview);
        this.dpD = (StateButton) kf(b.i.creat_invite_code);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.dmG = (blo) com.mimikko.common.network.a.cl(this).create(blo.class);
        List ve = ib.c(this.dpF).d(new jr() { // from class: com.mimikko.user.function.invite.-$$Lambda$InviteFriendsActivity$5hEfmTo0U_ELaxkx5McixsR2Ads
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean a;
                a = InviteFriendsActivity.this.a((InviteExchangeItem) obj);
                return a;
            }
        }).ve();
        List<InviteExchangeItem> list = this.dpF;
        list.removeAll(ve);
        list.clear();
        this.dpH = new ExchangeInviteAdapter(this, b.l.item_invite_exchange, list, this.dlC);
        this.dpx.setAdapter(this.dpH);
        LinearLayoutManager linearLayoutManager = new LinearLayoutManager(this);
        linearLayoutManager.setOrientation(1);
        bly blyVar = new bly(getContext(), 1, b.h.ui_divider);
        this.dpx.setLayoutManager(linearLayoutManager);
        this.dpx.addItemDecoration(blyVar);
        this.dpz = ResourcesCompat.getColor(getResources(), b.f.bg_disable, getTheme());
        com.mimikko.common.network.a.a(this.dmG.cf(0, 1000), this.dpK);
        com.mimikko.common.network.a.a(this.dmG.ls("Normal"), this.dpJ);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean a(final InviteExchangeItem inviteExchangeItem) {
        return ib.c(this.dpE).d(new jr() { // from class: com.mimikko.user.function.invite.-$$Lambda$InviteFriendsActivity$LwOUWFZKDmbNkEzx467n0k0UrSo
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean a;
                a = InviteFriendsActivity.a(InviteExchangeItem.this, (String) obj);
                return a;
            }
        }).count() <= 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(InviteExchangeItem inviteExchangeItem, String str) {
        return str.contains(inviteExchangeItem.getName());
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        aX(this.dpD).subscribe(new Consumer() { // from class: com.mimikko.user.function.invite.-$$Lambda$InviteFriendsActivity$Ts__u4lzV6VyrtgqZ3JXgAu96wA
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                InviteFriendsActivity.this.bh(obj);
            }
        });
        this.dpH.setOnItemChildClickListener(new BaseQuickAdapter.OnItemChildClickListener() { // from class: com.mimikko.user.function.invite.-$$Lambda$InviteFriendsActivity$LJ7-6S16ocoxFKtHC793AFkSJio
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemChildClickListener
            public final void onItemChildClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                InviteFriendsActivity.this.p(baseQuickAdapter, view, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bh(Object obj) throws Exception {
        if (this.dpy > 0) {
            aAD();
        } else {
            aAC();
            bht.ad(this, getString(b.q.invita_code_finish));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void p(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        if (this.dpH.getItem(i).getNeedExchangeCount() <= this.dlC) {
            com.mimikko.common.network.a.a(this.dmG.lv(this.dpH.getItem(i).getUserInvitationExchangeId()), this.dpI);
        } else {
            bht.ad(this, getString(b.q.invita_friend_again));
        }
    }

    private void aAC() {
        this.dpD.setEnabled(false);
        DrawableCompat.setTint(this.dpD.getBackground(), this.dpz);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void oP(int i) {
        this.dlC = i;
        this.dpB.setText(String.valueOf(i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void oX(int i) {
        this.dpy = i;
        this.dpA.setText(String.valueOf(this.dpy));
        if (this.dlC > 0 && this.skinThemeColor != 0) {
            this.dpD.setPressedBackgroundColor(this.skinThemeColor);
            this.dpD.setNormalBackgroundColor(this.skinThemeColor);
        }
        if (this.dpy <= 0) {
            aAC();
        }
    }

    /* renamed from: com.mimikko.user.function.invite.InviteFriendsActivity$1, reason: invalid class name */
    class AnonymousClass1 extends c<com.mimikko.common.bean.c<InviteExchangeResponse>> {
        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
        }

        AnonymousClass1(Context context) {
            super(context);
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
            InviteFriendsActivity.this.cWK.add(XI());
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(com.mimikko.common.bean.c<InviteExchangeResponse> cVar) {
            if (cVar == null || cVar.getValue() == null) {
                return;
            }
            UserInvitationExchange userInvitationExchange = cVar.getValue().getUserInvitationExchange();
            InviteFriendsActivity.this.dpE = userInvitationExchange.getInvitationExchangeItems();
            if (!InviteFriendsActivity.this.dpG) {
                if (cVar.getValue().isSuccessful()) {
                    List list = InviteFriendsActivity.this.dpF;
                    Iterator it = list.iterator();
                    while (it.hasNext()) {
                        ((InviteExchangeItem) it.next()).setHasExchange(false);
                    }
                    for (String str : InviteFriendsActivity.this.dpE) {
                        Iterator it2 = list.iterator();
                        while (true) {
                            if (it2.hasNext()) {
                                InviteExchangeItem inviteExchangeItem = (InviteExchangeItem) it2.next();
                                if (Objects.equals(inviteExchangeItem.getName(), str)) {
                                    inviteExchangeItem.setHasExchange(true);
                                    break;
                                }
                            }
                        }
                    }
                    return;
                }
                return;
            }
            Collection<?> arrayList = new ArrayList<>();
            if (InviteFriendsActivity.this.dpE != null) {
                arrayList = ib.c(InviteFriendsActivity.this.dpF).d(new jr() { // from class: com.mimikko.user.function.invite.-$$Lambda$InviteFriendsActivity$1$ej2t7TddygX9ilUb2Ns9h-3Djf4
                    @Override // def.jr
                    public final boolean test(Object obj) {
                        boolean b;
                        b = InviteFriendsActivity.AnonymousClass1.this.b((InviteExchangeItem) obj);
                        return b;
                    }
                }).ve();
            }
            List list2 = InviteFriendsActivity.this.dpF;
            list2.removeAll(arrayList);
            Iterator it3 = list2.iterator();
            while (it3.hasNext()) {
                ((InviteExchangeItem) it3.next()).setHasExchange(true);
            }
            InviteFriendsActivity.this.dpH.setNewData(list2);
            InviteFriendsActivity.this.dpH.addData((Collection) arrayList);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ boolean b(final InviteExchangeItem inviteExchangeItem) {
            return ib.c(InviteFriendsActivity.this.dpE).d(new jr() { // from class: com.mimikko.user.function.invite.-$$Lambda$InviteFriendsActivity$1$IPgJr3pUrU2GNr1-14ol5bXmBU8
                @Override // def.jr
                public final boolean test(Object obj) {
                    boolean a;
                    a = InviteFriendsActivity.AnonymousClass1.a(InviteExchangeItem.this, (String) obj);
                    return a;
                }
            }).count() <= 0;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static /* synthetic */ boolean a(InviteExchangeItem inviteExchangeItem, String str) {
            return str.contains(inviteExchangeItem.getUserInvitationExchangeId());
        }
    }

    /* renamed from: com.mimikko.user.function.invite.InviteFriendsActivity$4, reason: invalid class name */
    class AnonymousClass4 extends c<com.mimikko.common.bean.c<UserInvitationExchange>> {
        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
        }

        AnonymousClass4(Context context) {
            super(context);
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
            InviteFriendsActivity.this.cWK.add(XI());
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(com.mimikko.common.bean.c<UserInvitationExchange> cVar) {
            if (cVar == null || cVar.getValue() == null) {
                return;
            }
            InviteFriendsActivity.this.oP(cVar.getValue().getInvitationCount());
            InviteFriendsActivity.this.dpB.setText(String.valueOf(InviteFriendsActivity.this.dlC));
            InviteFriendsActivity.this.dpE = cVar.getValue().getInvitationExchangeItems();
            if (!InviteFriendsActivity.this.dpG) {
                List list = InviteFriendsActivity.this.dpF;
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    ((InviteExchangeItem) it.next()).setHasExchange(false);
                }
                for (String str : InviteFriendsActivity.this.dpE) {
                    Iterator it2 = list.iterator();
                    while (true) {
                        if (it2.hasNext()) {
                            InviteExchangeItem inviteExchangeItem = (InviteExchangeItem) it2.next();
                            if (Objects.equals(inviteExchangeItem.getName(), str)) {
                                inviteExchangeItem.setHasExchange(true);
                                break;
                            }
                        }
                    }
                }
                return;
            }
            Collection<?> arrayList = new ArrayList<>();
            if (InviteFriendsActivity.this.dpE != null) {
                arrayList = ib.c(InviteFriendsActivity.this.dpF).d(new jr() { // from class: com.mimikko.user.function.invite.-$$Lambda$InviteFriendsActivity$4$_ShJyDJkiN0xaeTxz46KRaU1xLw
                    @Override // def.jr
                    public final boolean test(Object obj) {
                        boolean b;
                        b = InviteFriendsActivity.AnonymousClass4.this.b((InviteExchangeItem) obj);
                        return b;
                    }
                }).ve();
            }
            List list2 = InviteFriendsActivity.this.dpF;
            list2.removeAll(arrayList);
            Iterator it3 = list2.iterator();
            while (it3.hasNext()) {
                ((InviteExchangeItem) it3.next()).setHasExchange(true);
            }
            InviteFriendsActivity.this.dpH.setNewData(list2);
            InviteFriendsActivity.this.dpH.addData((Collection) arrayList);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ boolean b(final InviteExchangeItem inviteExchangeItem) {
            return ib.c(InviteFriendsActivity.this.dpE).d(new jr() { // from class: com.mimikko.user.function.invite.-$$Lambda$InviteFriendsActivity$4$W2kW6U53jnosGGr0m-AgvPyWOFg
                @Override // def.jr
                public final boolean test(Object obj) {
                    boolean a;
                    a = InviteFriendsActivity.AnonymousClass4.a(InviteExchangeItem.this, (String) obj);
                    return a;
                }
            }).count() <= 0;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static /* synthetic */ boolean a(InviteExchangeItem inviteExchangeItem, String str) {
            return str.contains(inviteExchangeItem.getUserInvitationExchangeId());
        }
    }

    /* renamed from: com.mimikko.user.function.invite.InviteFriendsActivity$5, reason: invalid class name */
    class AnonymousClass5 extends c<com.mimikko.common.bean.c<InvitationCode>> {
        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
        }

        AnonymousClass5(Context context) {
            super(context);
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
            InviteFriendsActivity.this.cWK.add(XI());
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(com.mimikko.common.bean.c<InvitationCode> cVar) {
            if (cVar != null) {
                try {
                    View inflate = InviteFriendsActivity.this.getLayoutInflater().inflate(b.l.dialog_invitation, (ViewGroup) null, false);
                    TextView textView = (TextView) inflate.findViewById(b.i.invitation_code);
                    final String invitationCodeId = cVar.getValue().getInvitationCodeId();
                    textView.setText(String.valueOf(invitationCodeId));
                    if (InviteFriendsActivity.this.isFinishing()) {
                        return;
                    }
                    new bfz.a(InviteFriendsActivity.this).bW(inflate).a(b.q.copy, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.invite.-$$Lambda$InviteFriendsActivity$5$IOFXbL2sGUUdBbDSEN5dng7VnTg
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i) {
                            InviteFriendsActivity.AnonymousClass5.this.d(invitationCodeId, dialogInterface, i);
                        }
                    }).atM().show();
                    InviteFriendsActivity.this.oX(InviteFriendsActivity.this.dpy - 1);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void d(String str, DialogInterface dialogInterface, int i) {
            InviteFriendsActivity.this.kJ(str);
            dialogInterface.dismiss();
        }
    }

    private void aAD() {
        com.mimikko.common.network.a.a(this.dmG.lt("Normal"), new AnonymousClass5(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void kJ(String str) {
        ((ClipboardManager) getApplicationContext().getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText("invitationcode", str));
        bht.ad(this, getString(b.q.copy_success));
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        if (this.cWK != null) {
            this.cWK.clear();
            this.cWK = null;
        }
        super.onDestroy();
    }
}
