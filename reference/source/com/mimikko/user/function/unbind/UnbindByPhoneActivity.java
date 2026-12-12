package com.mimikko.user.function.unbind;

import android.annotation.SuppressLint;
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

@ff(path = "/user/unbind/phone")
/* loaded from: classes2.dex */
public class UnbindByPhoneActivity extends MvpActivity<b> implements a.InterfaceC0103a {
    EditText dmB;
    private Button dmC;
    private ActionProcessButton dmD;
    private ImageView dmF;
    private blo dmG;
    private c<Void> dmH;
    private CountDownTimer dmK;
    EditText dmM;
    private ImageView dmN;
    private UnbindUIInfo dub;
    private c<UserEntity> duc;

    @fc
    String type;
    Handler handler = new Handler();
    private CompositeDisposable cWK = new CompositeDisposable();
    private Runnable dmJ = new Runnable() { // from class: com.mimikko.user.function.unbind.-$$Lambda$UnbindByPhoneActivity$V9qe-Mdes1dcDOA6HtcGfHoUg8w
        @Override // java.lang.Runnable
        public final void run() {
            UnbindByPhoneActivity.this.ZO();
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
        return b.l.activity_unbind_by_phone;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dmN.setColorFilter(i4);
        this.dmF.setColorFilter(i4);
        this.dmC.getBackground().setColorFilter(i, PorterDuff.Mode.SRC);
        this.dmD.getBackground().setColorFilter(i, PorterDuff.Mode.SRC);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.dmM = (EditText) kf(b.i.et_unbind_phone_content);
        this.dmB = (EditText) kf(b.i.et_unbind_phone_verify_code);
        this.dmC = (Button) kf(b.i.btn_unbind_phone_send_verify_code);
        this.dmD = (ActionProcessButton) kf(b.i.btn_unbind_phone_confirm);
        this.dmN = (ImageView) kf(b.i.iv_unbind_phone_content);
        this.dmF = (ImageView) kf(b.i.iv_unbind_phone_verify_code);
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
        aCm();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    @SuppressLint({"CheckResult"})
    public void acf() {
        aX(this.dmC).subscribe(new Consumer() { // from class: com.mimikko.user.function.unbind.-$$Lambda$UnbindByPhoneActivity$2JYAi2tl3aulb04FjcBoFyW-oNQ
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                UnbindByPhoneActivity.this.ay(obj);
            }
        });
        aX(this.dmD).subscribe(new Consumer() { // from class: com.mimikko.user.function.unbind.-$$Lambda$UnbindByPhoneActivity$W_AmThA5yGxlDE_yVG_c-CkzZd0
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                UnbindByPhoneActivity.this.bi(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ay(Object obj) throws Exception {
        azA();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bi(Object obj) throws Exception {
        aCl();
    }

    private void aCl() {
        String trim = this.dmB.getText().toString().trim();
        String trim2 = this.dmM.getText().toString().trim();
        if (bhl.ij(trim2) || bhl.ij(trim)) {
            fB(bhl.J(getContext(), b.q.msg_empty));
            return;
        }
        if (!bhi.ir(trim2)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_phone));
        }
        switch (this.dub.getType()) {
            case 0:
                com.mimikko.common.network.a.a(this.dmG.ar(trim2, trim), this.duc);
                break;
            case 1:
                com.mimikko.common.network.a.a(this.dmG.as(trim2, trim), this.duc);
                break;
            case 2:
                com.mimikko.common.network.a.a(this.dmG.e(AuthType.QQ.ordinal(), trim2, trim), this.duc);
                break;
            case 3:
                com.mimikko.common.network.a.a(this.dmG.e(AuthType.WEIXIN.ordinal(), trim2, trim), this.duc);
                break;
        }
    }

    private void azA() {
        String trim = this.dmM.getText().toString().trim();
        if (TextUtils.isEmpty(trim) || !bhi.ir(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_phone));
        } else {
            com.mimikko.common.network.a.a(this.dmG.ll(trim), this.dmH);
        }
    }

    private void azC() {
        this.dmH = new c<Void>(this) { // from class: com.mimikko.user.function.unbind.UnbindByPhoneActivity.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                UnbindByPhoneActivity.this.cWK.add(XI());
                UnbindByPhoneActivity.this.dmC.setEnabled(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(Void r3) {
                UnbindByPhoneActivity.this.fB(bhl.J(UnbindByPhoneActivity.this.getContext(), b.q.send_verify_code_success));
                UnbindByPhoneActivity.this.countDown();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (z) {
                    return;
                }
                UnbindByPhoneActivity.this.handler.postDelayed(UnbindByPhoneActivity.this.dmJ, FloatBallView.cfW);
            }
        };
    }

    private void aCm() {
        this.duc = new c<UserEntity>(this) { // from class: com.mimikko.user.function.unbind.UnbindByPhoneActivity.2
            @Override // com.mimikko.common.network.c
            public void onStart() {
                UnbindByPhoneActivity.this.cWK.add(XI());
                UnbindByPhoneActivity.this.fk(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(UserEntity userEntity) {
                UnbindByPhoneActivity.this.dmD.setProgress(100);
                UnbindByPhoneActivity.this.fB(UnbindByPhoneActivity.this.getContext().getString(UnbindByPhoneActivity.this.dub.getSuccessToastRes()));
                if (UnbindByPhoneActivity.this.f(userEntity)) {
                    UnbindByPhoneActivity.this.setResult(-1);
                    UnbindByPhoneActivity.this.finish();
                }
            }

            @Override // com.mimikko.common.network.c, io.reactivex.Observer
            public void onError(Throwable th) {
                UnbindByPhoneActivity.this.dmD.setProgress(-1);
                super.onError(th);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                UnbindByPhoneActivity.this.handler.postDelayed(UnbindByPhoneActivity.this.dmJ, FloatBallView.cfW);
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

    /* JADX INFO: Access modifiers changed from: private */
    public void countDown() {
        if (this.dmK == null) {
            this.dmK = new CountDownTimer(60000L, 1000L) { // from class: com.mimikko.user.function.unbind.UnbindByPhoneActivity.3
                @Override // android.os.CountDownTimer
                public void onTick(long j) {
                    UnbindByPhoneActivity.this.dmC.setText(UnbindByPhoneActivity.this.getResources().getString(b.q.left_verify_seconds, Long.valueOf(j / 1000)));
                }

                @Override // android.os.CountDownTimer
                public void onFinish() {
                    UnbindByPhoneActivity.this.dmC.setText(UnbindByPhoneActivity.this.getString(b.q.get_verify_code));
                    UnbindByPhoneActivity.this.dmC.setEnabled(true);
                }
            };
        }
        this.dmK.start();
    }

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
