package com.mimikko.user.function.unbind;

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
import com.mimikko.user.beans.UnbindUIInfo;
import com.mimikko.user.beans.models.UserEntity;
import com.mimikko.user.enums.AuthType;
import com.mimikko.user.function.unbind.a;
import def.atr;
import def.bhi;
import def.bhl;
import def.blo;
import def.bma;
import def.fc;
import def.ff;
import io.reactivex.disposables.CompositeDisposable;
import io.reactivex.functions.Consumer;

@ff(path = "/user/unbind/email")
/* loaded from: classes2.dex */
public class UnbindByEmailActivity extends MvpActivity<b> implements a.InterfaceC0103a {
    EditText dmA;
    EditText dmB;
    private Button dmC;
    private ActionProcessButton dmD;
    private ImageView dmE;
    private ImageView dmF;
    private blo dmG;
    private c<Void> dmH;
    private CountDownTimer dmK;
    private UnbindUIInfo dub;
    private c<UserEntity> duc;

    @fc
    String type;
    Handler handler = new Handler();
    private CompositeDisposable cWK = new CompositeDisposable();
    private Runnable dmJ = new Runnable() { // from class: com.mimikko.user.function.unbind.-$$Lambda$UnbindByEmailActivity$DuTk0xqUCpMSf1QwGHJxpxqjB9U
        @Override // java.lang.Runnable
        public final void run() {
            UnbindByEmailActivity.this.ZO();
        }
    };

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: aCi, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_unbind_by_email;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dmE.setColorFilter(i4);
        this.dmF.setColorFilter(i4);
        this.dmC.getBackground().setColorFilter(i, PorterDuff.Mode.SRC);
        this.dmD.getBackground().setColorFilter(i, PorterDuff.Mode.SRC);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.dmA = (EditText) kf(b.i.et_unbind_email_content);
        this.dmB = (EditText) kf(b.i.et_unbind_email_verify_code);
        this.dmC = (Button) kf(b.i.btn_unbind_email_send_verify_code);
        this.dmD = (ActionProcessButton) kf(b.i.btn_unbind_email_confirm);
        this.dmE = (ImageView) kf(b.i.iv_unbind_email_content);
        this.dmF = (ImageView) kf(b.i.iv_unbind_email_verify_code);
        eP(true);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        atr.XL().inject(this);
        if (TextUtils.isEmpty(this.type)) {
            finish();
            return;
        }
        this.dub = new UnbindUIInfo(this.type);
        if (!this.dub.isValid()) {
            finish();
            return;
        }
        if (bma.aCU().aCW() == null) {
            finish();
            return;
        }
        setTitle(this.dub.getTitleRes());
        this.dmG = (blo) com.mimikko.common.network.a.cl(this).create(blo.class);
        azC();
        aCk();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        aX(this.dmC).subscribe(new Consumer() { // from class: com.mimikko.user.function.unbind.-$$Lambda$UnbindByEmailActivity$xDl3bvaeae43P4meh4ZE70fpYZw
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                UnbindByEmailActivity.this.ay(obj);
            }
        });
        aX(this.dmD).subscribe(new Consumer() { // from class: com.mimikko.user.function.unbind.-$$Lambda$UnbindByEmailActivity$-jQf929EN471MnxvJbpXbXvhOFA
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                UnbindByEmailActivity.this.bi(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ay(Object obj) throws Exception {
        azA();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bi(Object obj) throws Exception {
        aCj();
    }

    private void aCj() {
        String trim = this.dmB.getText().toString().trim();
        String trim2 = this.dmA.getText().toString().trim();
        if (bhl.ij(trim2) || bhl.ij(trim)) {
            fB(bhl.J(getContext(), b.q.msg_empty));
            return;
        }
        if (!bhi.is(trim2)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_email));
        }
        switch (this.dub.getType()) {
            case 0:
                com.mimikko.common.network.a.a(this.dmG.at(trim2, trim), this.duc);
                break;
            case 1:
                com.mimikko.common.network.a.a(this.dmG.au(trim2, trim), this.duc);
                break;
            case 2:
                com.mimikko.common.network.a.a(this.dmG.f(AuthType.QQ.ordinal(), trim2, trim), this.duc);
                break;
            case 3:
                com.mimikko.common.network.a.a(this.dmG.f(AuthType.WEIXIN.ordinal(), trim2, trim), this.duc);
                break;
        }
    }

    private void azA() {
        String trim = this.dmA.getText().toString().trim();
        if (TextUtils.isEmpty(trim) || !bhi.is(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_email));
        } else {
            com.mimikko.common.network.a.a(this.dmG.lp(trim), this.dmH);
        }
    }

    private void azC() {
        this.dmH = new c<Void>(this) { // from class: com.mimikko.user.function.unbind.UnbindByEmailActivity.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                UnbindByEmailActivity.this.cWK.add(XI());
                UnbindByEmailActivity.this.dmC.setEnabled(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(Void r3) {
                UnbindByEmailActivity.this.fB(bhl.J(UnbindByEmailActivity.this.getContext(), b.q.send_verify_code_success));
                UnbindByEmailActivity.this.countDown();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (z) {
                    return;
                }
                UnbindByEmailActivity.this.handler.postDelayed(UnbindByEmailActivity.this.dmJ, FloatBallView.cfW);
            }
        };
    }

    private void aCk() {
        this.duc = new c<UserEntity>(this) { // from class: com.mimikko.user.function.unbind.UnbindByEmailActivity.2
            @Override // com.mimikko.common.network.c
            public void onStart() {
                UnbindByEmailActivity.this.cWK.add(XI());
                UnbindByEmailActivity.this.fk(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(UserEntity userEntity) {
                UnbindByEmailActivity.this.dmD.setProgress(100);
                UnbindByEmailActivity.this.fB(UnbindByEmailActivity.this.getContext().getString(UnbindByEmailActivity.this.dub.getSuccessToastRes()));
                if (UnbindByEmailActivity.this.f(userEntity)) {
                    UnbindByEmailActivity.this.setResult(-1);
                    UnbindByEmailActivity.this.finish();
                }
            }

            @Override // com.mimikko.common.network.c, io.reactivex.Observer
            public void onError(Throwable th) {
                UnbindByEmailActivity.this.dmD.setProgress(-1);
                super.onError(th);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                UnbindByEmailActivity.this.handler.postDelayed(UnbindByEmailActivity.this.dmJ, FloatBallView.cfW);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void countDown() {
        if (this.dmK == null) {
            this.dmK = new CountDownTimer(60000L, 1000L) { // from class: com.mimikko.user.function.unbind.UnbindByEmailActivity.3
                @Override // android.os.CountDownTimer
                public void onTick(long j) {
                    UnbindByEmailActivity.this.dmC.setText(UnbindByEmailActivity.this.getResources().getString(b.q.left_verify_seconds, Long.valueOf(j / 1000)));
                }

                @Override // android.os.CountDownTimer
                public void onFinish() {
                    UnbindByEmailActivity.this.dmC.setText(UnbindByEmailActivity.this.getString(b.q.get_verify_code));
                    UnbindByEmailActivity.this.dmC.setEnabled(true);
                }
            };
        }
        this.dmK.start();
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

    /* JADX INFO: Access modifiers changed from: private */
    public boolean f(UserEntity userEntity) {
        switch (this.dub.getType()) {
            case 0:
                return bma.aCU().lG(userEntity.getPhonenum());
            case 1:
                return bma.aCU().lF(userEntity.getEmail());
            case 2:
                return bma.aCU().lE(userEntity.getQqOpenid());
            case 3:
                return bma.aCU().lD(userEntity.getWxOpenid());
            default:
                return false;
        }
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
}
