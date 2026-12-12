package com.mimikko.user.function.bind;

import android.graphics.PorterDuff;
import android.os.CountDownTimer;
import android.os.Handler;
import android.text.TextUtils;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageView;
import com.dd.processbutton.iml.ActionProcessButton;
import com.mimikko.common.network.c;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.user.b;
import com.mimikko.user.beans.models.UserEntity;
import com.mimikko.user.function.bind.a;
import def.bhi;
import def.bhl;
import def.blo;
import def.bma;
import def.ff;
import io.reactivex.disposables.CompositeDisposable;
import io.reactivex.functions.Consumer;

@ff(path = "/user/bind/phone")
/* loaded from: classes2.dex */
public class BindPhoneActivity extends MvpActivity<b> implements a.InterfaceC0090a {
    EditText dmB;
    private Button dmC;
    private ActionProcessButton dmD;
    private ImageView dmF;
    private blo dmG;
    c<Void> dmH;
    private CountDownTimer dmK;
    EditText dmM;
    private ImageView dmN;
    c<UserEntity> dmO;
    Handler handler = new Handler();
    private CompositeDisposable cWK = new CompositeDisposable();
    Runnable dmJ = new Runnable() { // from class: com.mimikko.user.function.bind.-$$Lambda$BindPhoneActivity$Z1oUMioq3Y-ZSp_QStbix8kmg3w
        @Override // java.lang.Runnable
        public final void run() {
            BindPhoneActivity.this.ZO();
        }
    };

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: azz, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_bind_phone;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dmN.setColorFilter(i4);
        this.dmF.setColorFilter(i4);
        this.dmC.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
        this.dmD.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.dmM = (EditText) kf(b.i.et_bind_phone_content);
        this.dmB = (EditText) kf(b.i.et_bind_phone_verify_code);
        this.dmC = (Button) kf(b.i.et_bind_phone_send_verify_code);
        this.dmD = (ActionProcessButton) kf(b.i.btn_bind_phone_confirm);
        this.dmF = (ImageView) kf(b.i.iv_bind_phone_verify_code);
        this.dmN = (ImageView) kf(b.i.iv_bind_phone_content);
        eP(true);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.dmG = (blo) com.mimikko.common.network.a.cl(this).create(blo.class);
        azC();
        azE();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        aX(this.dmC).subscribe(new Consumer() { // from class: com.mimikko.user.function.bind.-$$Lambda$BindPhoneActivity$byAqNhliG3MrAHj43FqDvYm-Pw0
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                BindPhoneActivity.this.ay(obj);
            }
        });
        aX(this.dmD).subscribe(new Consumer() { // from class: com.mimikko.user.function.bind.-$$Lambda$BindPhoneActivity$7oXm6wL8N5-_RRDc1rxfb4sdDFA
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                BindPhoneActivity.this.bi(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ay(Object obj) throws Exception {
        azA();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bi(Object obj) throws Exception {
        azB();
    }

    private void azA() {
        String trim = this.dmM.getText().toString().trim();
        if (TextUtils.isEmpty(trim) || !bhi.ir(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_phone));
        } else {
            com.mimikko.common.network.a.a(this.dmG.ll(trim), this.dmH);
        }
    }

    private void azB() {
        String trim = this.dmM.getText().toString().trim();
        String trim2 = this.dmB.getText().toString().trim();
        if (bhl.ij(trim) || bhl.ij(trim2)) {
            fB(bhl.J(getContext(), b.q.msg_empty));
        } else if (!bhi.ir(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_phone));
        } else {
            com.mimikko.common.network.a.a(this.dmG.ap(trim, trim2), this.dmO);
        }
    }

    private void azC() {
        this.dmH = new c<Void>(this) { // from class: com.mimikko.user.function.bind.BindPhoneActivity.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                BindPhoneActivity.this.cWK.add(XI());
                BindPhoneActivity.this.dmC.setEnabled(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(Void r3) {
                BindPhoneActivity.this.fB(bhl.J(BindPhoneActivity.this.getContext(), b.q.send_verify_code_success));
                BindPhoneActivity.this.countDown();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (z) {
                    return;
                }
                BindPhoneActivity.this.handler.postDelayed(BindPhoneActivity.this.dmJ, FloatBallView.cfW);
            }
        };
    }

    private void azE() {
        this.dmO = new c<UserEntity>(this) { // from class: com.mimikko.user.function.bind.BindPhoneActivity.2
            @Override // com.mimikko.common.network.c
            public void onStart() {
                BindPhoneActivity.this.cWK.add(XI());
                BindPhoneActivity.this.fk(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(UserEntity userEntity) {
                BindPhoneActivity.this.dmD.setProgress(100);
                BindPhoneActivity.this.fB(BindPhoneActivity.this.getContext().getString(b.q.bind_phone_success));
                if (bma.aCU().lG(userEntity.getPhonenum())) {
                    BindPhoneActivity.this.setResult(-1);
                    BindPhoneActivity.this.finish();
                }
            }

            @Override // com.mimikko.common.network.c, io.reactivex.Observer
            public void onError(Throwable th) {
                BindPhoneActivity.this.dmD.setProgress(-1);
                super.onError(th);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                BindPhoneActivity.this.handler.postDelayed(BindPhoneActivity.this.dmJ, FloatBallView.cfW);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ZO() {
        fk(true);
    }

    public void fk(boolean z) {
        this.dmM.setEnabled(z);
        this.dmB.setEnabled(z);
        this.dmC.setEnabled(z);
        this.dmD.setEnabled(z);
        this.dmD.setProgress(!z ? 1 : 0);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        if (this.handler != null && this.dmJ != null) {
            this.handler.removeCallbacks(this.dmJ);
        }
        if (this.dmK != null) {
            this.dmK.cancel();
            this.dmK = null;
        }
        if (this.cWK != null) {
            this.cWK.clear();
            this.cWK = null;
        }
        super.onDestroy();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void countDown() {
        if (this.dmK == null) {
            this.dmK = new CountDownTimer(60000L, 1000L) { // from class: com.mimikko.user.function.bind.BindPhoneActivity.3
                @Override // android.os.CountDownTimer
                public void onTick(long j) {
                    BindPhoneActivity.this.dmC.setText(BindPhoneActivity.this.getResources().getString(b.q.left_verify_seconds, Long.valueOf(j / 1000)));
                }

                @Override // android.os.CountDownTimer
                public void onFinish() {
                    BindPhoneActivity.this.dmC.setText(BindPhoneActivity.this.getString(b.q.get_verify_code));
                    BindPhoneActivity.this.dmC.setEnabled(true);
                }
            };
        }
        this.dmK.start();
    }
}
