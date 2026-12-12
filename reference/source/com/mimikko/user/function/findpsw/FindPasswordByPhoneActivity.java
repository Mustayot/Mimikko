package com.mimikko.user.function.findpsw;

import android.content.Context;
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
import com.mimikko.user.function.findpsw.FindPasswordByPhoneActivity;
import com.mimikko.user.function.findpsw.a;
import def.atr;
import def.bhi;
import def.bhl;
import def.blo;
import def.bma;
import def.ff;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.disposables.CompositeDisposable;
import io.reactivex.functions.Consumer;
import java.util.concurrent.TimeUnit;

@ff(path = "/user/findpassword/phone")
/* loaded from: classes2.dex */
public class FindPasswordByPhoneActivity extends MvpActivity<b> implements a.InterfaceC0094a {
    EditText dmB;
    Button dmC;
    ActionProcessButton dmD;
    ImageView dmF;
    private blo dmG;
    c<Void> dmH;
    private CountDownTimer dmK;
    EditText dmM;
    ImageView dmN;
    ImageView dpn;
    ImageView dpo;
    EditText dpr;
    c<UserEntity> dps;
    EditText dpu;
    Button dpv;
    Handler handler = new Handler();
    private CompositeDisposable cWK = new CompositeDisposable();
    Runnable dmJ = new Runnable() { // from class: com.mimikko.user.function.findpsw.-$$Lambda$FindPasswordByPhoneActivity$HlV4tiQIk75759k1quqQDUgcrw8
        @Override // java.lang.Runnable
        public final void run() {
            FindPasswordByPhoneActivity.this.aAA();
        }
    };

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: aAw, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_find_password_by_phone;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dmN.setColorFilter(i4);
        this.dmF.setColorFilter(i4);
        this.dpn.setColorFilter(i4);
        this.dpo.setColorFilter(i4);
        this.dmC.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
        this.dmD.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
        this.dpv.setTextColor(i);
        this.dpv.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        eP(true);
        this.dmM = (EditText) kf(b.i.et_find_pswd_phone);
        this.dmB = (EditText) kf(b.i.et_find_pswd_phone_verify_code);
        this.dpr = (EditText) kf(b.i.et_find_pswd_phone_pswd);
        this.dpu = (EditText) kf(b.i.et_find_pswd_phone_repeat_pswd);
        this.dmC = (Button) kf(b.i.btn_find_pswd_phone_send_verify_code);
        this.dmD = (ActionProcessButton) kf(b.i.btn_find_pswd_phone_confirm);
        this.dpv = (Button) kf(b.i.btn_find_pwd_via_email);
        this.dmN = (ImageView) kf(b.i.iv_find_pswd_phone);
        this.dmF = (ImageView) kf(b.i.iv_find_pswd_phone_verify_code);
        this.dpn = (ImageView) kf(b.i.iv_find_pswd_phone_pswd);
        this.dpo = (ImageView) kf(b.i.iv_find_pswd_phone_repeat_pswd);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.dmG = (blo) com.mimikko.common.network.a.cl(this).create(blo.class);
        azC();
        aAz();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ay(Object obj) throws Exception {
        azA();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        aX(this.dmC).subscribe(new Consumer() { // from class: com.mimikko.user.function.findpsw.-$$Lambda$FindPasswordByPhoneActivity$3dHv_KECPG-6_bfAaQ5uX_TR5x4
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                FindPasswordByPhoneActivity.this.ay(obj);
            }
        });
        aX(this.dmD).subscribe(new Consumer() { // from class: com.mimikko.user.function.findpsw.-$$Lambda$FindPasswordByPhoneActivity$E3TsggEk3PFuz9Fs0pbD5_9PapE
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                FindPasswordByPhoneActivity.this.bi(obj);
            }
        });
        aX(this.dpv).subscribe(new Consumer() { // from class: com.mimikko.user.function.findpsw.-$$Lambda$FindPasswordByPhoneActivity$M184OAv0A3UNyUmNzZXJAO215ns
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                FindPasswordByPhoneActivity.this.bh(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bi(Object obj) throws Exception {
        aAx();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bh(Object obj) throws Exception {
        atr.XL().eA("/user/findpassword/email").cn(this);
    }

    private void azA() {
        String trim = this.dmM.getText().toString().trim();
        if (TextUtils.isEmpty(trim) || !bhi.ir(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_phone));
        } else {
            com.mimikko.common.network.a.a(this.dmG.lm(trim), this.dmH);
        }
    }

    private void aAx() {
        String trim = this.dmM.getText().toString().trim();
        String trim2 = this.dmB.getText().toString().trim();
        String trim3 = this.dpr.getText().toString().trim();
        String trim4 = this.dpu.getText().toString().trim();
        if (bhl.ij(trim) || bhl.ij(trim2) || bhl.ij(trim4) || bhl.ij(trim3)) {
            fB(bhl.J(getContext(), b.q.msg_empty));
            return;
        }
        if (!bhi.ir(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_phone));
        } else if (!trim3.equals(trim4)) {
            fB("阁下,两次密码不一致~");
        } else {
            com.mimikko.common.network.a.a(this.dmG.i(trim, trim2, trim3), this.dps);
        }
    }

    private void azC() {
        this.dmH = new c<Void>(this) { // from class: com.mimikko.user.function.findpsw.FindPasswordByPhoneActivity.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                FindPasswordByPhoneActivity.this.cWK.add(XI());
                FindPasswordByPhoneActivity.this.dmC.setEnabled(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(Void r3) {
                FindPasswordByPhoneActivity.this.fB(bhl.J(FindPasswordByPhoneActivity.this.getContext(), b.q.send_verify_code_success));
                FindPasswordByPhoneActivity.this.countDown();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (z) {
                    return;
                }
                FindPasswordByPhoneActivity.this.handler.postDelayed(FindPasswordByPhoneActivity.this.dmJ, FloatBallView.cfW);
            }
        };
    }

    /* renamed from: com.mimikko.user.function.findpsw.FindPasswordByPhoneActivity$2, reason: invalid class name */
    class AnonymousClass2 extends c<UserEntity> {
        AnonymousClass2(Context context) {
            super(context);
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
            FindPasswordByPhoneActivity.this.fk(false);
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(UserEntity userEntity) {
            FindPasswordByPhoneActivity.this.dmD.setProgress(100);
            if (bma.aCU().Xq()) {
                bma.aCU().logout();
                FindPasswordByPhoneActivity.this.fB(FindPasswordByPhoneActivity.this.getString(b.q.login_again));
            } else {
                FindPasswordByPhoneActivity.this.fB(FindPasswordByPhoneActivity.this.getString(b.q.find_password_success));
            }
            Observable.timer(1000L, TimeUnit.MILLISECONDS).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.user.function.findpsw.-$$Lambda$FindPasswordByPhoneActivity$2$x_YNFy2hnxnwFk4pANznX02aJ0c
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    FindPasswordByPhoneActivity.AnonymousClass2.this.d((Long) obj);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void d(Long l) throws Exception {
            FindPasswordByPhoneActivity.this.finish();
        }

        @Override // com.mimikko.common.network.c, io.reactivex.Observer
        public void onError(Throwable th) {
            FindPasswordByPhoneActivity.this.dmD.setProgress(-1);
            super.onError(th);
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            FindPasswordByPhoneActivity.this.handler.postDelayed(FindPasswordByPhoneActivity.this.dmJ, FloatBallView.cfW);
        }
    }

    private void aAz() {
        this.dps = new AnonymousClass2(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aAA() {
        fk(true);
    }

    public void fk(boolean z) {
        this.dmM.setEnabled(z);
        this.dmB.setEnabled(z);
        this.dpr.setEnabled(z);
        this.dpu.setEnabled(z);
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
            this.dmK = new CountDownTimer(60000L, 1000L) { // from class: com.mimikko.user.function.findpsw.FindPasswordByPhoneActivity.3
                @Override // android.os.CountDownTimer
                public void onTick(long j) {
                    FindPasswordByPhoneActivity.this.dmC.setText(FindPasswordByPhoneActivity.this.getResources().getString(b.q.left_verify_seconds, Long.valueOf(j / 1000)));
                }

                @Override // android.os.CountDownTimer
                public void onFinish() {
                    FindPasswordByPhoneActivity.this.dmC.setText(FindPasswordByPhoneActivity.this.getString(b.q.get_verify_code));
                    FindPasswordByPhoneActivity.this.dmC.setEnabled(true);
                }
            };
        }
        this.dmK.start();
    }
}
