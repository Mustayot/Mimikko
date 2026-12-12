package com.mimikko.user.function.feedback.replenish;

import android.app.Dialog;
import android.content.DialogInterface;
import android.support.v7.widget.DefaultItemAnimator;
import android.support.v7.widget.RecyclerView;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.user.b;
import com.mimikko.user.function.feedback.edit.FeedbackAnnexAdapter;
import com.mimikko.user.function.feedback.replenish.a;
import def.bfy;
import def.bfz;
import def.bhs;
import def.fc;
import def.ff;
import def.ga;
import io.reactivex.functions.Consumer;
import java.util.List;

@ff(eV = 1, path = com.mimikko.user.c.dlv)
/* loaded from: classes2.dex */
public class FeedbackRelenishActivity extends MvpActivity<a.InterfaceC0093a> implements a.b {
    private static final int aKa = 500;
    private Dialog bXI;
    private EditText dmU;

    @fc(name = com.mimikko.user.c.dlx)
    int dnE;
    private TextView dnU;
    private TextView dnV;
    private RecyclerView dof;
    private Button doh;
    private FeedbackAnnexAdapter doj;
    private TextView dok;

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void ks(String str) {
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void kt(String str) {
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void ku(String str) {
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void kv(String str) {
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void kw(String str) {
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void o(List<String> list, int i) {
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void oU(int i) {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_feedback_relenish;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        bhs.a(this.dnV, i);
        bhs.a(this.dnU, i);
        this.doh.setBackgroundColor(i);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.dnU = (TextView) findViewById(b.i.tv_feedback_relenish_title_content);
        this.dnV = (TextView) findViewById(b.i.tv_feedback_relenish_title_annex);
        this.dok = (TextView) findViewById(b.i.tv_feedback_relenish_tip_length);
        this.dmU = (EditText) findViewById(b.i.et_feedback_relenish_content);
        this.dof = (RecyclerView) findViewById(b.i.rlv_feedback_relenish_annexs);
        this.doh = (Button) findViewById(b.i.btn_feedback_relenish_request);
        eP(true);
        this.dof.setHasFixedSize(true);
        this.dof.setItemAnimator(new DefaultItemAnimator());
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        ga.ff().inject(this);
        this.dmU.addTextChangedListener(new a(this.dok));
        ((a.InterfaceC0093a) this.cYO).ZQ();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.dmU.setOnTouchListener(new View.OnTouchListener() { // from class: com.mimikko.user.function.feedback.replenish.-$$Lambda$FeedbackRelenishActivity$V6iKclGiA43HQy0-bktTKCP7QHI
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                boolean c;
                c = FeedbackRelenishActivity.this.c(view, motionEvent);
                return c;
            }
        });
        this.doj.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.user.function.feedback.replenish.-$$Lambda$FeedbackRelenishActivity$nssKlE9mImrWsyBeT98928pdauM
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                FeedbackRelenishActivity.this.j(baseQuickAdapter, view, i);
            }
        });
        this.doj.setOnItemLongClickListener(new BaseQuickAdapter.OnItemLongClickListener() { // from class: com.mimikko.user.function.feedback.replenish.-$$Lambda$FeedbackRelenishActivity$gSouWh_22vg6_UGPuBE4YuhK5l4
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemLongClickListener
            public final boolean onItemLongClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                boolean q;
                q = FeedbackRelenishActivity.this.q(baseQuickAdapter, view, i);
                return q;
            }
        });
        this.doj.a(new FeedbackAnnexAdapter.a() { // from class: com.mimikko.user.function.feedback.replenish.-$$Lambda$FeedbackRelenishActivity$-mLv4ufARr-9eL6t40U0dtPQXzc
            @Override // com.mimikko.user.function.feedback.edit.FeedbackAnnexAdapter.a
            public final void onClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                FeedbackRelenishActivity.this.p(baseQuickAdapter, view, i);
            }
        });
        kg(b.i.btn_feedback_relenish_request).subscribe(new Consumer() { // from class: com.mimikko.user.function.feedback.replenish.-$$Lambda$FeedbackRelenishActivity$GWGSeiHb8mdI4CE_Ak32Q-2MRGE
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                FeedbackRelenishActivity.this.aU(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean c(View view, MotionEvent motionEvent) {
        if (view == this.dmU && a(this.dmU)) {
            view.getParent().requestDisallowInterceptTouchEvent(true);
            if (motionEvent.getAction() == 1) {
                view.getParent().requestDisallowInterceptTouchEvent(false);
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void j(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        ((a.InterfaceC0093a) this.cYO).p(baseQuickAdapter.getData(), i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean q(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        return ((a.InterfaceC0093a) this.cYO).q(baseQuickAdapter.getData(), i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void p(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        ((a.InterfaceC0093a) this.cYO).r(baseQuickAdapter.getData(), i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(Object obj) throws Exception {
        asy();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: aAu, reason: merged with bridge method [inline-methods] */
    public a.InterfaceC0093a acj() {
        return new b();
    }

    @Override // com.mimikko.user.function.feedback.edit.a.b
    public void bD(List<com.mimikko.user.function.feedback.edit.c> list) {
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
        new bfz.a(this).nR(z ? b.h.ic_prompt_success_100dp : b.h.ic_prompt_failed_100dp).nO(z ? b.q.msg_feedback_request_success : b.q.msg_feedback_request_fail).eJ(!z).a(b.q.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.feedback.replenish.-$$Lambda$FeedbackRelenishActivity$XttYEs34uIbRG0BF5SbAxt_di1g
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                FeedbackRelenishActivity.this.c(z, dialogInterface, i);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(boolean z, DialogInterface dialogInterface, int i) {
        if (z) {
            setResult(-1);
            finish();
        } else {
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
        if (this.bXI != null) {
            this.bXI.dismiss();
            this.bXI = null;
        }
        super.onDestroy();
    }

    private void asy() {
        ((a.InterfaceC0093a) this.cYO).H(this.dmU.getText().toString().trim(), this.dnE);
    }

    private boolean a(EditText editText) {
        int scrollY = editText.getScrollY();
        int height = editText.getLayout().getHeight() - ((editText.getHeight() - editText.getCompoundPaddingTop()) - editText.getCompoundPaddingBottom());
        if (height == 0) {
            return false;
        }
        return scrollY > 0 || scrollY < height - 1;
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
