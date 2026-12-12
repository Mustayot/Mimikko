package com.mimikko.user.function.register;

import android.content.Intent;
import android.graphics.PorterDuff;
import android.support.v4.app.Fragment;
import android.support.v4.content.LocalBroadcastManager;
import android.support.v4.view.ViewPager;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import com.dd.processbutton.iml.ActionProcessButton;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.user.b;
import com.mimikko.user.function.register.a;
import def.bhm;
import def.bja;
import def.blm;
import def.bln;
import def.ff;
import io.reactivex.functions.Consumer;
import java.util.ArrayList;
import java.util.List;

@ff(path = "/user/register")
/* loaded from: classes2.dex */
public class RegisterActivity extends MvpActivity<b> implements ViewPager.OnPageChangeListener, a.InterfaceC0099a {
    public static final int dsb = 0;
    public static final int dsc = 1;
    private ImageView bYI;
    private TextView dse;
    private TextView dsf;
    private TextView dsg;
    private View dsh;
    private View dsi;
    private ViewPager dsj;
    private ActionProcessButton dsk;
    private bln dsl;
    private blm dsm;
    private int dsd = 0;
    private List<Fragment> mFragments = new ArrayList(2);

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return 0;
    }

    @Override // android.support.v4.view.ViewPager.OnPageChangeListener
    public void onPageScrollStateChanged(int i) {
    }

    @Override // android.support.v4.view.ViewPager.OnPageChangeListener
    public void onPageScrolled(int i, float f, int i2) {
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: aBA, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_register;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.bYI.setColorFilter(i);
        this.dsg.setTextColor(getResources().getColor(b.f.textColorWhite_custom));
        this.dsk.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        bhm.h(this, !bja.auY().avd());
        this.dse = (TextView) kf(b.i.tab_register_phone);
        this.dsf = (TextView) kf(b.i.tab_register_email);
        this.dsh = kf(b.i.tab_line_phone);
        this.dsi = kf(b.i.tab_line_email);
        this.dsj = (ViewPager) kf(b.i.vp_register);
        this.dsk = (ActionProcessButton) kf(b.i.signin_button);
        this.bYI = (ImageView) kf(b.i.logo);
        this.dsg = (TextView) kf(b.i.tv_not_login);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        acZ();
        onPageSelected(this.dsd);
    }

    private void acZ() {
        this.dsl = new bln();
        this.dsm = new blm();
        this.mFragments.add(this.dsl);
        this.mFragments.add(this.dsm);
        this.dsj.setAdapter(new com.mimikko.user.adapter.a(getSupportFragmentManager(), this.mFragments));
        this.dsj.addOnPageChangeListener(this);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        oj(b.i.signin_button);
        kg(b.i.phone_tab).subscribe(new Consumer() { // from class: com.mimikko.user.function.register.-$$Lambda$RegisterActivity$jmHkJu90YWSWyBB9x4YPgQDCwgc
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                RegisterActivity.this.ay(obj);
            }
        });
        kg(b.i.email_tab).subscribe(new Consumer() { // from class: com.mimikko.user.function.register.-$$Lambda$RegisterActivity$6k4367dEDgVVdzgeYVvCwUZeAqo
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                RegisterActivity.this.bi(obj);
            }
        });
        kg(b.i.tv_not_login).subscribe(new Consumer() { // from class: com.mimikko.user.function.register.-$$Lambda$RegisterActivity$Uo9SsuJTdhHuqaZ_yTd8Gd0cCks
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                RegisterActivity.this.bh(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ay(Object obj) throws Exception {
        this.dsj.setCurrentItem(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bi(Object obj) throws Exception {
        this.dsj.setCurrentItem(1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bh(Object obj) throws Exception {
        finish();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, android.view.View.OnClickListener
    public void onClick(View view) {
        if (view.getId() == b.i.signin_button) {
            if (this.dsd == 0) {
                LocalBroadcastManager.getInstance(this).sendBroadcast(new Intent("registerByPhone"));
            } else {
                LocalBroadcastManager.getInstance(this).sendBroadcast(new Intent("registerByEmail"));
            }
        }
    }

    @Override // android.support.v4.view.ViewPager.OnPageChangeListener
    public void onPageSelected(int i) {
        if (i == 0) {
            this.dsd = 0;
        } else {
            this.dsd = 1;
        }
        pe(this.dsd);
    }

    private void pe(int i) {
        if (i == 0) {
            a(this.dse, this.dsh, this.dsf, this.dsi);
        } else {
            a(this.dsf, this.dsi, this.dse, this.dsh);
        }
    }

    private void a(TextView textView, View view, TextView textView2, View view2) {
        if (bja.auY().avd()) {
            textView.setTextColor(bja.auY().getSkinThemeColor());
            view.setBackgroundColor(bja.auY().getSkinThemeColor());
            textView2.setTextColor(getResources().getColor(b.f.btnColorTint_custom));
            view2.setBackgroundColor(getResources().getColor(b.f.btnColorTint_custom));
            return;
        }
        textView.setTextColor(getResources().getColor(b.f.colorPrimary));
        view.setBackgroundColor(getResources().getColor(b.f.colorPrimary));
        textView2.setTextColor(getResources().getColor(b.f.btnColorTint));
        view2.setBackgroundColor(getResources().getColor(b.f.btnColorTint));
    }
}
