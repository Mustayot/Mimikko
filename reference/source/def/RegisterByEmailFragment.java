/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.blm
 * 原始类名 : RegisterByEmailFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/blm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.PorterDuff;
import android.os.Bundle;
import android.os.CountDownTimer;
import android.os.Handler;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.content.LocalBroadcastManager;
import android.text.TextUtils;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageView;
import com.mimikko.common.network.a;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;
import com.mimikko.user.b;
import com.mimikko.user.beans.EmailSignInForm;
import com.mimikko.user.beans.models.UserEntity;
import DoubleSupplier.reactivex.disposables.CompositeDisposable;

/* compiled from: RegisterByEmailFragment.java */
/* loaded from: classes3.dex */
public class RegisterByEmailFragment extends BaseFragment {
    private EditText dmA;
    private EditText dmB;
    private Button dmC;
    private ImageView dmE;
    private blo dmG;
    private com.mimikko.common.network.c<Void> dmH;
    private CountDownTimer dmK;
    private ImageView dpn;
    private EditText dpr;
    private LocalBroadcastManager dsn;
    private BroadcastReceiver dso;
    private EditText dsp;
    private EditText dsq;
    private EditText dsr;
    private ImageView dss;
    private ImageView dst;
    private ImageView dsu;
    private ImageView dsv;
    private com.mimikko.common.network.c<UserEntity> dsw;
    private Handler handler = new Handler();
    private CompositeDisposable cWK = new CompositeDisposable();
    private Runnable dmJ = new Runnable() { // from class: def.-$$Lambda$blm$fucnvUuxhOSoa6ZvlQSlCImfm8Q
        @Override // java.lang.Runnable
        public final void run() {
            blm.this.afE();
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void afE() {
        fk(true);
    }

    @Override // android.support.v4.app.Fragment
    public void onViewCreated(@NonNull View view, @Nullable Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.dmA = (EditText) view.findViewById(b.i.et_register_email_content);
        this.dmB = (EditText) view.findViewById(b.i.et_register_email_verify_code);
        this.dsp = (EditText) view.findViewById(b.i.et_register_email_invitation_code);
        this.dsq = (EditText) view.findViewById(b.i.tv_register_email_user_id);
        this.dpr = (EditText) view.findViewById(b.i.et_register_email_pswd);
        this.dsr = (EditText) view.findViewById(b.i.et_register_email_pswd_repeat);
        this.dmC = (Button) view.findViewById(b.i.btn_register_email_send_code);
        this.dmE = (ImageView) view.findViewById(b.i.iv_register_email_content);
        this.dss = (ImageView) view.findViewById(b.i.iv_register_email_verify_code);
        this.dst = (ImageView) view.findViewById(b.i.iv_register_email_user_id);
        this.dpn = (ImageView) view.findViewById(b.i.iv_register_email_pswd);
        this.dsu = (ImageView) view.findViewById(b.i.iv_register_email_pswd_repeat);
        this.dsv = (ImageView) view.findViewById(b.i.iv_register_email_invitation_code);
        if (bja.auY().avd()) {
            cd(bja.auY().getSkinThemeColor(), getResources().getColor(b.f.white));
        }
        acl();
        ZR();
    }

    private void acl() {
        this.dmG = (blo) com.mimikko.common.network.a.cl(getContext()).create(blo.class);
        aBB();
        aBC();
    }

    private void ZR() {
        this.dmC.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$blm$PK0McnUccji8uyWq3nbxhAB1sMQ
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                blm.this.bJ(view);
            }
        });
        adX();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bJ(View view) {
        azA();
    }

