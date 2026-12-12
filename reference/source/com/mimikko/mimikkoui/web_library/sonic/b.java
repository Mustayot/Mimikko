package com.mimikko.mimikkoui.web_library.sonic;

import android.os.Bundle;
import android.webkit.WebView;
import com.tencent.sonic.sdk.SonicSessionClient;
import def.bjm;
import java.util.HashMap;

/* compiled from: SonicSessionClientImpl.java */
/* loaded from: classes2.dex */
public class b extends SonicSessionClient {
    private static final String TAG = "SonicSessionClientImpl";
    private WebView cci;

    public void d(WebView webView) {
        this.cci = webView;
    }

    public WebView getWebView() {
        return this.cci;
    }

    @Override // com.tencent.sonic.sdk.SonicSessionClient
    public void loadUrl(String str, Bundle bundle) {
        bjm.d(TAG, "  loadUrl  " + str);
        this.cci.loadUrl(str);
    }

    @Override // com.tencent.sonic.sdk.SonicSessionClient
    public void loadDataWithBaseUrl(String str, String str2, String str3, String str4, String str5) {
        bjm.d(TAG, "  loadDataWithBaseUrl  " + str);
        this.cci.loadDataWithBaseURL(str, str2, str3, str4, str5);
    }

    @Override // com.tencent.sonic.sdk.SonicSessionClient
    public void loadDataWithBaseUrlAndHeader(String str, String str2, String str3, String str4, String str5, HashMap<String, String> hashMap) {
        loadDataWithBaseUrl(str, str2, str3, str4, str5);
    }

    public void destroy() {
        if (this.cci != null) {
            this.cci.destroy();
            this.cci = null;
        }
    }
}
