package com.mimikko.user.function.changepsw;

import android.content.Context;
import android.content.DialogInterface;
import android.graphics.PorterDuff;
import android.os.Handler;
import android.text.TextUtils;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import com.dd.processbutton.iml.ActionProcessButton;
import com.mimikko.common.network.a;
import com.mimikko.common.network.c;
import com.mimikko.common.utils.f;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.user.b;
import com.mimikko.user.beans.models.UserEntity;
import com.mimikko.user.function.changepsw.ChangePasswordActivity;
import def.atr;
import def.bfz;
import def.bhl;
import def.blo;
import def.ff;
import def.ib;
import def.is;
import io.reactivex.Observable;
import io.reactivex.disposables.CompositeDisposable;
import io.reactivex.functions.Consumer;
import java.util.concurrent.TimeUnit;

@ff(path = "/user/changepassword")
/* loaded from: classes2.dex */
public class ChangePasswordActivity extends BaseSkinActivity {
    ActionProcessButton dmD;
    private blo dmG;
    private ImageView dnb;
    private ImageView dnc;
    private ImageView dnd;
    private TextView dne;
    EditText dnf;
    EditText dng;
    EditText dnh;
    c<UserEntity> dni;
    Handler handler = new Handler();
    private CompositeDisposable cWK = new CompositeDisposable();
    Runnable dmJ = new Runnable() { // from class: com.mimikko.user.function.changepsw.-$$Lambda$ChangePasswordActivity$WdOdUqnO365h5ClKuR6QjnBBdeM
        @Override // java.lang.Runnable
        public final void run() {
            ChangePasswordActivity.this.ZO();
        }
    };

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_change_password;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dnb.setColorFilter(i4, PorterDuff.Mode.SRC_ATOP);
        this.dnc.setColorFilter(i4, PorterDuff.Mode.SRC_ATOP);
        this.dnd.setColorFilter(i4, PorterDuff.Mode.SRC_ATOP);
        this.dne.setTextColor(i);
        this.dmD.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        eP(true);
        this.dnf = (EditText) kf(b.i.et_change_pswd_old);
        this.dng = (EditText) kf(b.i.et_change_pswd_new);
        this.dnh = (EditText) kf(b.i.et_change_pswd_confirm);
        this.dmD = (ActionProcessButton) kf(b.i.btn_change_pswd_confirm);
        this.dnb = (ImageView) kf(b.i.iv_change_pswd_old);
        this.dnc = (ImageView) kf(b.i.iv_change_pswd_new);
        this.dnd = (ImageView) kf(b.i.iv_change_pswd_confirm);
        this.dne = (TextView) kf(b.i.tv_change_pswd_forget);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.dmG = (blo) a.cl(this).create(blo.class);
        azN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bI(View view) {
        azO();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.dne.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.user.function.changepsw.-$$Lambda$ChangePasswordActivity$U3O54F1-gsLuDpbAgEQQfOl8Z9U
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ChangePasswordActivity.this.bI(view);
            }
        });
        aX(this.dmD).subscribe(new Consumer() { // from class: com.mimikko.user.function.changepsw.-$$Lambda$ChangePasswordActivity$hg-ujSpHMEK_zgveEQpcxBm_-DY
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                ChangePasswordActivity.this.bi(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bi(Object obj) throws Exception {
        azM();
    }

    private void azM() {
        String trim = this.dnf.getText().toString().trim();
        String trim2 = this.dng.getText().toString().trim();
        if (TextUtils.isEmpty(trim) || TextUtils.isEmpty(trim2)) {
            fB(bhl.J(getContext(), b.q.msg_empty));
        } else if (trim.equals(trim2)) {
            fB("阁下,新密码和原密码不可以相同哦~");
        } else {
            a.a(this.dmG.ao(f.eE(trim), trim2), this.dni);
        }
    }

    /* renamed from: com.mimikko.user.function.changepsw.ChangePasswordActivity$1, reason: invalid class name */
    class AnonymousClass1 extends c<UserEntity> {
        AnonymousClass1(Context context) {
            super(context);
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
            ChangePasswordActivity.this.cWK.add(XI());
            ChangePasswordActivity.this.fk(false);
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(UserEntity userEntity) {
            ChangePasswordActivity.this.dmD.setProgress(100);
            ChangePasswordActivity.this.fB(ChangePasswordActivity.this.getString(b.q.change_password_success));
            Observable.just(userEntity).delay(1000L, TimeUnit.MILLISECONDS).subscribe(new Consumer() { // from class: com.mimikko.user.function.changepsw.-$$Lambda$ChangePasswordActivity$1$NagfhhZgaVq1kXG49IyrWZDwt3c
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ChangePasswordActivity.AnonymousClass1.this.b((UserEntity) obj);
                }
            }, new Consumer() { // from class: com.mimikko.user.function.changepsw.-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ((Throwable) obj).printStackTrace();
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void b(UserEntity userEntity) throws Exception {
            ChangePasswordActivity.this.finish();
        }

        @Override // com.mimikko.common.network.c, io.reactivex.Observer
        public void onError(Throwable th) {
            ChangePasswordActivity.this.dmD.setProgress(-1);
            super.onError(th);
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            ChangePasswordActivity.this.handler.postDelayed(ChangePasswordActivity.this.dmJ, FloatBallView.cfW);
        }
    }

    private void azN() {
        this.dni = new AnonymousClass1(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ZO() {
        fk(true);
    }

    public void fk(boolean z) {
        this.dnf.setEnabled(z);
        this.dng.setEnabled(z);
        this.dnh.setEnabled(z);
        this.dmD.setEnabled(z);
        this.dmD.setProgress(!z ? 1 : 0);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        if (this.handler != null && this.dmJ != null) {
            this.handler.removeCallbacks(this.dmJ);
        }
        if (this.cWK != null) {
            this.cWK.clear();
            this.dni = null;
        }
        super.onDestroy();
    }

    private void azO() {
        new bfz.a(getContext()).nM(b.q.user_forget_password).a(ib.b(Integer.valueOf(b.q.find_password_by_phone), Integer.valueOf(b.q.find_password_by_email)).j(new is() { // from class: com.mimikko.user.function.changepsw.-$$Lambda$lkgkOpqtgsIGB1GZXPfUrjW91to
            @Override // def.is
            public final Object apply(Object obj) {
                return ChangePasswordActivity.this.getString(((Integer) obj).intValue());
            }
        }).ve(), -1, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.changepsw.-$$Lambda$ChangePasswordActivity$C_FE6OBt2gzFu0hyrNdZxTKUCvY
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ChangePasswordActivity.this.p(dialogInterface, i);
            }
        }).b(b.q.cancel, (DialogInterface.OnClickListener) null).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void p(DialogInterface dialogInterface, int i) {
        finish();
        switch (i) {
            case 0:
                atr.XL().eA("/user/findpassword/phone").cn(this);
                break;
            case 1:
                atr.XL().eA("/user/findpassword/email").cn(this);
                break;
        }
        dialogInterface.dismiss();
    }
}
