package com.mimikko.user.function.skin;

import android.annotation.SuppressLint;
import android.support.graphics.drawable.VectorDrawableCompat;
import android.widget.CheckBox;
import android.widget.ProgressBar;
import com.mimikko.common.utils.e;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.user.b;
import com.mimikko.user.function.skin.c;
import def.atr;
import def.bgu;
import def.bja;
import def.bjl;
import def.blp;
import def.ff;
import io.reactivex.functions.Consumer;

@ff(path = "/user/skin/seleted")
/* loaded from: classes2.dex */
public class SelectedSkinActivity extends MvpActivity<d> implements c.b {
    private ProgressBar dtj;
    private CheckBox dtu;
    private CheckBox dtv;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.dtu = (CheckBox) kf(b.i.cb_skin_default);
        this.dtv = (CheckBox) kf(b.i.cb_skin_custom);
        this.dtj = (ProgressBar) kf(b.i.pb_loading);
        eP(true);
        getWindow().getDecorView().post(new Runnable() { // from class: com.mimikko.user.function.skin.-$$Lambda$SelectedSkinActivity$NmrH8AftIorJvWt05zCV3Hn1iuQ
            @Override // java.lang.Runnable
            public final void run() {
                SelectedSkinActivity.this.acc();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acc() {
        blp.u(this);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        ((d) this.cYO).aBX();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    @SuppressLint({"CheckResult"})
    public void acf() {
        kg(b.i.layout_skin_custom).subscribe(new Consumer() { // from class: com.mimikko.user.function.skin.-$$Lambda$SelectedSkinActivity$qxhdUnQTDdt3DQahgUYlHW5Xf20
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                SelectedSkinActivity.this.bi(obj);
            }
        });
        kg(b.i.layout_skin_default).subscribe(new Consumer() { // from class: com.mimikko.user.function.skin.-$$Lambda$SelectedSkinActivity$X2cBhsLiFxLv5x8ffxB-FXAZlFI
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                SelectedSkinActivity.this.bh(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bi(Object obj) throws Exception {
        aCb();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bh(Object obj) throws Exception {
        fA(false);
        this.dtj.setVisibility(0);
        ((d) this.cYO).aCc();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: aBZ, reason: merged with bridge method [inline-methods] */
    public d acj() {
        return new d();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_seleted_skin;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        a(this.dtu, i4);
        a(this.dtv, i4);
    }

    private void a(CheckBox checkBox, int i) {
        VectorDrawableCompat create = VectorDrawableCompat.create(getResources(), b.h.ic_title_not_choice, getTheme());
        VectorDrawableCompat create2 = VectorDrawableCompat.create(getResources(), b.h.ic_title_choice, getTheme());
        create2.setTint(bja.auY().getSkinThemeColor());
        checkBox.setButtonDrawable(bgu.a(create, create2));
        checkBox.setTextColor(i);
    }

    @Override // com.mimikko.user.function.skin.c.b
    public void fA(boolean z) {
        this.dtv.setChecked(z);
        this.dtu.setChecked(!z);
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (com.mimikko.mimikkoui.task.b.asG().fJ(this)) {
            return;
        }
        super.onBackPressed();
    }

    @Override // com.mimikko.user.function.skin.c.b
    public void aCa() {
        if (this.dtj != null) {
            this.dtj.setVisibility(8);
            bjl.avl().avm();
        }
    }

    private void aCb() {
        if (e.cu(this)) {
            atr.XL().eA("/user/skin/custom").cn(this);
        } else {
            atr.XL().eA("/servant/sdcard").Q("url", "/user/skin/custom").Q("title", getContext().getString(b.q.app_custom_skin)).jm(32768).cn(this);
        }
    }
}
