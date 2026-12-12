/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bln
 * 原始类名 : RegisterByPhoneFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bln.smali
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
import com.mimikko.user.beans.PhoneSignInForm;
import com.mimikko.user.beans.models.UserEntity;
import DoubleSupplier.reactivex.disposables.CompositeDisposable;

/* compiled from: RegisterByPhoneFragment.java */
/* loaded from: classes3.dex */
public class RegisterByPhoneFragment extends BaseFragment {
    private EditText dmB;
    private Button dmC;
    private blo dmG;
    private com.mimikko.common.network.c<Void> dmH;
    private CountDownTimer dmK;
    private EditText dmM;
    private ImageView dmN;
    private ImageView dpn;
    private EditText dpr;
    private EditText dpu;
    private LocalBroadcastManager dsn;
    private BroadcastReceiver dso;
    private EditText dsp;
    private EditText dsq;
    private ImageView dst;
    private ImageView dsv;
    private com.mimikko.common.network.c<UserEntity> dsw;
    private ImageView dsy;
    private ImageView dsz;
    private Handler handler = new Handler();
    private CompositeDisposable cWK = new CompositeDisposable();
    Runnable dmJ = new Runnable() { // from class: def.-$$Lambda$bln$3r3OuEwNj7pEpzdN4HNwrOnMzvQ
        @Override // java.lang.Runnable
        public final void run() {
            bln.this.afE();
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void afE() {
        fk(true);
    }

    @Override // android.support.v4.app.Fragment
    public void onViewCreated(@NonNull View view, @Nullable Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.dmM = (EditText) view.findViewById(b.i.et_register_phone);
        this.dmB = (EditText) view.findViewById(b.i.et_phone_verify_code);
        this.dsp = (EditText) view.findViewById(b.i.et_phone_invite_code);
        this.dsq = (EditText) view.findViewById(b.i.et_register_phone_user_id);
        this.dpr = (EditText) view.findViewById(b.i.et_register_phone_pswd);
        this.dpu = (EditText) view.findViewById(b.i.et_register_phone_pswd_repeat);
        this.dmC = (Button) view.findViewById(b.i.btn_register_phone_send_code);
        this.dmN = (ImageView) view.findViewById(b.i.iv_register_phone_pic);
        this.dsy = (ImageView) view.findViewById(b.i.iv_register_phone_verify_code);
        this.dst = (ImageView) view.findViewById(b.i.iv_register_phone_user_id);
        this.dpn = (ImageView) view.findViewById(b.i.iv_register_phone_pswd);
        this.dsz = (ImageView) view.findViewById(b.i.iv_register_phone_pswd_repeat);
        this.dsv = (ImageView) view.findViewById(b.i.iv_register_phone_invite_code);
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
        adX();
        this.dmC.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$bln$Sq2ebItvkfrZueot5FCSC9Hjw84
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                bln.this.bJ(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bJ(View view) {
        azA();
    }

    private void aBB() {
        this.dmH = new com.mimikko.common.network.c<Void>(getContext()) { // from class: def.bln.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                bln.this.cWK.add(XI());
                bln.this.fl(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(Void r3) {
                bln.this.fB(bhl.J(bln.this.getContext(), b.q.send_verify_code_success));
                bln.this.azI();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (z) {
                    return;
                }
                bln.this.fl(true);
            }
        };
    }

    private void aBC() {
        this.dsw = new com.mimikko.common.network.c<UserEntity>(getContext()) { // from class: def.bln.2
            @Override // com.mimikko.common.network.c
            public void onStart() {
                bln.this.cWK.add(XI());
                bln.this.fk(false);
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(UserEntity userEntity) {
                bln.this.fB(bln.this.getContext().getString(b.q.register_success));
                bln.this.getActivity().finish();
            }

            @Override // com.mimikko.common.network.c, io.reactivex.Observer
            public void onError(Throwable th) {
                super.onError(th);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                bln.this.handler.postDelayed(bln.this.dmJ, FloatBallView.cfW);
            }
        };
    }

    private void azA() {
        String trim = this.dmM.getText().toString().trim();
        if (TextUtils.isEmpty(trim) || !bhi.ir(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_phone));
        } else {
            com.mimikko.common.network.a.a(this.dmG.lk(trim), this.dmH);
        }
    }

    private void adX() {
        this.dsn = LocalBroadcastManager.getInstance(getActivity());
        IntentFilter intentFilter = new IntentFilter("registerByPhone");
        this.dso = new BroadcastReceiver() { // from class: def.bln.3
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                bln.this.aBD();
            }
        };
        this.dsn.registerReceiver(this.dso, intentFilter);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aBD() {
        String trim = this.dmM.getText().toString().trim();
        String trim2 = this.dmB.getText().toString().trim();
        String trim3 = this.dsq.getText().toString().trim();
        String trim4 = this.dpr.getText().toString().trim();
        String trim5 = this.dpu.getText().toString().trim();
        String trim6 = this.dsp.getText().toString().trim();
        if (bhl.ij(trim) || bhl.ij(trim2) || bhl.ij(trim3) || bhl.ij(trim4) || bhl.ij(trim5)) {
            fB(bhl.J(getContext(), b.q.msg_empty));
            return;
        }
        if (!bhi.ir(trim)) {
            fB(bhl.J(getContext(), b.q.msg_info_regex_wrong_phone));
            return;
        }
        if (!trim4.equals(trim5)) {
            fB("阁下,两次密码不一致~");
        } else if (bhl.ac(getContext(), trim3)) {
            com.mimikko.common.network.a.a(this.dmG.a(new R.b(new PhoneSignInForm(trim, trim3, com.mimikko.common.utils.f.eE(trim4), com.mimikko.common.utils.f.eE(trim5), trim2, trim6)).XH()), this.dsw);
        }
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

    public void azI() {
        if (this.dmK == null) {
            this.dmK = new CountDownTimer(60000L, 1000L) { // from class: def.bln.4
                @Override // android.os.CountDownTimer
                public void onTick(long j) {
                    bln.this.dmC.setText(bln.this.getResources().getString(b.q.left_verify_seconds, Long.valueOf(j / 1000)));
                }

                @Override // android.os.CountDownTimer
                public void onFinish() {
                    bln.this.dmC.setText(bln.this.getString(b.q.get_verify_code));
                    bln.this.fl(true);
                }
            };
        }
        this.dmK.start();
    }

    public void fl(boolean z) {
        this.dmC.setEnabled(z);
    }

    public void fk(boolean z) {
        this.dmM.setEnabled(z);
        this.dmB.setEnabled(z);
        this.dsp.setEnabled(z);
        this.dsq.setEnabled(z);
        this.dpr.setEnabled(z);
        this.dpu.setEnabled(z);
        this.dmC.setEnabled(z);
    }

    public void cd(int i, int i2) {
        this.dmN.setColorFilter(i2);
        this.dsy.setColorFilter(i2);
        this.dst.setColorFilter(i2);
        this.dpn.setColorFilter(i2);
        this.dsz.setColorFilter(i2);
        this.dsv.setColorFilter(i2);
        this.dmC.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
        a(this.dpr, i2);
        a(this.dmM, i2);
        a(this.dmB, i2);
        a(this.dsq, i2);
        a(this.dpu, i2);
        a(this.dsp, i2);
    }

    private void a(EditText editText, int i) {
        editText.setTextColor(i);
        editText.setHintTextColor(i);
    }

    @Override // def.bfv
    protected int getLayoutId() {
        return b.l.fragment_register_by_phone;
    }
}
