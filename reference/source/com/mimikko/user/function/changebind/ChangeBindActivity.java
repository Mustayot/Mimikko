package com.mimikko.user.function.changebind;

import android.graphics.PorterDuff;
import android.os.CountDownTimer;
import android.support.v7.widget.AppCompatImageView;
import android.text.TextUtils;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
import com.dd.processbutton.iml.ActionProcessButton;
import com.mimikko.common.config.enums.LoginType;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.user.b;
import com.mimikko.user.function.changebind.a;
import def.atr;
import def.bhl;
import def.fc;
import def.ff;
import io.reactivex.functions.Consumer;

@ff(path = "/user/changebind")
/* loaded from: classes2.dex */
public class ChangeBindActivity extends MvpActivity<b> implements a.b {
    private ActionProcessButton dmD;
    private CountDownTimer dmK;
    private AppCompatImageView dmQ;
    private AppCompatImageView dmR;
    private AppCompatImageView dmS;
    private EditText dmT;
    private EditText dmU;
    private EditText dmV;
    private Button dmW;
    private TextView dmX;

    @fc
    String type;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.dmQ = (AppCompatImageView) kf(b.i.iv_history_pic);
        this.dmR = (AppCompatImageView) kf(b.i.iv_content_pic);
        this.dmS = (AppCompatImageView) kf(b.i.iv_send_pic);
        this.dmT = (EditText) kf(b.i.et_history_content);
        this.dmU = (EditText) kf(b.i.et_content);
        this.dmV = (EditText) kf(b.i.et_verify_code);
        this.dmX = (TextView) kf(b.i.tv_hint_content);
        this.dmW = (Button) kf(b.i.btn_send_code);
        this.dmD = (ActionProcessButton) kf(b.i.btn_confirm);
        eP(true);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        atr.XL().inject(this);
        if (TextUtils.isEmpty(this.type)) {
            finish();
        } else {
            ((b) this.cYO).kp(this.type);
            ko(this.type);
        }
    }

    private void ko(String str) {
        if (str.equals(LoginType.MOBILE_PHONE.name())) {
            this.dmQ.setImageDrawable(getResources().getDrawable(b.h.ic_line_phone));
            this.dmR.setImageDrawable(getResources().getDrawable(b.h.ic_line_phone));
            this.dmT.setHint(getString(b.q.msg_hint_history_phone));
            this.dmU.setHint(getString(b.q.phone_hint));
            this.dmX.setText(getString(b.q.verify_notice_phone));
            setTitle(getString(b.q.text_title_change_phone));
            return;
        }
        if (str.equals(LoginType.EMAIL.name())) {
            this.dmQ.setImageDrawable(getResources().getDrawable(b.h.ic_line_email));
            this.dmR.setImageDrawable(getResources().getDrawable(b.h.ic_line_email));
            this.dmT.setHint(getString(b.q.msg_hint_history_email));
            this.dmU.setHint(getString(b.q.email_hint));
            this.dmX.setText(getString(b.q.verify_notice_email));
            setTitle(getString(b.q.text_title_change_email));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ay(Object obj) throws Exception {
        azG();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        aX(this.dmW).subscribe(new Consumer() { // from class: com.mimikko.user.function.changebind.-$$Lambda$ChangeBindActivity$C_bzYFs_6DYulX6Cog86x2-igyo
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                ChangeBindActivity.this.ay(obj);
            }
        });
        aX(this.dmD).subscribe(new Consumer() { // from class: com.mimikko.user.function.changebind.-$$Lambda$ChangeBindActivity$9QRVzg8QYu6EyGR8ittNChcZPuc
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                ChangeBindActivity.this.bi(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bi(Object obj) throws Exception {
        azF();
    }

    private void azF() {
        ((b) this.cYO).c(this.type, bhl.o(this.dmT), bhl.o(this.dmU), bhl.o(this.dmV));
    }

    private void azG() {
        ((b) this.cYO).h(this.type, bhl.o(this.dmT), bhl.o(this.dmU));
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: azH, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_change_bind;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dmQ.setColorFilter(i4);
        this.dmR.setColorFilter(i4);
        this.dmS.setColorFilter(i4);
        this.dmW.getBackground().setColorFilter(i, PorterDuff.Mode.SRC);
        this.dmD.getBackground().setColorFilter(i, PorterDuff.Mode.SRC);
    }

    @Override // com.mimikko.user.function.changebind.a.b
    public void fl(boolean z) {
        this.dmW.setEnabled(z);
    }

    @Override // com.mimikko.user.function.changebind.a.b
    public void azI() {
        if (this.dmK == null) {
            this.dmK = new CountDownTimer(60000L, 1000L) { // from class: com.mimikko.user.function.changebind.ChangeBindActivity.1
                @Override // android.os.CountDownTimer
                public void onTick(long j) {
                    ChangeBindActivity.this.dmW.setText(ChangeBindActivity.this.getResources().getString(b.q.left_verify_seconds, Long.valueOf(j / 1000)));
                }

                @Override // android.os.CountDownTimer
                public void onFinish() {
                    ChangeBindActivity.this.dmW.setText(ChangeBindActivity.this.getString(b.q.get_verify_code));
                    ChangeBindActivity.this.fl(true);
                }
            };
        }
        this.dmK.start();
    }

    @Override // com.mimikko.user.function.changebind.a.b
    public void fm(boolean z) {
        this.dmD.setProgress(z ? 1 : 0);
        this.dmD.setEnabled(!z);
        this.dmT.setEnabled(!z);
        this.dmU.setEnabled(!z);
        this.dmV.setEnabled(!z);
        this.dmW.setEnabled(!z);
    }

    @Override // com.mimikko.user.function.changebind.a.b
    public void azJ() {
        this.dmD.setProgress(100);
        finish();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        if (this.dmK != null) {
            this.dmK.cancel();
            this.dmK = null;
        }
    }
}
