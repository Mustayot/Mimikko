package com.mimikko.user.function.userinfo;

import android.text.TextUtils;
import android.view.View;
import android.widget.ImageView;
import com.mimikko.common.bean.e;
import com.mimikko.common.network.a;
import com.mimikko.common.network.c;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.user.beans.UserInformation;
import com.mimikko.user.beans.models.UserEntity;
import com.mimikko.user.function.userinfo.a;
import def.atf;
import def.bgl;
import def.bgs;
import def.big;
import def.bjm;
import def.blo;
import def.blw;
import def.bma;
import java.util.Calendar;
import java.util.Date;
import java.util.Map;

/* compiled from: UserInfoPresenter.java */
/* loaded from: classes.dex */
public class b extends big<a.InterfaceC0104a> implements a.b {
    private blo dmn;
    private String duA;
    private String duB;
    private String duC;
    private UserInformation duD;
    private c<com.mimikko.common.bean.c<UserInformation>> duF;
    private c<com.mimikko.common.bean.c<UserInformation>> duG;
    private final String TAG = "UserInfoPresenter";
    private boolean duE = false;

    @Override // def.big, def.bih
    /* renamed from: a, reason: avoid collision after fix types in other method and merged with bridge method [inline-methods] */
    public void ar(a.InterfaceC0104a interfaceC0104a) {
        super.ar((b) interfaceC0104a);
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
    }

    @Override // def.big, def.bih
    public void onDestroy() {
        super.onDestroy();
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
    }

    @Override // com.mimikko.user.function.userinfo.a.b
    public void aCt() {
        acl();
        this.duD = bma.aCU().hn(((a.InterfaceC0104a) this.cWJ).getContext());
        if (TextUtils.isEmpty(this.duD.getUserId())) {
            String userName = bma.aCU().getUserName();
            if (TextUtils.isEmpty(userName)) {
                ((a.InterfaceC0104a) this.cWJ).onFinish();
                return;
            }
            this.duD.setUserId(userName);
        }
        d(this.duD);
        bgl.d("UserInfoPresenter", " requestInitData mUserInformation = " + this.duD.toString());
        com.mimikko.common.network.a.a(this.dmn.aCD(), this.duF);
    }

    private void acl() {
        this.dmn = (blo) com.mimikko.common.network.a.cl(((a.InterfaceC0104a) this.cWJ).getContext()).create(blo.class);
        aAM();
        aCw();
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIc, XW = EventThread.MAIN_THREAD)
    public void ef(boolean z) {
        UserEntity aCW = bma.aCU().aCW();
        if (aCW == null || aCW.getExtraInfo() == null) {
            return;
        }
        ((a.InterfaceC0104a) this.cWJ).bG(aCW.getExtraInfo().getTitleList());
    }

    @Override // com.mimikko.user.function.userinfo.a.b
    public void h(Map.Entry<e, View> entry) {
        com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().b(((a.InterfaceC0104a) this.cWJ).getContext(), entry.getKey().getValue(), (ImageView) entry.getValue());
    }

    @Override // com.mimikko.user.function.userinfo.a.b
    public void lh(String str) {
        this.duA = str;
        ((a.InterfaceC0104a) this.cWJ).le(this.duA);
    }

    @Override // com.mimikko.user.function.userinfo.a.b
    public void li(String str) {
        this.duB = str;
        ((a.InterfaceC0104a) this.cWJ).lf(this.duB);
    }

    @Override // com.mimikko.user.function.userinfo.a.b
    public void g(Date date) {
        this.duC = bgs.a(date, bgs.cSX);
        ((a.InterfaceC0104a) this.cWJ).setBirthDay(this.duC);
    }

    @Override // com.mimikko.user.function.userinfo.a.b
    public void a(String str, String str2, String str3, String str4, String str5, String str6) {
        boolean b = b(str, str2, str3, str4, str5, str6);
        bjm.d("UserInfoPresenter", " user info is modify " + b);
        if (!b) {
            ((a.InterfaceC0104a) this.cWJ).onFinish();
            return;
        }
        ((a.InterfaceC0104a) this.cWJ).ach();
        if (this.duD != null) {
            this.duD.setUIName(str);
            this.duD.setSex(blw.aq(((a.InterfaceC0104a) this.cWJ).getContext(), str2));
            this.duD.setRegion(str3);
            this.duD.setIdentity(blw.ar(((a.InterfaceC0104a) this.cWJ).getContext(), str4));
            this.duD.setBirthday(str5);
            this.duD.setSignature(str6);
            c(this.duD);
        }
    }

