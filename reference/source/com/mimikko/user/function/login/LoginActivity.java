package com.mimikko.user.function.login;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.annotation.SuppressLint;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.PorterDuff;
import android.os.Handler;
import android.support.v7.widget.AppCompatImageView;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.PopupWindow;
import android.widget.TextView;
import com.dd.processbutton.iml.ActionProcessButton;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.user.b;
import com.mimikko.user.beans.OAuthPayload;
import com.mimikko.user.function.login.a;
import com.umeng.socialize.UMShareAPI;
import com.umeng.socialize.bean.SHARE_MEDIA;
import def.atr;
import def.bhm;
import def.bja;
import def.ff;
import def.ij;
import io.reactivex.functions.Consumer;

@ff(path = "/user/saveLoginInfo")
/* loaded from: classes2.dex */
public class LoginActivity extends MvpActivity<b> implements a.InterfaceC0096a {
    private static final int dpN = 2000;
    private EditText dpQ;
    private EditText dpR;
    private ActionProcessButton dpT;
    private TextView dpU;
    private TextView dpV;
    private ImageView dpW;
    private ImageView dpX;
    private ImageView dpY;
    private ImageView dpZ;
    private View dqa;
    private View dqb;
    private View dqc;
    private View dqd;
    private View dqe;
    private PopupWindow dqg;
    private AlertDialog dqh;
    private boolean dqf = false;
    private Handler handler = new Handler();
    private Runnable dmJ = new Runnable() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$5Wilgk0pmFfhiUcX5G2gJ2JCDeA
        @Override // java.lang.Runnable
        public final void run() {
            LoginActivity.this.afE();
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void q(DialogInterface dialogInterface, int i) {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void afE() {
        fv(false);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: aAE, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_login;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dpW.setColorFilter(i);
        this.dpX.setColorFilter(i4);
        this.dpY.setColorFilter(i4);
        this.dpU.setTextColor(i);
        this.dpV.setTextColor(i);
        this.dpT.getBackground().setColorFilter(i, PorterDuff.Mode.SRC);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.dpQ = (EditText) kf(b.i.et_username);
        this.dpR = (EditText) kf(b.i.et_password);
        this.dpT = (ActionProcessButton) kf(b.i.login_button);
        this.dpW = (ImageView) kf(b.i.icon);
        this.dpX = (ImageView) kf(b.i.user_Pic);
        this.dpY = (ImageView) kf(b.i.pwd_pic);
        this.dpU = (TextView) kf(b.i.tv_forget_pswd);
        this.dpV = (TextView) kf(b.i.tv_register);
        this.dpZ = (ImageView) kf(b.i.user_right_icon);
        this.dqc = kf(b.i.user_login_id_container);
        this.dqd = kf(b.i.user_service_helper_container);
        this.dqa = kf(b.i.login_divider_gray);
        this.dqb = kf(b.i.user_login_pwd_container);
        this.dqe = kf(b.i.relative_linear);
        bhm.h(this, !bja.auY().avd());
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        ((b) this.cYO).init();
        c.aAP().aAR();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        aX(this.dpT).subscribe(new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$AM0DDYkvRIxqi_VOP7QDjfDeQ_g
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                LoginActivity.this.bi(obj);
            }
        });
        kg(b.i.tv_forget_pswd).subscribe(new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$IAa0z9jzhZWhc68hzZZX-kiqllc
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                LoginActivity.this.bh(obj);
            }
        });
        kg(b.i.layout_qq).subscribe(new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$3L6Wg0iSh3i7BgX25MYqOFtt6_I
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                LoginActivity.this.bg(obj);
            }
        });
        kg(b.i.layout_wechat).subscribe(new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$kpyPca_TsSIZFtTS7RSl03Iyyj0
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                LoginActivity.this.aU(obj);
            }
        });
        kg(b.i.tv_not_login).subscribe(new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$i5Pl0Rqu7AhOSCaM2moC9WE28uA
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                LoginActivity.this.bf(obj);
            }
        });
        kg(b.i.tv_forget_pswd).subscribe(new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$yans1LxQZDAhjZ_-MPntkkbzf3U
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                LoginActivity.this.be(obj);
            }
        });
        kg(b.i.tv_register).subscribe(new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$yNeUq5skt7Dc6YHf2ntYN6ZeXL0
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                LoginActivity.this.bd(obj);
            }
        });
        kg(b.i.user_right_icon).subscribe(new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$T0f18D5ouw7j7iukqYSDHlXGqJg
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                LoginActivity.this.bc(obj);
            }
        });
        this.dpQ.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$n4g30hjjcMB-xi6MshVpIVIgNEY
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LoginActivity.this.aN(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bi(Object obj) throws Exception {
        aAF();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bh(Object obj) throws Exception {
        atr.XL().eA("/user/findpassword/phone").cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bg(Object obj) throws Exception {
        b(SHARE_MEDIA.QQ);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(Object obj) throws Exception {
        b(SHARE_MEDIA.WEIXIN);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bf(Object obj) throws Exception {
        onFinish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void be(Object obj) throws Exception {
        atr.XL().eA("/user/findpassword/phone").cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bd(Object obj) throws Exception {
        atr.XL().eA("/user/register").cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bc(Object obj) throws Exception {
        aAI();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aN(View view) {
        if (this.dqg == null || !this.dqg.isShowing()) {
            return;
        }
        this.dqg.dismiss();
    }

    @Override // com.mimikko.user.function.login.a.InterfaceC0096a
    public void a(final OAuthPayload oAuthPayload) {
        if (isDestroyed()) {
            return;
        }
        this.dqh = new AlertDialog.Builder(this).setTitle(getString(b.q.login_bind_account)).setMessage(getString(b.q.login_tip_nologin)).setPositiveButton(getString(b.q.login_yes), new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$zgpKOj0ti5N0zDR3hlQNgisoZOA
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LoginActivity.this.b(oAuthPayload, dialogInterface, i);
            }
        }).setNegativeButton(getResources().getString(b.q.login_no), new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$oY1xPcQfch2NZeGEDPYexfmUDrQ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LoginActivity.this.a(oAuthPayload, dialogInterface, i);
            }
        }).setNeutralButton(getResources().getString(b.q.login_nologin), new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$z6xfzdwzQjhSgrHbM0GtX9VHn8o
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LoginActivity.q(dialogInterface, i);
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(OAuthPayload oAuthPayload, DialogInterface dialogInterface, int i) {
        atr.XL().eA("/user/bind/oauth").c("payload", oAuthPayload).cn(this);
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(OAuthPayload oAuthPayload, DialogInterface dialogInterface, int i) {
        if (this.cYO != 0) {
            ((b) this.cYO).b(oAuthPayload);
        }
    }

    @Override // com.mimikko.user.function.login.a.InterfaceC0096a
    public void fv(boolean z) {
        this.dpT.setProgress(z ? 1 : 0);
        this.dpT.setEnabled(!z);
        this.dpQ.setEnabled(!z);
        this.dpR.setEnabled(!z);
    }

    @Override // com.mimikko.user.function.login.a.InterfaceC0096a
    public void aAG() {
        this.dpT.setProgress(100);
        finish();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        if (this.handler != null && this.dmJ != null) {
            this.handler.removeCallbacks(this.dmJ);
        }
        super.onDestroy();
        if (this.dqh != null) {
            this.dqh.dismiss();
            this.dqh = null;
        }
        if (this.dqg == null || !this.dqg.isShowing()) {
            return;
        }
        this.dqg.dismiss();
        this.dqg = null;
    }

    @Override // com.mimikko.user.function.login.a.InterfaceC0096a
    public void aAH() {
        this.handler.postDelayed(this.dmJ, FloatBallView.cfW);
    }

    private void aAF() {
        ((b) this.cYO).a(this.dpQ.getText().toString().trim(), this.dpR.getText().toString().trim(), null);
    }

    private void aAI() {
        if (c.aAP().aAQ()) {
            View kf = kf(b.i.user_login_id_container);
            if (!this.dqf) {
                if (this.dqg != null && this.dqg.isShowing()) {
                    this.dqg.dismiss();
                }
                oY(4);
                this.dqg = c.aAP().a(this, kf, new Runnable() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$nE7twIL8JYLzbndoj_72yT7mt4E
                    @Override // java.lang.Runnable
                    public final void run() {
                        LoginActivity.this.aAJ();
                    }
                }, new ij() { // from class: com.mimikko.user.function.login.-$$Lambda$LoginActivity$6UTzWf9KwfuZFtdXaMDRcFuvKk8
                    @Override // def.ij
                    public final void accept(Object obj) {
                        LoginActivity.this.kK((String) obj);
                    }
                });
                ((AppCompatImageView) kf(b.i.user_right_icon)).setImageResource(b.h.ic_line_user_up_arrow);
                this.dqf = true;
                return;
            }
            oY(0);
            if (isFinishing() || isDestroyed() || this.dqg == null) {
                return;
            }
            ((AppCompatImageView) kf(b.i.user_right_icon)).setImageResource(b.h.ic_line_user_down_arrow);
            if (this.dqg != null && this.dqg.isShowing()) {
                this.dqg.dismiss();
                this.dqg = null;
            }
            this.dqf = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aAJ() {
        ((AppCompatImageView) kf(b.i.user_right_icon)).setImageResource(b.h.ic_line_user_down_arrow);
        oY(0);
        this.dqf = false;
        this.dqg = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void kK(String str) {
        this.dpQ.setText(str);
        oY(0);
        this.dqf = false;
        this.dqg = null;
    }

    private void oY(int i) {
        boolean z = i == 0;
        l(this.dqd, z);
        l(this.dqa, z);
        l(this.dqb, z);
        if (z) {
            this.dqc.setBackgroundColor(0);
            this.dqe.setBackgroundResource(b.h.bg_login_round);
        } else {
            this.dqc.setBackgroundResource(b.h.bg_login_round_upper);
            this.dqe.setBackgroundColor(0);
        }
    }

    private void l(final View view, final boolean z) {
        view.animate().alpha(z ? 1.0f : 0.0f).setDuration(z ? 400L : 200L).setListener(new AnimatorListenerAdapter() { // from class: com.mimikko.user.function.login.LoginActivity.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                view.setVisibility(z ? 0 : 4);
            }
        });
    }

    @SuppressLint({"CheckResult"})
    private void b(SHARE_MEDIA share_media) {
        ((b) this.cYO).c(share_media);
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        UMShareAPI.get(this).onActivityResult(i, i2, intent);
    }
}
