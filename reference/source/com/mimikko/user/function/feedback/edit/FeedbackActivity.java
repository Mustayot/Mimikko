package com.mimikko.user.function.feedback.edit;

import android.app.Dialog;
import android.content.DialogInterface;
import android.os.Build;
import android.support.graphics.drawable.VectorDrawableCompat;
import android.support.v7.widget.DefaultItemAnimator;
import android.support.v7.widget.RecyclerView;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.user.b;
import com.mimikko.user.function.feedback.edit.FeedbackAnnexAdapter;
import com.mimikko.user.function.feedback.edit.a;
import def.atr;
import def.bfy;
import def.bfz;
import def.bgt;
import def.bgu;
import def.bhs;
import def.ff;
import io.reactivex.functions.Consumer;
import java.util.List;

@ff(eV = 1, path = "/user/feedback")
/* loaded from: classes2.dex */
public class FeedbackActivity extends MvpActivity<a.InterfaceC0092a> implements a.b {
    private static final int aKa = 500;
    private Dialog bXI;
    private RadioGroup dnP;
    private RadioButton dnQ;
    private RadioButton dnR;
    private RadioButton dnS;
    private TextView dnT;
    private TextView dnU;
    private TextView dnV;
    private TextView dnW;
    private TextView dnX;
    private TextView dnY;
    private EditText dnZ;
    private EditText doa;
    private EditText dob;
    private EditText dod;
    private EditText doe;
    private RecyclerView dof;
    private LinearLayout dog;
    private Button doh;
    private Dialog doi;
    private FeedbackAnnexAdapter doj;
    private TextView dok;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        bhs.a(this.dnT, i);
        bhs.a(this.dnU, i);
        bhs.a(this.dnV, i);
        bhs.a(this.dnW, i);
        bhs.a(this.dnX, i);
        this.doh.setBackgroundColor(i);
        a(this.dnQ, i);
        a(this.dnR, i);
        a(this.dnS, i);
    }

    private void a(RadioButton radioButton, int i) {
        VectorDrawableCompat create = VectorDrawableCompat.create(getResources(), b.h.ic_title_not_choice, getTheme());
        VectorDrawableCompat create2 = VectorDrawableCompat.create(getResources(), b.h.ic_title_choice, getTheme());
        create2.setTint(i);
        radioButton.setButtonDrawable(bgu.a(create, create2));
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: azR, reason: merged with bridge method [inline-methods] */
    public a.InterfaceC0092a acj() {
        return new d();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_feedback;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.dnP = (RadioGroup) findViewById(b.i.rg_feedback_group);
        this.dnQ = (RadioButton) findViewById(b.i.rbtn_feedback_bugs);
        this.dnR = (RadioButton) findViewById(b.i.rbtn_feedback_suggest);
        this.dnS = (RadioButton) findViewById(b.i.rbtn_feedback_thought);
        this.dnT = (TextView) findViewById(b.i.tv_feedback_title_feedback);
        this.dnU = (TextView) findViewById(b.i.tv_feedback_title_content);
        this.dnV = (TextView) findViewById(b.i.tv_feedback_title_annex);
        this.dnW = (TextView) findViewById(b.i.tv_feedback_title_contract);
        this.dnX = (TextView) findViewById(b.i.tv_feedback_title_more);
        this.dnY = (TextView) findViewById(b.i.tv_feedback_more_select_module);
        this.dnZ = (EditText) findViewById(b.i.et_feedback_content);
        this.doa = (EditText) findViewById(b.i.et_feedback_contract_qq);
        this.dob = (EditText) findViewById(b.i.et_feedback_contract_phone);
        this.dod = (EditText) findViewById(b.i.et_feedback_contract_email);
        this.doe = (EditText) findViewById(b.i.et_feedback_more_phone_model);
        this.dof = (RecyclerView) findViewById(b.i.rlv_feedback_annexs);
        this.dog = (LinearLayout) findViewById(b.i.layout_feedback_more_container);
        this.doh = (Button) findViewById(b.i.btn_feedback_request);
        this.dok = (TextView) findViewById(b.i.tv_feedback_tip_length);
        eP(true);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.dnQ.setChecked(true);
        this.doe.setText(Build.MODEL);
        this.dof.setHasFixedSize(true);
        this.dof.setItemAnimator(new DefaultItemAnimator());
        this.dnZ.addTextChangedListener(new a(this.dok));
        this.dnP.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: com.mimikko.user.function.feedback.edit.-$$Lambda$FeedbackActivity$-Yof4YxkoHZFc-RSekhdPv3Ixwg
            @Override // android.widget.RadioGroup.OnCheckedChangeListener
            public final void onCheckedChanged(RadioGroup radioGroup, int i) {
                FeedbackActivity.this.c(radioGroup, i);
            }
        });
        ((a.InterfaceC0092a) this.cYO).ZQ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(RadioGroup radioGroup, int i) {
        this.dog.setVisibility(i == b.i.rbtn_feedback_thought ? 8 : 0);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        b(b.q.feedback_edit_menu, new View.OnClickListener() { // from class: com.mimikko.user.function.feedback.edit.-$$Lambda$FeedbackActivity$7mVJjVnHaMSerLaB8NAQdOqkGdw
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FeedbackActivity.this.aL(view);
            }
        });
        kg(b.i.layout_feedback_more_select_modules).subscribe(new Consumer() { // from class: com.mimikko.user.function.feedback.edit.-$$Lambda$FeedbackActivity$yfie1VWVJYDsuAfaWAn-OXNPFAE
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                FeedbackActivity.this.bh(obj);
            }
        });
        aX(this.doh).subscribe(new Consumer() { // from class: com.mimikko.user.function.feedback.edit.-$$Lambda$FeedbackActivity$LSKlw-tVisuKb_gTFkqByGy5ahM
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                FeedbackActivity.this.bg(obj);
            }
        });
        this.dnZ.setOnTouchListener(new View.OnTouchListener() { // from class: com.mimikko.user.function.feedback.edit.-$$Lambda$FeedbackActivity$SlIG9yBPMEl1-6KGUGFQE1uuZ3s
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                boolean b;
                b = FeedbackActivity.this.b(view, motionEvent);
                return b;
            }
        });
        this.doj.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.user.function.feedback.edit.-$$Lambda$FeedbackActivity$Ai3MoFXep-hL36WKnP_xZaGlP3g
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                FeedbackActivity.this.n(baseQuickAdapter, view, i);
            }
        });
        this.doj.setOnItemLongClickListener(new BaseQuickAdapter.OnItemLongClickListener() { // from class: com.mimikko.user.function.feedback.edit.-$$Lambda$FeedbackActivity$Jvo65cemhm1v5A0QwHylAmoQppA
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemLongClickListener
            public final boolean onItemLongClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                boolean m;
                m = FeedbackActivity.this.m(baseQuickAdapter, view, i);
                return m;
            }
        });
        this.doj.a(new FeedbackAnnexAdapter.a() { // from class: com.mimikko.user.function.feedback.edit.-$$Lambda$FeedbackActivity$mJFo_uwXoxTaoHQvW6hPz9v6DG0
            @Override // com.mimikko.user.function.feedback.edit.FeedbackAnnexAdapter.a
            public final void onClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                FeedbackActivity.this.f(baseQuickAdapter, view, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aL(View view) {
        atr.XL().eA(com.mimikko.user.c.dlu).cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bh(Object obj) throws Exception {
        ((a.InterfaceC0092a) this.cYO).azU();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bg(Object obj) throws Exception {
        azT();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean b(View view, MotionEvent motionEvent) {
        if (view == this.dnZ && a(this.dnZ)) {
            view.getParent().requestDisallowInterceptTouchEvent(true);
            if (motionEvent.getAction() == 1) {
                view.getParent().requestDisallowInterceptTouchEvent(false);
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void n(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        ((a.InterfaceC0092a) this.cYO).p(baseQuickAdapter.getData(), i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean m(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        return ((a.InterfaceC0092a) this.cYO).q(baseQuickAdapter.getData(), i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        ((a.InterfaceC0092a) this.cYO).r(baseQuickAdapter.getData(), i);
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void oU(int i) {
        if (i == 0) {
            this.dnQ.setChecked(true);
        } else if (i == 1) {
            this.dnR.setChecked(true);
        } else if (i == 2) {
            this.dnS.setChecked(true);
        }
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void ks(String str) {
        this.dnZ.setText(str.trim());
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void kt(String str) {
        this.doa.setText(str.trim());
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void ku(String str) {
        this.dob.setText(str.trim());
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void kv(String str) {
        this.dod.setText(str.trim());
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void kw(String str) {
        this.dnY.setText(str.trim());
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void bD(List<c> list) {
        if (this.doj == null) {
            this.doj = new FeedbackAnnexAdapter(list);
            this.dof.setAdapter(this.doj);
        }
        this.doj.notifyDataSetChanged();
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void oV(int i) {
        if (this.doj != null) {
            this.doj.notifyItemChanged(i);
        }
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void fn(final boolean z) {
        if (isDestroyed()) {
            return;
        }
        new bfz.a(this).nR(z ? b.h.ic_prompt_success_100dp : b.h.ic_prompt_failed_100dp).nO(z ? b.q.msg_feedback_request_success : b.q.msg_feedback_request_fail).eJ(!z).a(b.q.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.feedback.edit.-$$Lambda$FeedbackActivity$sSLh3EPTwjI92Hs1UjpvMgc2PI4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                FeedbackActivity.this.b(z, dialogInterface, i);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(boolean z, DialogInterface dialogInterface, int i) {
        if (z) {
            finish();
        } else {
            dialogInterface.dismiss();
        }
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void o(final List<String> list, int i) {
        if (isDestroyed()) {
            return;
        }
        if (this.doi == null || !this.doi.isShowing()) {
            if (this.doi == null) {
                this.doi = new bfz.a(this).l("选择模块").nQ(bgt.dip2px(getContext(), 320.0f)).b(b.q.cancel, (DialogInterface.OnClickListener) null).a(list, i, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.feedback.edit.-$$Lambda$FeedbackActivity$_703TbwzQz0MPqHZxinQBL_55uM
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i2) {
                        FeedbackActivity.this.c(list, dialogInterface, i2);
                    }
                }).atM();
            }
            this.doi.show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(List list, DialogInterface dialogInterface, int i) {
        if ((i < 0) | (i >= list.size())) {
            dialogInterface.dismiss();
        } else {
            ((a.InterfaceC0092a) this.cYO).oW(i);
            dialogInterface.dismiss();
        }
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void ach() {
        if (isDestroyed()) {
            return;
        }
        if (this.bXI == null || !this.bXI.isShowing()) {
            if (this.bXI == null) {
                this.bXI = bfy.fU(this);
            }
            this.bXI.show();
        }
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void axt() {
        if (this.bXI == null || !this.bXI.isShowing()) {
            return;
        }
        this.bXI.dismiss();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        azS();
        super.onDestroy();
        d(this.bXI);
        d(this.doi);
    }

    private void azS() {
        ((a.InterfaceC0092a) this.cYO).a(getType(), b(this.dnZ), b(this.doa), b(this.dob), b(this.dod), b(this.doe), this.dnY.getText().toString().trim());
    }

    private int getType() {
        if (this.dnQ.isChecked()) {
            return 0;
        }
        if (this.dnR.isChecked()) {
            return 1;
        }
        return this.dnS.isChecked() ? 2 : 0;
    }

    private void azT() {
        String str = "";
        if (this.dnQ.isChecked()) {
            str = this.dnQ.getText().toString().trim();
        } else if (this.dnR.isChecked()) {
            str = this.dnR.getText().toString().trim();
        } else if (this.dnS.isChecked()) {
            str = this.dnS.getText().toString().trim();
        }
        String str2 = str;
        ((a.InterfaceC0092a) this.cYO).a(str2, b(this.dnZ), b(this.doa), b(this.dob), b(this.dod), b(this.doe), this.dnY.getText().toString().trim());
    }

    private boolean a(EditText editText) {
        int scrollY = editText.getScrollY();
        int height = editText.getLayout().getHeight() - ((editText.getHeight() - editText.getCompoundPaddingTop()) - editText.getCompoundPaddingBottom());
        if (height == 0) {
            return false;
        }
        return scrollY > 0 || scrollY < height - 1;
    }

    private void d(Dialog dialog) {
        if (dialog != null) {
            dialog.dismiss();
        }
    }

    private String b(EditText editText) {
        return editText.getText().toString().trim();
    }

    private class a implements TextWatcher {
        private TextView dol;

        @Override // android.text.TextWatcher
        public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }

        a(TextView textView) {
            this.dol = textView;
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(Editable editable) {
            if (editable.length() > 500) {
                editable.delete(500, editable.length());
            }
            int length = 500 - editable.length();
            if (this.dol != null) {
                this.dol.setText(String.valueOf(length));
            }
        }
    }
}
