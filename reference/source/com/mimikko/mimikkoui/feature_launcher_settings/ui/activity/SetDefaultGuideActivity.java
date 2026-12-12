package com.mimikko.mimikkoui.feature_launcher_settings.ui.activity;

import android.view.View;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.ProgressBar;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.launcher_core_service.LauncherDefine;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import def.ff;

@ff(path = "/launcher/set_default_guide")
/* loaded from: classes.dex */
public class SetDefaultGuideActivity extends BaseSkinActivity {
    private WebView cci;
    private ProgressBar ccj;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_set_default_guide;
    }

    @Override // android.support.v7.app.AppCompatActivity
    public boolean onSupportNavigateUp() {
        finish();
        return super.onSupportNavigateUp();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.cci = (WebView) findViewById(b.i.webview);
        this.ccj = (ProgressBar) findViewById(b.i.progress_about);
        eP(true);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.cci.getSettings().setJavaScriptEnabled(true);
        this.cci.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.SetDefaultGuideActivity.1
            @Override // android.view.View.OnLongClickListener
            public boolean onLongClick(View view) {
                return true;
            }
        });
        this.cci.setWebViewClient(new WebViewClient() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.SetDefaultGuideActivity.2
            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView webView, String str) {
                if (SetDefaultGuideActivity.this.ccj != null) {
                    SetDefaultGuideActivity.this.ccj.setVisibility(8);
                }
                super.onPageFinished(webView, str);
            }
        });
        this.cci.loadUrl(LauncherDefine.SET_DEFAULT_GUIDE_URL);
    }
}
