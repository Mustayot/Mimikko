package com.mimikko.user.function.safecenter;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.support.v4.view.GravityCompat;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import com.mimikko.common.config.enums.LoginType;
import com.mimikko.common.ui.settinglist.ListItem;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.user.b;
import com.mimikko.user.beans.LoginMode;
import com.mimikko.user.enums.AuthType;
import com.mimikko.user.enums.VerifyType;
import com.mimikko.user.function.safecenter.a;
import com.umeng.socialize.UMShareAPI;
import com.umeng.socialize.bean.SHARE_MEDIA;
import def.atg;
import def.atr;
import def.bfz;
import def.bht;
import def.bma;
import def.ff;

@ff(path = "/user/securitycenter")
/* loaded from: classes2.dex */
public class SecurityCenterActivity extends MvpActivity<b> implements a.b {
    private ImageView dpY;
    private ListItem dsB;
    private ListItem dsC;
    private ListItem dsD;
    private ListItem dsE;
    private ListItem dsF;
    private ImageView dsG;
    private ImageView dsH;
    private ImageView dsI;
    private ImageView dsJ;
    private TextView dsK;
    private TextView dsL;
    private TextView dsM;
    private TextView dsN;
    private TextView dsO;
    private TextView dsP;
    private TextView dsQ;
    private TextView dsR;
    private TextView dsS;
    private TextView dsT;
    private TextView dsU;
    private TextView dsV;
    private TextView dsW;
    private Dialog dsX;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public Context getContext() {
        return this;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: aBE, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_security_center;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dsG.setColorFilter(i);
        this.dsH.setColorFilter(i);
        this.dsI.setColorFilter(i);
        this.dsJ.setColorFilter(i);
        this.dpY.setColorFilter(i);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.dsB = (ListItem) kf(b.i.item_login_mode);
        this.dsC = (ListItem) kf(b.i.item_other_login_mode_one);
        this.dsD = (ListItem) kf(b.i.item_other_login_mode_two);
        this.dsE = (ListItem) kf(b.i.item_other_login_mode_three);
        this.dsF = (ListItem) kf(b.i.item_other_login_mode_four);
        this.dsK = (TextView) kf(b.i.btn_login_change_pswd);
        this.dsL = (TextView) kf(b.i.btn_one_line_change_pswd);
        this.dsM = (TextView) kf(b.i.btn_one_line_change_bind);
        this.dsN = (TextView) kf(b.i.btn_one_line_bind);
        this.dsO = (TextView) kf(b.i.btn_one_line_unbind);
        this.dsP = (TextView) kf(b.i.btn_two_line_change_pswd);
        this.dsQ = (TextView) kf(b.i.btn_two_line_change_bind);
        this.dsR = (TextView) kf(b.i.btn_two_line_bind);
        this.dsS = (TextView) kf(b.i.btn_two_line_unbind);
        this.dsT = (TextView) kf(b.i.btn_three_line_bind);
        this.dsU = (TextView) kf(b.i.btn_three_line_unbind);
        this.dsV = (TextView) kf(b.i.btn_four_line_bind);
        this.dsW = (TextView) kf(b.i.btn_four_line_unbind);
        this.dsG = (ImageView) kf(b.i.item_login_mode).findViewById(b.i.icon);
        this.dsH = (ImageView) kf(b.i.item_other_login_mode_one).findViewById(b.i.icon);
        this.dsI = (ImageView) kf(b.i.item_other_login_mode_two).findViewById(b.i.icon);
        this.dsJ = (ImageView) kf(b.i.item_other_login_mode_three).findViewById(b.i.icon);
        this.dpY = (ImageView) kf(b.i.item_other_login_mode_four).findViewById(b.i.icon);
        eP(true);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        ((b) this.cYO).ZQ();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        cg(this.dsK);
        cg(this.dsL);
        cg(this.dsP);
        cg(this.dsM);
        cg(this.dsQ);
        cg(this.dsN);
        cg(this.dsR);
        cg(this.dsT);
        cg(this.dsV);
        cg(this.dsO);
        cg(this.dsS);
        cg(this.dsU);
        cg(this.dsW);
    }

    @Override // com.mimikko.user.function.safecenter.a.b
    public void a(LoginMode loginMode) {
        a(this.dsB, loginMode);
        if (loginMode.getType().equals(LoginType.ACCOUNT.name()) || loginMode.getType().equals(LoginType.EMAIL.name()) || loginMode.getType().equals(LoginType.MOBILE_PHONE.name())) {
            this.dsK.setVisibility(0);
        }
        this.dsK.setTag(loginMode.getType());
    }

    @Override // com.mimikko.user.function.safecenter.a.b
    public void b(LoginMode loginMode) {
        a(this.dsC, this.dsL, this.dsM, this.dsN, this.dsO, loginMode);
    }

    @Override // com.mimikko.user.function.safecenter.a.b
    public void c(LoginMode loginMode) {
        a(this.dsD, this.dsP, this.dsQ, this.dsR, this.dsS, loginMode);
    }

    @Override // com.mimikko.user.function.safecenter.a.b
    public void d(LoginMode loginMode) {
        a(this.dsE, null, null, this.dsT, this.dsU, loginMode);
    }

    @Override // com.mimikko.user.function.safecenter.a.b
    public void e(LoginMode loginMode) {
        a(this.dsF, null, null, this.dsV, this.dsW, loginMode);
    }

    @Override // com.mimikko.user.function.safecenter.a.b
    public void kS(String str) {
        bht.ad(this, str);
    }

