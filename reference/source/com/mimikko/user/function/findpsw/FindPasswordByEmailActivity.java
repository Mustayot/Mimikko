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
import com.mimikko.user.function.findpsw.FindPasswordByEmailActivity;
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

@ff(path = "/user/findpassword/email")
/* loaded from: classes2.dex */
public class FindPasswordByEmailActivity extends MvpActivity<b> implements a.InterfaceC0094a {
    EditText dmA;
    EditText dmB;
    private Button dmC;
    private ActionProcessButton dmD;
    private ImageView dmE;
    private ImageView dmF;
    private blo dmG;
    c<Void> dmH;
    private CountDownTimer dmK;
    private ImageView dpn;
    private ImageView dpo;
    private Button dpp;
    private EditText dpq;
    EditText dpr;
    c<UserEntity> dps;
    private Handler handler = new Handler();
    private CompositeDisposable cWK = new CompositeDisposable();
    Runnable dmJ = new Runnable() { // from class: com.mimikko.user.function.findpsw.-$$Lambda$FindPasswordByEmailActivity$l-7rZezp-k7Z0PEMVL2nATv3Au8
        @Override // java.lang.Runnable
        public final void run() {
            FindPasswordByEmailActivity.this.afE();
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void afE() {
        fk(true);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: aAw, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_find_password_by_email;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dmE.setColorFilter(i4);
        this.dmF.setColorFilter(i4);
        this.dpn.setColorFilter(i4);
        this.dpo.setColorFilter(i4);
        this.dmC.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
        this.dmD.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
        this.dpp.setTextColor(i);
        this.dpp.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        eP(true);
        this.dmA = (EditText) kf(b.i.et_find_pswd_email);
        this.dmB = (EditText) kf(b.i.et_find_pswd_email_verify_code);
        this.dpr = (EditText) kf(b.i.et_find_pswd_email_pswd);
        this.dpq = (EditText) kf(b.i.et_find_pswd_email_confirm_pswd);
        this.dmC = (Button) kf(b.i.btn_find_pswd_email_send_code);
        this.dmD = (ActionProcessButton) kf(b.i.btn_find_pswd_email_confirm);
        this.dpp = (Button) kf(b.i.btn_find_pwd_via_phone);
        this.dmE = (ImageView) kf(b.i.iv_find_pswd_email);
        this.dmF = (ImageView) kf(b.i.iv_find_pswd_email_verify_code);
        this.dpn = (ImageView) kf(b.i.iv_find_pswd_email_pswd);
        this.dpo = (ImageView) kf(b.i.iv_find_pswd_email_confirm_pswd);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.dmG = (blo) com.mimikko.common.network.a.cl(this).create(blo.class);
        azC();
        aAy();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bi(Object obj) throws Exception {
        azA();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        aX(this.dmC).subscribe(new Consumer() { // from class: com.mimikko.user.function.findpsw.-$$Lambda$FindPasswordByEmailActivity$qOgzmaU9QvQ2-bQDn6XaBZ3GE-E
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                FindPasswordByEmailActivity.this.bi(obj);
            }
        });
        aX(this.dmD).subscribe(new Consumer() { // from class: com.mimikko.user.function.findpsw.-$$Lambda$FindPasswordByEmailActivity$heN-uKV-6nHa-YZU9EUu3IjvmHA
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                FindPasswordByEmailActivity.this.bh(obj);
            }
        });
        aX(this.dpp).subscribe(new Consumer() { // from class: com.mimikko.user.function.findpsw.-$$Lambda$FindPasswordByEmailActivity$tsyExA8A3mCA7_CZYhoQTzFnln4
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                FindPasswordByEmailActivity.this.bg(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bh(Object obj) throws Exception {
        aAx();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bg(Object obj) throws Exception {
        atr.XL().eA("/user/findpassword/phone").cn(this);
    }

    private void azA() {
        String trim = this.dmA.getText().toString().trim();
        if (TextUtils.isEmpty(trim) || !bhi.is(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_email));
        } else {
            com.mimikko.common.network.a.a(this.dmG.lq(trim), this.dmH);
        }
    }

    private void aAx() {
        String trim = this.dmA.getText().toString().trim();
        String trim2 = this.dmB.getText().toString().trim();
        String trim3 = this.dpr.getText().toString().trim();
        String trim4 = this.dpq.getText().toString().trim();
        if (bhl.ij(trim) || bhl.ij(trim2) || bhl.ij(trim4) || bhl.ij(trim3)) {
            fB(bhl.J(getContext(), b.q.msg_empty));
            return;
        }
        if (!bhi.is(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_email));
        } else if (!trim3.equals(trim4)) {
            fB("阁下,两次密码不一致~");
        } else {
            com.mimikko.common.network.a.a(this.dmG.j(trim, trim2, trim3), this.dps);
        }
    }

    private void azC() {
        this.dmH = new c<Void>(this) { // from class: com.mimikko.user.function.findpsw.FindPasswordByEmailActivity.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                FindPasswordByEmailActivity.this.cWK.add(XI());
                FindPasswordByEmailActivity.this.fl(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(Void r3) {
                FindPasswordByEmailActivity.this.fB(bhl.J(FindPasswordByEmailActivity.this.getContext(), b.q.send_verify_code_success));
                FindPasswordByEmailActivity.this.countDown();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (z) {
                    return;
                }
                FindPasswordByEmailActivity.this.handler.postDelayed(FindPasswordByEmailActivity.this.dmJ, FloatBallView.cfW);
            }
        };
    }

    /* renamed from: com.mimikko.user.function.findpsw.FindPasswordByEmailActivity$2, reason: invalid class name */
    class AnonymousClass2 extends c<UserEntity> {
        AnonymousClass2(Context context) {
            super(context);
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
            FindPasswordByEmailActivity.this.cWK.add(XI());
            FindPasswordByEmailActivity.this.fk(false);
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(UserEntity userEntity) {
            FindPasswordByEmailActivity.this.dmD.setProgress(100);
            if (bma.aCU().Xq()) {
                bma.aCU().logout();
                FindPasswordByEmailActivity.this.fB(FindPasswordByEmailActivity.this.getString(b.q.login_again));
            } else {
                FindPasswordByEmailActivity.this.fB(FindPasswordByEmailActivity.this.getString(b.q.find_password_success));
            }
            Observable.timer(1000L, TimeUnit.MILLISECONDS).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.user.function.findpsw.-$$Lambda$FindPasswordByEmailActivity$2$ZIqKrIT-44urpNuiLhyKjp9Q12s
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    FindPasswordByEmailActivity.AnonymousClass2.this.d((Long) obj);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void d(Long l) throws Exception {
            FindPasswordByEmailActivity.this.finish();
        }

        @Override // com.mimikko.common.network.c, io.reactivex.Observer
        public void onError(Throwable th) {
            FindPasswordByEmailActivity.this.dmD.setProgress(-1);
            super.onError(th);
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            FindPasswordByEmailActivity.this.handler.postDelayed(FindPasswordByEmailActivity.this.dmJ, FloatBallView.cfW);
        }
    }

    private void aAy() {
        this.dps = new AnonymousClass2(this);
    }

    public void fl(boolean z) {
        this.dmC.setEnabled(z);
    }

    public void fk(boolean z) {
        this.dmA.setEnabled(z);
        this.dmB.setEnabled(z);
        this.dpr.setEnabled(z);
        this.dpq.setEnabled(z);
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
            this.dmK = new CountDownTimer(60000L, 1000L) { // from class: com.mimikko.user.function.findpsw.FindPasswordByEmailActivity.3
                @Override // android.os.CountDownTimer
                public void onTick(long j) {
                    FindPasswordByEmailActivity.this.dmC.setText(FindPasswordByEmailActivity.this.getResources().getString(b.q.left_verify_seconds, Long.valueOf(j / 1000)));
                }

                @Override // android.os.CountDownTimer
                public void onFinish() {
                    FindPasswordByEmailActivity.this.dmC.setText(FindPasswordByEmailActivity.this.getString(b.q.get_verify_code));
                    FindPasswordByEmailActivity.this.dmC.setEnabled(true);
                }
            };
        }
        this.dmK.start();
    }
}
