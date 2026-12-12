package com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities;

import android.os.Bundle;
import android.support.annotation.Nullable;
import def.bih;

/* loaded from: classes2.dex */
public abstract class MvpActivity<P extends bih> extends BaseSkinActivity {
    protected P cYO;

    protected abstract P acj();

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        this.cYO = acj();
        this.cYO.ar(this);
        super.onCreate(bundle);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        if (this.cYO != null) {
            this.cYO.onDestroy();
            this.cYO = null;
        }
    }
}
