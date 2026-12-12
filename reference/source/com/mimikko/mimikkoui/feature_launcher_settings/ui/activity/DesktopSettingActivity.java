package com.mimikko.mimikkoui.feature_launcher_settings.ui.activity;

import android.os.Bundle;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import def.axd;
import def.ff;

@ff(path = "/launcher_settings/desktop_setting")
/* loaded from: classes.dex */
public class DesktopSettingActivity extends BaseSkinActivity {
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_settings_fragment;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(Bundle bundle) {
        if (bundle == null) {
            getSupportFragmentManager().beginTransaction().add(b.i.fl_container, new axd()).commit();
        }
        super.o(bundle);
        eP(true);
    }
}