    @Override // com.mimikko.user.function.safecenter.a.b
    public void kT(String str) {
        atr.XL().eA("/user/unbind/email").Q("type", str).o(this, atg.bIH);
    }

    @Override // com.mimikko.user.function.safecenter.a.b
    public void kU(String str) {
        atr.XL().eA("/user/unbind/phone").Q("type", str).o(this, atg.bIH);
    }

    @Override // com.mimikko.user.function.safecenter.a.b
    public void aBF() {
        atr.XL().eA("/user/bind/email").o(this, atg.bIH);
    }

    @Override // com.mimikko.user.function.safecenter.a.b
    public void aBG() {
        atr.XL().eA("/user/bind/phone").o(this, atg.bIH);
    }

    @Override // com.mimikko.user.function.safecenter.a.b
    public void aBH() {
        atr.XL().eA("/user/findpassword/phone").cn(this);
    }

    @Override // com.mimikko.user.function.safecenter.a.b
    public void aBI() {
        atr.XL().eA("/user/findpassword/email").cn(this);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, android.view.View.OnClickListener
    public void onClick(View view) {
        String str = (String) view.getTag();
        if (view == this.dsK || view == this.dsL || view == this.dsP) {
            kY(str);
            return;
        }
        if (view == this.dsN || view == this.dsR || view == this.dsT || view == this.dsV) {
            kX(str);
            return;
        }
        if (view == this.dsO || view == this.dsS || view == this.dsU || view == this.dsW) {
            kW(str);
        } else if (view == this.dsM || view == this.dsQ) {
            kV(str);
        }
    }

    private void kV(String str) {
        atr.XL().eA("/user/changebind").Q("type", str).cn(this);
    }

    private void kW(String str) {
        if (str.equals(LoginType.QQ.name())) {
            ((b) this.cYO).kW(AuthType.QQ.name());
            return;
        }
        if (str.equals(LoginType.WEIXIN.name())) {
            ((b) this.cYO).kW(AuthType.WEIXIN.name());
            return;
        }
        if (str.equals(LoginType.MOBILE_PHONE.name())) {
            ((b) this.cYO).kW(VerifyType.PHONE.name());
        } else if (str.equals(LoginType.EMAIL.name())) {
            ((b) this.cYO).kW(VerifyType.EMAIL.name());
        } else if (str.equals(LoginType.ACCOUNT.name())) {
            kY(str);
        }
    }

    private void kX(String str) {
        if (str.equals(LoginType.QQ.name())) {
            ((b) this.cYO).d(SHARE_MEDIA.QQ);
            return;
        }
        if (str.equals(LoginType.WEIXIN.name())) {
            ((b) this.cYO).d(SHARE_MEDIA.WEIXIN);
            return;
        }
        if (str.equals(LoginType.MOBILE_PHONE.name())) {
            aBG();
        } else if (str.equals(LoginType.EMAIL.name())) {
            aBF();
        } else if (str.equals(LoginType.ACCOUNT.name())) {
            kY(str);
        }
    }

    private void kY(String str) {
        if (str.equals(LoginType.ACCOUNT.name())) {
            atr.XL().eA("/user/changepassword").cn(this);
        } else if (str.equals(LoginType.MOBILE_PHONE.name())) {
            aBH();
        } else if (str.equals(LoginType.EMAIL.name())) {
            aBI();
        }
    }

    private void a(ListItem listItem, TextView textView, TextView textView2, TextView textView3, TextView textView4, LoginMode loginMode) {
        a(listItem, loginMode);
        textView3.setVisibility(8);
        textView4.setVisibility(8);
        if (textView != null) {
            textView.setVisibility(8);
        }
        if (textView2 != null) {
            textView2.setVisibility(8);
        }
        String type = loginMode.getType();
        if (type.equals(LoginType.ACCOUNT.name())) {
            textView3.setText(getString(b.q.app_change_password));
            textView3.setVisibility(0);
            textView3.setTag(type);
            return;
        }
        if (loginMode.isBind()) {
            textView4.setText(getString(b.q.app_unbind));
            textView4.setVisibility(0);
            textView4.setTag(type);
            if (textView != null) {
                if (type.equals(LoginType.EMAIL.name()) || type.equals(LoginType.MOBILE_PHONE.name())) {
                    textView.setText(getString(b.q.app_change_password));
                    textView.setVisibility(0);
                    textView.setTag(type);
                    textView2.setText(getString(b.q.text_change_bind));
                    textView2.setVisibility(0);
                    textView2.setTag(type);
                    return;
                }
                return;
            }
            return;
        }
        textView3.setText(getString(b.q.app_bind));
        textView3.setVisibility(0);
        textView3.setTag(type);
    }

    private void a(ListItem listItem, LoginMode loginMode) {
        listItem.setIcon(loginMode.getIcon());
        listItem.setLabel(loginMode.getLabel());
        listItem.setTag(loginMode.getType());
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        UMShareAPI.get(this).onActivityResult(i, i2, intent);
        if (i == 1212 && i2 == -1) {
            ((b) this.cYO).c(bma.aCU().aCW());
        }
    }

    private void aBJ() {
        if (this.dsX == null) {
            this.dsX = new bfz.a(this).nM(b.q.text_security_title).nO(b.q.msg_security_question_tip).nP(GravityCompat.START).a(b.q.know, (DialogInterface.OnClickListener) null).atM();
        }
        this.dsX.show();
    }
}