    @Override // com.mimikko.user.function.userinfo.a.b
    public String aCu() {
        return this.duA;
    }

    @Override // com.mimikko.user.function.userinfo.a.b
    public String aCv() {
        return this.duB;
    }

    @Override // com.mimikko.user.function.userinfo.a.b
    public String getBirthday() {
        return this.duC;
    }

    @Override // com.mimikko.user.function.userinfo.a.b
    public boolean b(String str, String str2, String str3, String str4, String str5, String str6) {
        return (this.duD != null && str.equals(this.duD.getUIName()) && blw.aq(((a.InterfaceC0104a) this.cWJ).getContext(), str2) == this.duD.getSex() && str3.equals(this.duD.getRegion()) && blw.ar(((a.InterfaceC0104a) this.cWJ).getContext(), str4) == this.duD.getIdentity() && str5.equals(lj(this.duD.getBirthday())) && str6.equals(this.duD.getSignature()) && !this.duE) ? false : true;
    }

    private void aAM() {
        this.duF = new c<com.mimikko.common.bean.c<UserInformation>>(((a.InterfaceC0104a) this.cWJ).getContext()) { // from class: com.mimikko.user.function.userinfo.b.1
            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
            }

            @Override // com.mimikko.common.network.c
            public void onStart() {
                b.this.cWK.add(XI());
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.c<UserInformation> cVar) {
                ((a.InterfaceC0104a) b.this.cWJ).fB(true);
                UserInformation value = cVar.getValue();
                if (TextUtils.isEmpty(value.getBirthday())) {
                    value.setUIName(b.this.duD.getUIName());
                    value.setBirthday(b.this.duD.getBirthday());
                    value.setIdentity(b.this.duD.getIdentity());
                    b.this.duE = true;
                }
                b.this.duD = value;
                bgl.d("UserInfoPresenter", " initGetUserInfoObserver mUserInformation = " + b.this.duD);
                b.this.d(b.this.duD);
            }
        };
    }

    private void aCw() {
        this.duG = new c<com.mimikko.common.bean.c<UserInformation>>(((a.InterfaceC0104a) this.cWJ).getContext()) { // from class: com.mimikko.user.function.userinfo.b.2
            @Override // com.mimikko.common.network.c
            public void onStart() {
                b.this.cWK.add(XI());
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.c<UserInformation> cVar) {
                bgl.d("UserInfoPresenter", " initUpdateUserInfoObserver data = " + cVar.getValue());
                bma.aCU().f(cVar.getValue());
                ((a.InterfaceC0104a) b.this.cWJ).onFinish();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (b.this.cWJ != null) {
                    ((a.InterfaceC0104a) b.this.cWJ).aCo();
                }
            }
        };
    }

    private void c(UserInformation userInformation) {
        com.mimikko.common.network.a.a(this.dmn.g(new a.b(userInformation).XH()), this.duG);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d(UserInformation userInformation) {
        this.duA = blw.R(((a.InterfaceC0104a) this.cWJ).getContext(), userInformation.getSex());
        this.duB = blw.S(((a.InterfaceC0104a) this.cWJ).getContext(), userInformation.getIdentity());
        this.duC = lj(userInformation.getBirthday());
        ((a.InterfaceC0104a) this.cWJ).fC(userInformation.getUIName());
        ((a.InterfaceC0104a) this.cWJ).lf(this.duB);
        ((a.InterfaceC0104a) this.cWJ).setBirthDay(this.duC);
        ((a.InterfaceC0104a) this.cWJ).ld(lj(userInformation.getCreationTime()));
        ((a.InterfaceC0104a) this.cWJ).bG(userInformation.getTitleList());
        ((a.InterfaceC0104a) this.cWJ).le(this.duA);
        ((a.InterfaceC0104a) this.cWJ).setLocation(userInformation.getRegion());
        ((a.InterfaceC0104a) this.cWJ).lg(userInformation.getSignature());
    }

    private String lj(String str) {
        if (TextUtils.isEmpty(str)) {
            return "";
        }
        Calendar ac = bgs.ac(str, "yyyy-MM-dd'T'HH:mm:ssZ");
        return ac == null ? str : bgs.a(ac.getTime(), bgs.cSX);
    }
}
