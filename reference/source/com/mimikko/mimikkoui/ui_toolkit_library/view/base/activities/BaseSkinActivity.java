package com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.os.Bundle;
import android.support.annotation.Nullable;
import android.support.v7.widget.Toolbar;
import android.view.View;
import com.mimikko.common.bean.SkinInfo;
import def.bhm;
import def.bht;
import def.bic;
import def.bii;
import def.bja;
import def.bjh;
import def.bjm;
import def.cmp;
import skin.support.widget.g;

/* loaded from: classes.dex */
public abstract class BaseSkinActivity extends BaseActivity implements bii, g {
    private boolean cYL;

    public void abY() {
    }

    public void aca() {
    }

    public void acf() {
    }

    protected void ajP() {
    }

    @Override // def.bij
    public Context getContext() {
        return this;
    }

    protected void o(int i, int i2, int i3, int i4) {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        avv();
        ajP();
        super.onCreate(bundle);
        this.cYL = true;
        o(bundle);
        aca();
        acf();
        aeq();
    }

    protected void o(Bundle bundle) {
        abY();
    }

    public Toolbar aqC() {
        return this.cvU;
    }

    public void aeq() {
        final View decorView = getWindow().getDecorView();
        if (decorView == null || !this.cYL) {
            return;
        }
        bjm.d(this.cYK, " skin local prefenreces  skin_name = " + cmp.bcm().bcn() + ",  skin_strategy = " + cmp.bcm().bco() + " , is custom = " + bja.auY().avd());
        if (!bja.auY().avd()) {
            if (bja.auY().gC(getContext())) {
                bja.auY().gz(getContext());
            }
            avw();
        } else {
            if (!bja.auY().gC(getContext())) {
                SkinInfo ave = bja.auY().ave();
                bja.auY().a(getApplicationContext(), ave.getSkinThemeColor(), ave.getSkinAlpha(), ave.getSkinFuzzy(), ave.getSkinImgUrl());
                return;
            }
            Bitmap auZ = bja.auY().auZ();
            if (auZ == null) {
                bja.auY().a(this, new bjh() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity.1
                    @Override // def.bjh
                    public void H(Bitmap bitmap) {
                        BaseSkinActivity.this.a(decorView, bitmap, bja.auY().getSkinThemeColor());
                    }

                    @Override // def.bjh
                    public void iA(String str) {
                        bht.ad(BaseSkinActivity.this.getContext(), BaseSkinActivity.this.getContext().getResources().getString(bic.m.skin_apply_error));
                        BaseSkinActivity.this.avw();
                        bja.auY().gz(BaseSkinActivity.this.getContext());
                    }
                });
            } else {
                a(decorView, auZ, bja.auY().getSkinThemeColor());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(View view, Bitmap bitmap, int i) {
        view.setBackground(new BitmapDrawable(getResources(), bitmap));
        o(i, bja.auY().avh(), bic.f.contentBackgroundCustom, getResources().getColor(bic.f.textColorWhite));
    }

    protected void avv() {
        bhm.ac(this);
    }

    @Override // def.bij
    public void fB(String str) {
        bht.ad(this, str);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void avw() {
        View decorView = getWindow().getDecorView();
        if (decorView != null) {
            decorView.setBackgroundResource(bic.f.activityBackgroundGray);
        }
    }

    @Override // def.bij
    public void onFinish() {
        super.onBackPressed();
    }
}
