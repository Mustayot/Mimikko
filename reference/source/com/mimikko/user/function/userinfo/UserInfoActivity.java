package com.mimikko.user.function.userinfo;

import android.app.Dialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.RecyclerView;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.MotionEvent;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import com.aigestudio.wheelpicker.widgets.WheelDatePicker;
import com.mimikko.common.bean.e;
import com.mimikko.common.config.enums.Career;
import com.mimikko.common.ui.settinglist.ListItem;
import com.mimikko.common.utils.AutoAdapter;
import com.mimikko.mimikkoui.city_picker.CityPickerActivity;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.user.b;
import com.mimikko.user.function.userinfo.a;
import def.atr;
import def.bfy;
import def.bfz;
import def.bgs;
import def.bgx;
import def.bht;
import def.bic;
import def.bjm;
import def.blr;
import def.ff;
import def.ib;
import def.ij;
import def.is;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.Map;

@ff(path = "/user/info")
/* loaded from: classes2.dex */
public class UserInfoActivity extends MvpActivity<b> implements a.InterfaceC0104a {
    public static final boolean duf = true;
    private static final int dug = 339;
    private static final int duh = 255;
    private ImageView dui;
    private ImageView duj;
    private ImageView duk;
    private EditText dul;
    private EditText dum;
    private ListItem dun;
    private ListItem duo;
    private ListItem dup;
    private ListItem duq;
    private ListItem dur;
    private ListItem dus;
    private RecyclerView dut;
    private TextView duu;
    private ListItem duv;
    private Dialog duw;
    private Dialog dux;
    private boolean duy = false;
    private Dialog mDialog;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.dui = (ImageView) kf(b.i.iv_luancher_pic);
        this.duj = (ImageView) kf(b.i.iv_user_tile);
        this.duk = (ImageView) kf(b.i.iv_del);
        this.duv = (ListItem) kf(b.i.servant_select);
        this.dun = (ListItem) kf(b.i.item_register_date);
        this.duo = (ListItem) kf(b.i.item_user_gender);
        this.dup = (ListItem) kf(b.i.item_user_location);
        this.duq = (ListItem) kf(b.i.item_user_career);
        this.dur = (ListItem) kf(b.i.item_user_birthday);
        this.dus = (ListItem) kf(b.i.item_user_introduce);
        this.dul = (EditText) kf(b.i.et_launcher_name);
        this.dum = (EditText) kf(b.i.et_introduction);
        this.dut = (RecyclerView) kf(b.i.rlv_user_titles);
        this.duu = (TextView) kf(b.i.tv_number);
        eP(true);
        b(b.q.text_save, new View.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$_S62pwL4ugiVEbSM9NbvZEALDDo
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UserInfoActivity.this.aK(view);
            }
        });
        this.duv.setVisibility(0);
        getWindow().getDecorView().post(new Runnable() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$9NuXyOR8_iL4OVrYiJzjr5fzaC8
            @Override // java.lang.Runnable
            public final void run() {
                UserInfoActivity.this.acb();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aK(View view) {
        aCs();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acb() {
        blr.ar(this);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.duv.setContent(com.mimikko.mimikkoui.servant_library.utils.b.P(this, com.mimikko.mimikkoui.servant_library.utils.b.fy(this)));
        ((b) this.cYO).aCt();
        this.duu.setText("255");
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.dul.setOnTouchListener(new View.OnTouchListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$_F283DGpuap4fz2FR2hDHn3wvUk
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                boolean d;
                d = UserInfoActivity.this.d(view, motionEvent);
                return d;
            }
        });
        this.dul.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$FfRSLDExE9RxPbMc6G_Q7tRfdBE
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                UserInfoActivity.this.f(view, z);
            }
        });
        this.dum.addTextChangedListener(new a(this.duu));
        e(b.i.rt_launcher_name, new View.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$ixTPqK1LZpsdAACJ4Egw2H6zLCE
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UserInfoActivity.this.aS(view);
            }
        });
        e(b.i.layout_user_title, new View.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$FmlcEqCpmePcgtHKJZUNFpPhSqk
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UserInfoActivity.this.aR(view);
            }
        });
        a(this.duo, new View.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$h25NzeNE_ubT_N0K9V7ZnYa5wI4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UserInfoActivity.this.aQ(view);
            }
        });
        a(this.duq, new View.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$CuwkSZmSyDcVCBjZwcvEFI1f99g
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UserInfoActivity.this.aP(view);
            }
        });
        a(this.dur, new View.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$I0_1ZT3eQ-FJb4Ki5rvbonM0lIE
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UserInfoActivity.this.aO(view);
            }
        });
        a(this.dup, new View.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$YjYRMnO5TckP29cuUeHZwrEYuo8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UserInfoActivity.this.aN(view);
            }
        });
        e(b.i.iv_del, new View.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$RYMkmh4ohsDcdTYav-AIHFXroIY
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UserInfoActivity.this.cK(view);
            }
        });
        a(this.duv, new View.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$lUMFfTaM_Q4_kLHWR0deX9eM1Us
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UserInfoActivity.this.cJ(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean d(View view, MotionEvent motionEvent) {
        this.duk.setVisibility(0);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f(View view, boolean z) {
        if (z || this.duk == null) {
            return;
        }
        this.duk.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aS(View view) {
        this.dul.requestFocus();
        bgx.bY(this.dul);
        this.dul.setSelection(this.dul.getText().length());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aR(View view) {
        atr.XL().eA("/user/title").cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aQ(View view) {
        aCp();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aP(View view) {
        aCq();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aO(View view) {
        aCr();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aN(View view) {
        startActivityForResult(new Intent(this, (Class<?>) CityPickerActivity.class), dug);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cK(View view) {
        fC("");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cJ(View view) {
        atr.XL().eA("/servant/choose").cn(this);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: aCn, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_user_info;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.dui.setColorFilter(i);
        this.duj.setColorFilter(i);
        this.duv.setIconViewColor(i);
        this.dun.setIconViewColor(i);
        this.duo.setIconViewColor(i);
        this.dup.setIconViewColor(i);
        this.duq.setIconViewColor(i);
        this.dur.setIconViewColor(i);
        this.dus.setIconViewColor(i);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
    }

    @Override // com.mimikko.user.function.userinfo.a.InterfaceC0104a
    public void fC(String str) {
        this.dul.setText(str);
    }

    @Override // com.mimikko.user.function.userinfo.a.InterfaceC0104a
    public void ld(String str) {
        this.dun.setContent(str);
    }

    @Override // com.mimikko.user.function.userinfo.a.InterfaceC0104a
    public void bG(List<e> list) {
        AutoAdapter.a.cp(this).ag(list).jq(b.l.item_user_title_icon).b(b.i.image, new ij() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$2yriVyS1cNQouFfIHe5ftffBbIQ
            @Override // def.ij
            public final void accept(Object obj) {
                UserInfoActivity.this.g((Map.Entry) obj);
            }
        }).a(this.dut).XQ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void g(Map.Entry entry) {
        ((b) this.cYO).h(entry);
    }

    @Override // com.mimikko.user.function.userinfo.a.InterfaceC0104a
    public void le(String str) {
        this.duo.setContent(str);
    }

    @Override // com.mimikko.user.function.userinfo.a.InterfaceC0104a
    public void setLocation(String str) {
        this.dup.setContent(str);
    }

    @Override // com.mimikko.user.function.userinfo.a.InterfaceC0104a
    public void lf(String str) {
        this.duq.setContent(str);
    }

    @Override // com.mimikko.user.function.userinfo.a.InterfaceC0104a
    public void setBirthDay(String str) {
        this.dur.setContent(str);
    }

    @Override // com.mimikko.user.function.userinfo.a.InterfaceC0104a
    public void lg(String str) {
        this.dum.setText(str);
    }

    @Override // com.mimikko.user.function.userinfo.a.InterfaceC0104a
    public void fB(boolean z) {
        this.duy = z;
    }

    @Override // com.mimikko.user.function.userinfo.a.InterfaceC0104a
    public void ach() {
        this.dux = bfy.fU(this);
    }

    @Override // com.mimikko.user.function.userinfo.a.InterfaceC0104a
    public void aCo() {
        if (this.dux != null && this.dux.isShowing()) {
            this.dux.dismiss();
        }
        this.dux = null;
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        boolean b = ((b) this.cYO).b(this.dul.getText().toString().trim(), this.duo.getContentTextView().getText().toString().trim(), this.dup.getContentTextView().getText().toString().trim(), this.duq.getContentTextView().getText().toString().trim(), this.dur.getContentTextView().getText().toString().trim(), this.dum.getText().toString().trim());
        bjm.d(this.cYK, " launcherName user info is modify " + b);
        if (!b) {
            super.onBackPressed();
            return;
        }
        if (this.duw == null) {
            this.duw = new bfz.a(this).nM(b.q.msg_title_hint).nO(b.q.msg_back_hint_content).b(b.q.dialog_btn_no, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$80OGQaYfu73_IY43KQIumbFh8lU
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    UserInfoActivity.this.u(dialogInterface, i);
                }
            }).a(b.q.dialog_btn_yes, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$nffKh9_2aQ4C81gaJbv46AGnpRc
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    UserInfoActivity.this.t(dialogInterface, i);
                }
            }).atM();
        }
        this.duw.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void u(DialogInterface dialogInterface, int i) {
        dialogInterface.dismiss();
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void t(DialogInterface dialogInterface, int i) {
        this.duw.dismiss();
        aCs();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        e(this.mDialog);
        e(this.duw);
        e(this.dux);
        super.onDestroy();
    }

    private void aCp() {
        String aCu = ((b) this.cYO).aCu();
        final ArrayList arrayList = new ArrayList();
        arrayList.add(getString(bic.m.gender_male));
        arrayList.add(getString(bic.m.gender_female));
        final int[] iArr = {0};
        new bfz.a(this).nM(b.q.career_select).a(arrayList, arrayList.indexOf(aCu), new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$4aN7o7qCBXmrDnjCWJcbZ0QJV-g
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                UserInfoActivity.c(iArr, dialogInterface, i);
            }
        }).b(b.q.cancel, (DialogInterface.OnClickListener) null).a(b.q.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$KseWlMLR6C3RLscIcrYJuTC5Mdw
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                UserInfoActivity.this.a(iArr, arrayList, dialogInterface, i);
            }
        }).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void c(int[] iArr, DialogInterface dialogInterface, int i) {
        iArr[0] = i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int[] iArr, List list, DialogInterface dialogInterface, int i) {
        if (iArr[0] < 0 || iArr[0] >= list.size()) {
            dialogInterface.dismiss();
        } else {
            ((b) this.cYO).lh((String) list.get(iArr[0]));
            dialogInterface.dismiss();
        }
    }

    private void aCq() {
        String aCv = ((b) this.cYO).aCv();
        List<String> ve = ib.b(Career.values()).j(new is() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$Wz2rx_YnPfQnoJAZop4_fkEAvPs
            @Override // def.is
            public final Object apply(Object obj) {
                String c;
                c = UserInfoActivity.this.c((Career) obj);
                return c;
            }
        }).ve();
        final int[] iArr = {0};
        new bfz.a(this).nM(b.q.career_select).a(ve, ve.indexOf(aCv), new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$22YvvV4ooCWTrTR6AFqem6Oq-sU
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                UserInfoActivity.b(iArr, dialogInterface, i);
            }
        }).b(b.q.cancel, (DialogInterface.OnClickListener) null).a(b.q.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$9VND7TG0GjysUdD0vPXmSP-uDOE
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                UserInfoActivity.this.a(iArr, dialogInterface, i);
            }
        }).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ String c(Career career) {
        return career.getText(getResources());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(int[] iArr, DialogInterface dialogInterface, int i) {
        iArr[0] = i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int[] iArr, DialogInterface dialogInterface, int i) {
        if (iArr[0] < 0 || iArr[0] > Career.values().length - 1) {
            dialogInterface.dismiss();
            return;
        }
        ((b) this.cYO).li(Career.values()[iArr[0]].getText(getResources()));
        dialogInterface.dismiss();
    }

    private void aCr() {
        Calendar ac = bgs.ac(((b) this.cYO).getBirthday(), bgs.cSX);
        if (ac == null) {
            ac = Calendar.getInstance();
        }
        final Date[] dateArr = {new Date()};
        bfz.a aVar = new bfz.a(this);
        WheelDatePicker wheelDatePicker = (WheelDatePicker) View.inflate(this, b.l.dialog_datepicker, null);
        wheelDatePicker.setItemTextSize((int) ((getResources().getDisplayMetrics().density * 16.0f) + 0.5f));
        wheelDatePicker.setCurved(true);
        wheelDatePicker.setYearFrame(1900, Calendar.getInstance(Locale.getDefault()).get(1));
        wheelDatePicker.setItemTextColor(ContextCompat.getColor(this, b.f.colorDisable));
        wheelDatePicker.setSelectedItemTextColor(ContextCompat.getColor(this, b.f.colorPrimary));
        wheelDatePicker.setSelectedYear(ac.get(1));
        wheelDatePicker.setSelectedMonth(ac.get(2) + 1);
        wheelDatePicker.setSelectedDay(ac.get(5));
        wheelDatePicker.setOnDateSelectedListener(new WheelDatePicker.a() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$0V6kdcf8__MBghWyva-tnz4I708
            @Override // com.aigestudio.wheelpicker.widgets.WheelDatePicker.a
            public final void onDateSelected(WheelDatePicker wheelDatePicker2, Date date) {
                UserInfoActivity.a(dateArr, wheelDatePicker2, date);
            }
        });
        aVar.nM(bic.m.dialog_select_date).bW(wheelDatePicker).b(b.q.cancel, (DialogInterface.OnClickListener) null).a(b.q.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.userinfo.-$$Lambda$UserInfoActivity$eK1gL3JMEWugViFF6F8v9_Lqy9M
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                UserInfoActivity.this.a(dateArr, dialogInterface, i);
            }
        }).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(Date[] dateArr, WheelDatePicker wheelDatePicker, Date date) {
        dateArr[0] = date;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Date[] dateArr, DialogInterface dialogInterface, int i) {
        ((b) this.cYO).g(dateArr[0]);
    }

    private void aCs() {
        if (!this.duy) {
            bht.K(this, b.q.msg_net_error);
            return;
        }
        String trim = this.dul.getText().toString().trim();
        String trim2 = this.duo.getContentTextView().getText().toString().trim();
        String trim3 = this.dup.getContentTextView().getText().toString().trim();
        String trim4 = this.duq.getContentTextView().getText().toString().trim();
        String trim5 = this.dur.getContentTextView().getText().toString().trim();
        String trim6 = this.dum.getText().toString().trim();
        if (TextUtils.isEmpty(trim)) {
            bht.K(this, b.q.msg_launcher_name_not_empty);
        } else {
            ((b) this.cYO).a(trim, trim2, trim3, trim4, trim5, trim6);
        }
    }

    private void e(Dialog dialog) {
        if (dialog != null) {
            dialog.dismiss();
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        if (i2 == -1 && i == dug) {
            setLocation(intent.getStringExtra("picked_city"));
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void onFinish() {
        finish();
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
            if (editable.length() > 255) {
                editable.delete(255, editable.length());
            }
            int length = 255 - editable.length();
            if (this.dol != null) {
                this.dol.setText(String.valueOf(length));
            }
        }
    }
}
