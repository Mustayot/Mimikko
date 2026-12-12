package com.pingplusplus.android.k;

import android.annotation.TargetApi;
import android.app.Activity;
import android.graphics.Bitmap;
import android.text.TextUtils;
import android.webkit.WebView;
import com.pingplusplus.android.WebViewEx;
import com.pingplusplus.android.g;
import com.tencent.sonic.sdk.SonicSession;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import java.util.ArrayList;
import java.util.Iterator;
import org.json.JSONObject;

/* loaded from: classes2.dex */
public class a extends g {
    private String n;
    private boolean o;

    /* renamed from: com.pingplusplus.android.k.a$a, reason: collision with other inner class name */
    class C0106a extends WebViewEx.b {
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C0106a(WebViewEx webViewEx) {
            super();
            webViewEx.getClass();
        }

        @Override // com.pingplusplus.android.WebViewEx.b, android.webkit.WebViewClient
        public void onPageFinished(WebView webView, String str) {
            if (str.equals("file:///android_asset/pingpp_web.html") && a.this.o) {
                a.this.o = false;
                ((g) a.this).a.loadUrl(((g) a.this).c);
            } else if (str.equals("file:///android_asset/pingpp_web.html") && !a.this.o) {
                ((g) a.this).b.a(((g) a.this).b.e);
            } else if (!str.equals("file:///android_asset/pingpp_web.html")) {
                ((g) a.this).e.setVisibility(8);
            }
            if (str.endsWith("#PayResult")) {
                ((g) a.this).b.e = "success";
                ((g) a.this).j = true;
            }
            super.onPageFinished(webView, str);
        }

        @Override // com.pingplusplus.android.WebViewEx.b, android.webkit.WebViewClient
        @TargetApi(11)
        public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
            super.onPageStarted(webView, str, bitmap);
            if (a.this.n == null || !str.startsWith(a.this.n)) {
                return;
            }
            if (((g) a.this).h) {
                ((g) a.this).b.a("success");
            } else {
                ((g) a.this).b.e = "success";
                ((g) a.this).j = true;
            }
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, String str) {
            if ("https://www.baifubao.com/wap/0/wallet/0/transaction/0".equals(str)) {
                ((g) a.this).b.e = "success";
            } else if ("https://m.baifubao.com/".equals(str)) {
                ((g) a.this).b.a(((g) a.this).b.e);
            } else if (str.contains("http://wappass.baidu.com/passport/reg?") || str.contains("http://wappass.baidu.com/passport/getpass?") || str.contains("http://wappass.baidu.com/passport/agreement?")) {
                a.this.a(str);
                return true;
            }
            return super.shouldOverrideUrlLoading(webView, str);
        }
    }

    public a(Activity activity, JSONObject jSONObject) {
        super(activity, jSONObject);
        this.o = true;
    }

    @Override // com.pingplusplus.android.g
    protected void a() {
        WebViewEx webViewEx = this.a;
        webViewEx.getClass();
        webViewEx.setWebViewClient(new C0106a(webViewEx));
    }

    @Override // com.pingplusplus.android.g
    protected void a(JSONObject jSONObject) {
        this.n = jSONObject.getJSONObject(SonicSession.WEB_RESPONSE_EXTRA).optString("result_url");
        JSONObject jSONObject2 = jSONObject.getJSONObject("credential").getJSONObject("bfb_wap");
        String optString = jSONObject2.optString("url");
        ArrayList arrayList = new ArrayList();
        Iterator<String> keys = jSONObject2.keys();
        while (keys.hasNext()) {
            String next = keys.next();
            if (!"url".equals(next)) {
                ArrayList arrayList2 = new ArrayList();
                arrayList2.add(next);
                arrayList2.add(jSONObject2.getString(next));
                arrayList.add(TextUtils.join("=", arrayList2));
            }
        }
        if (arrayList.size() == 0) {
            this.b.a(CommonNetImpl.FAIL, "invalid_credential");
            return;
        }
        this.c = optString + "?" + TextUtils.join(com.alipay.sdk.sys.a.b, arrayList);
        a("file:///android_asset/pingpp_web.html", (byte[]) null);
    }
}
