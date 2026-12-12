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

@ff(path = "/user/bind/email")
/* loaded from: classes2.dex */
public class BindEmailActivity extends MvpActivity<b> implements a.InterfaceC0090a {
    EditText dmA;
    EditText dmB;
    private Button dmC;
    private ActionProcessButton dmD;
    private ImageView dmE;
    private ImageView dmF;
    private blo dmG;
    c<Void> dmH;
    c<UserEntity> dmI;
    private CountDownTimer dmK;
    Handler handler = new Handler();
    private CompositeDisposable cWK = new CompositeDisposable();
    Runnable dmJ = new Runnable() { // from class: com.mimikko.user.function.bind.-$$Lambda$BindEmailActivity$AcBBl-OdeSr-FTdfHeU1eQe_wsU
        @Override // java.lang.Runnable
        public final void run() {
            BindEmailActivity.this.ZO();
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
        return b.l.activity_bind_email;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dmE.setColorFilter(i4);
        this.dmF.setColorFilter(i4);
        this.dmC.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
        this.dmD.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.dmA = (EditText) kf(b.i.et_bind_email_content);
        this.dmB = (EditText) kf(b.i.et_bind_email_verify_code);
        this.dmC = (Button) kf(b.i.et_bind_email_send_verify_code);
        this.dmD = (ActionProcessButton) kf(b.i.btn_bind_email_confirm);
        this.dmE = (ImageView) kf(b.i.iv_bind_email_content);
        this.dmF = (ImageView) kf(b.i.iv_bind_email_verify_code);
        eP(true);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.dmG = (blo) com.mimikko.common.network.a.cl(this).create(blo.class);
        azC();
        azD();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        aX(this.dmC).subscribe(new Consumer() { // from class: com.mimikko.user.function.bind.-$$Lambda$BindEmailActivity$Rw7f30c1fJ2Jcy0sU1Sj3O7fPTY
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                BindEmailActivity.this.ay(obj);
            }
        });
        aX(this.dmD).subscribe(new Consumer() { // from class: com.mimikko.user.function.bind.-$$Lambda$BindEmailActivity$x2vQwY4rqVx3WwXwMz1Wdmh3UaI
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                BindEmailActivity.this.bi(obj);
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
        String trim = this.dmA.getText().toString().trim();
        if (TextUtils.isEmpty(trim) || !bhi.is(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_email));
        } else {
            com.mimikko.common.network.a.a(this.dmG.lp(trim), this.dmH);
        }
    }

    private void azB() {
        String trim = this.dmA.getText().toString().trim();
        String trim2 = this.dmB.getText().toString().trim();
        if (bhl.ij(trim) || bhl.ij(trim2)) {
            fB(bhl.J(getContext(), b.q.msg_empty));
        } else if (!bhi.is(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_email));
        } else {
            com.mimikko.common.network.a.a(this.dmG.aq(trim, trim2), this.dmI);
        }
    }

    private void azC() {
        this.dmH = new c<Void>(this) { // from class: com.mimikko.user.function.bind.BindEmailActivity.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                BindEmailActivity.this.cWK.add(XI());
                BindEmailActivity.this.dmC.setEnabled(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(Void r3) {
                BindEmailActivity.this.fB(bhl.J(BindEmailActivity.this.getContext(), b.q.send_verify_code_success));
                BindEmailActivity.this.countDown();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (z) {
                    return;
                }
                BindEmailActivity.this.handler.postDelayed(BindEmailActivity.this.dmJ, FloatBallView.cfW);
            }
        };
    }

    private void azD() {
        this.dmI = new c<UserEntity>(this) { // from class: com.mimikko.user.function.bind.BindEmailActivity.2
            @Override // com.mimikko.common.network.c
            public void onStart() {
                BindEmailActivity.this.cWK.add(XI());
                BindEmailActivity.this.fk(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(UserEntity userEntity) {
                BindEmailActivity.this.dmD.setProgress(100);
                BindEmailActivity.this.fB(BindEmailActivity.this.getContext().getString(b.q.bind_email_success));
                if (bma.aCU().lF(userEntity.getEmail())) {
                    BindEmailActivity.this.setResult(-1);
                    BindEmailActivity.this.finish();
                }
            }

            @Override // com.mimikko.common.network.c, io.reactivex.Observer
            public void onError(Throwable th) {
                BindEmailActivity.this.dmD.setProgress(-1);
                super.onError(th);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                BindEmailActivity.this.handler.postDelayed(BindEmailActivity.this.dmJ, FloatBallView.cfW);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ZO() {
        fk(true);
    }

    public void fk(boolean z) {
        this.dmA.setEnabled(z);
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
            this.dmK = new CountDownTimer(60000L, 1000L) { // from class: com.mimikko.user.function.bind.BindEmailActivity.3
                @Override // android.os.CountDownTimer
                public void onTick(long j) {
                    BindEmailActivity.this.dmC.setText(BindEmailActivity.this.getResources().getString(b.q.left_verify_seconds, Long.valueOf(j / 1000)));
                }

                @Override // android.os.CountDownTimer
                public void onFinish() {
                    BindEmailActivity.this.dmC.setText(BindEmailActivity.this.getString(b.q.get_verify_code));
                    BindEmailActivity.this.dmC.setEnabled(true);
                }
            };
        }
        this.dmK.start();
    }
}