    private void aBB() {
        this.dmH = new com.mimikko.common.network.c<Void>(getContext()) { // from class: def.blm.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                blm.this.cWK.add(XI());
                blm.this.fl(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(Void r3) {
                blm.this.fB(bhl.J(blm.this.getContext(), b.q.send_verify_code_success));
                blm.this.azI();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (z) {
                    return;
                }
                blm.this.fl(true);
            }
        };
    }

    private void aBC() {
        this.dsw = new com.mimikko.common.network.c<UserEntity>(getContext()) { // from class: def.blm.2
            @Override // com.mimikko.common.network.c
            public void onStart() {
                blm.this.cWK.add(XI());
                blm.this.fk(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(UserEntity userEntity) {
                blm.this.fB(blm.this.getContext().getString(b.q.register_success));
                blm.this.getActivity().finish();
            }

            @Override // com.mimikko.common.network.c, io.reactivex.Observer
            public void onError(Throwable th) {
                super.onError(th);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                blm.this.handler.postDelayed(blm.this.dmJ, FloatBallView.cfW);
            }
        };
    }

    private void azA() {
        String trim = this.dmA.getText().toString().trim();
        if (TextUtils.isEmpty(trim) || !bhi.is(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_email));
        } else {
            com.mimikko.common.network.a.a(this.dmG.lo(trim), this.dmH);
        }
    }

    private void adX() {
        this.dsn = LocalBroadcastManager.getInstance(getActivity());
        IntentFilter intentFilter = new IntentFilter("registerByEmail");
        this.dso = new BroadcastReceiver() { // from class: def.blm.3
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                blm.this.aBD();
            }
        };
        this.dsn.registerReceiver(this.dso, intentFilter);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aBD() {
        String trim = this.dmA.getText().toString().trim();
        String trim2 = this.dmB.getText().toString().trim();
        String trim3 = this.dsq.getText().toString().trim();
        String trim4 = this.dpr.getText().toString().trim();
        String trim5 = this.dsr.getText().toString().trim();
        String trim6 = this.dsp.getText().toString().trim();
        if (bhl.ij(trim) || bhl.ij(trim2) || bhl.ij(trim3) || bhl.ij(trim4) || bhl.ij(trim5)) {
            fB(bhl.J(getContext(), b.q.msg_empty));
            return;
        }
        if (!bhi.is(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_email));
            return;
        }
        if (!trim4.equals(trim5)) {
            fB("阁下,两次密码不一致~");
        } else if (bhl.ac(getContext(), trim3)) {
            com.mimikko.common.network.a.a(this.dmG.b(new R.b(new EmailSignInForm(trim, trim3, com.mimikko.common.utils.f.eE(trim4), com.mimikko.common.utils.f.eE(trim5), trim2, trim6)).XH()), this.dsw);
        }
    }

    public void fl(boolean z) {
        this.dmC.setEnabled(z);
    }

    public void fk(boolean z) {
        this.dmA.setEnabled(z);
        this.dmB.setEnabled(z);
        this.dsp.setEnabled(z);
        this.dsq.setEnabled(z);
        this.dpr.setEnabled(z);
        this.dsr.setEnabled(z);
        this.dmC.setEnabled(z);
    }

    public void azI() {
        if (this.dmK == null) {
            this.dmK = new CountDownTimer(60000L, 1000L) { // from class: def.blm.4
                @Override // android.os.CountDownTimer
                public void onTick(long j) {
                    blm.this.dmC.setText(blm.this.getResources().getString(b.q.left_verify_seconds, Long.valueOf(j / 1000)));
                }

                @Override // android.os.CountDownTimer
                public void onFinish() {
                    blm.this.dmC.setText(blm.this.getString(b.q.get_verify_code));
                    blm.this.fl(true);
                }
            };
        }
        this.dmK.start();
    }

    @Override // android.support.v4.app.Fragment
    public void onDestroy() {
        if (this.handler != null && this.dmJ != null) {
            this.handler.removeCallbacks(this.dmJ);
        }
        if (this.dsn != null && this.dso != null) {
            this.dsn.unregisterReceiver(this.dso);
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

    @Override // def.bfv
    protected int getLayoutId() {
        return b.l.fragment_register_by_email;
    }

    public void cd(int i, int i2) {
        this.dmE.setColorFilter(i2);
        this.dss.setColorFilter(i2);
        this.dst.setColorFilter(i2);
        this.dpn.setColorFilter(i2);
        this.dsu.setColorFilter(i2);
        this.dsv.setColorFilter(i2);
        this.dmC.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
        a(this.dpr, i2);
        a(this.dmA, i2);
        a(this.dmB, i2);
        a(this.dsq, i2);
        a(this.dsr, i2);
        a(this.dsp, i2);
    }

    private void a(EditText editText, int i) {
        editText.setTextColor(i);
        editText.setHintTextColor(i);
    }
}
