package com.pingplusplus.android.k;

import android.annotation.TargetApi;
import android.app.Activity;
import android.graphics.Bitmap;
import android.webkit.WebView;
import com.pingplusplus.android.PingppLog;
import com.pingplusplus.android.WebViewEx;
import com.pingplusplus.android.g;
import com.tencent.sonic.sdk.SonicSession;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import org.json.JSONObject;

/* loaded from: classes2.dex */
public class d extends g {
    private String n;

    class a extends WebViewEx.b {
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        a(WebViewEx webViewEx) {
            super();
            webViewEx.getClass();
        }

        @Override // com.pingplusplus.android.WebViewEx.b, android.webkit.WebViewClient
        public void onPageFinished(WebView webView, String str) {
            super.onPageFinished(webView, str);
            ((g) d.this).e.setVisibility(8);
        }

        @Override // com.pingplusplus.android.WebViewEx.b, android.webkit.WebViewClient
        @TargetApi(11)
        public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
            super.onPageStarted(webView, str, bitmap);
            if (d.this.n == null || !str.startsWith(d.this.n)) {
                return;
            }
            if (((g) d.this).h) {
                ((g) d.this).b.a("success");
            } else {
                ((g) d.this).j = true;
                ((g) d.this).b.e = "success";
            }
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, String str) {
            if (str.startsWith("http://shouyin.yeepay.com/nc-cashier-wap/wap/query/result")) {
                ((g) d.this).b.e = "success";
                ((g) d.this).j = true;
            }
            if (str.contains("https://ok.yeepay.com/paymobile/query/pay/success?") || str.contains("http://mobiletest.yeepay.com/paymobile/query/pay/success?")) {
                ((g) d.this).b.e = "success";
            }
            return super.shouldOverrideUrlLoading(webView, str);
        }
    }

    public d(Activity activity, JSONObject jSONObject) {
        super(activity, jSONObject);
    }

    @Override // com.pingplusplus.android.g
    protected void a() {
        WebViewEx webViewEx = this.a;
        webViewEx.getClass();
        webViewEx.setWebViewClient(new a(webViewEx));
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0067  */
    /* JADX WARN: Removed duplicated region for block: B:9:0x0064  */
    @Override // com.pingplusplus.android.g
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected void a(JSONObject jSONObject) {
        String str;
        String str2;
        this.n = jSONObject.getJSONObject(SonicSession.WEB_RESPONSE_EXTRA).getString("result_url");
        JSONObject jSONObject2 = jSONObject.getJSONObject("credential");
        JSONObject jSONObject3 = jSONObject2.getJSONObject("yeepay_wap");
        PingppLog.d("PaymentActivity start yeepay_wap credential : " + jSONObject2);
        String string = jSONObject3.getString("merchantaccount");
        try {
            str = URLEncoder.encode(jSONObject3.getString("encryptkey"), "UTF-8");
        } catch (UnsupportedEncodingException e) {
            e = e;
            str = null;
        }
        try {
            str2 = URLEncoder.encode(jSONObject3.getString("data"), "UTF-8");
        } catch (UnsupportedEncodingException e2) {
            e = e2;
            e.printStackTrace();
            str2 = null;
            a(String.format(!"live".equals(jSONObject3.getString("mode")) ? "https://ok.yeepay.com/paymobile/api/pay/request?merchantaccount=%s&encryptkey=%s&data=%s" : "http://mobiletest.yeepay.com/paymobile/api/pay/request?merchantaccount=%s&encryptkey=%s&data=%s", string, str, str2), (byte[]) null);
        }
        a(String.format(!"live".equals(jSONObject3.getString("mode")) ? "https://ok.yeepay.com/paymobile/api/pay/request?merchantaccount=%s&encryptkey=%s&data=%s" : "http://mobiletest.yeepay.com/paymobile/api/pay/request?merchantaccount=%s&encryptkey=%s&data=%s", string, str, str2), (byte[]) null);
    }
}
