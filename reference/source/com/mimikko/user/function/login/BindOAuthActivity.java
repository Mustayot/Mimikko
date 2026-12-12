package com.mimikko.user.function.login;

import android.graphics.PorterDuff;
import android.os.Handler;
import android.widget.EditText;
import com.dd.processbutton.iml.ActionProcessButton;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.user.b;
import com.mimikko.user.beans.OAuthPayload;
import com.mimikko.user.function.login.a;
import com.umeng.socialize.UMShareAPI;
import def.atr;
import def.blv;
import def.bma;
import def.fc;
import def.ff;
import io.reactivex.functions.Consumer;

@ff(path = "/user/bind/oauth")
/* loaded from: classes2.dex */
public class BindOAuthActivity extends MvpActivity<b> implements a.InterfaceC0096a {
    private static final int dpN = 2000;

    @fc
    OAuthPayload dpO;
    private ActionProcessButton dpP;
    private EditText dpQ;
    private EditText dpR;
    Handler handler = new Handler();
    private boolean dpS = false;
    private Runnable dmJ = new Runnable() { // from class: com.mimikko.user.function.login.-$$Lambda$BindOAuthActivity$fruHpiYHd2iAJUi5668iWZtBQRk
        @Override // java.lang.Runnable
        public final void run() {
            BindOAuthActivity.this.afE();
        }
    };

    @Override // com.mimikko.user.function.login.a.InterfaceC0096a
    public void a(OAuthPayload oAuthPayload) {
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
        return b.l.activity_bind_oauth;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dpP.getBackground().setColorFilter(i, PorterDuff.Mode.SRC);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        atr.XL().inject(this);
        if (this.dpO == null) {
            finish();
            return;
        }
        this.dpQ = (EditText) kf(b.i.et_username);
        this.dpR = (EditText) kf(b.i.et_password);
        this.dpP = (ActionProcessButton) kf(b.i.login_button);
        eP(true);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        ((b) this.cYO).init();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bi(Object obj) throws Exception {
        aAF();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        aX(this.dpP).subscribe(new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$BindOAuthActivity$8paCmFGBJGY92OjNLceEpGNwqZs
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                BindOAuthActivity.this.bi(obj);
            }
        });
    }

    private void aAF() {
        ((b) this.cYO).a(this.dpQ.getText().toString().trim(), this.dpR.getText().toString().trim(), this.dpO);
    }

    @Override // com.mimikko.user.function.login.a.InterfaceC0096a
    public void fv(boolean z) {
        this.dpP.setProgress(z ? 1 : 0);
        this.dpP.setEnabled(!z);
        this.dpQ.setEnabled(!z);
        this.dpR.setEnabled(!z);
    }

    @Override // com.mimikko.user.function.login.a.InterfaceC0096a
    public void aAG() {
        this.dpP.setProgress(100);
        this.dpS = true;
        finish();
    }

    @Override // com.mimikko.user.function.login.a.InterfaceC0096a
    public void aAH() {
        this.handler.postDelayed(this.dmJ, FloatBallView.cfW);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        if (this.handler != null && this.dmJ != null) {
            this.handler.removeCallbacks(this.dmJ);
        }
        if (!this.dpS) {
            bma.aCU().logout();
            UMShareAPI.get(this).deleteOauth(this, blv.a(this.dpO.getAuthType()), null);
        }
        super.onDestroy();
    }
}
