package com.pingplusplus.android.k;

import android.annotation.TargetApi;
import android.app.Activity;
import android.graphics.Bitmap;
import android.text.TextUtils;
import android.webkit.WebView;
import cmb.pb.util.CMBKeyboardFunc;
import com.pingplusplus.android.PaymentActivity;
import com.pingplusplus.android.WebViewEx;
import com.pingplusplus.android.g;
import com.tencent.sonic.sdk.SonicSession;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Iterator;
import org.json.JSONObject;

/* loaded from: classes2.dex */
public class b extends g {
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
            ((g) b.this).e.setVisibility(8);
        }

        @Override // com.pingplusplus.android.WebViewEx.b, android.webkit.WebViewClient
        @TargetApi(11)
        public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
            super.onPageStarted(webView, str, bitmap);
            if ("https://netpay.cmbchina.com/netpayment/BaseHttp.dll?MB_EUserP_PayOK".startsWith(str) || "http://121.15.180.66:801/netpayment/BaseHttp.dll?MB_EUserP_PayOK".startsWith(str)) {
                ((g) b.this).j = true;
                ((g) b.this).b.e = "success";
            }
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, String str) {
            try {
                if (Class.forName("cmb.pb.util.CMBKeyboardFunc") != null) {
                    if (new CMBKeyboardFunc(((g) b.this).b).HandleUrlCall(webView, str)) {
                        return true;
                    }
                }
            } catch (ClassNotFoundException e) {
                e.printStackTrace();
            }
            if (b.this.n != null && str.startsWith(b.this.n)) {
                if (((g) b.this).h) {
                    ((g) b.this).b.a("success");
                } else {
                    ((g) b.this).b.e = "success";
                    ((g) b.this).j = true;
                }
            }
            return super.shouldOverrideUrlLoading(webView, str);
        }
    }

    public b(Activity activity, JSONObject jSONObject) {
        super(activity, jSONObject);
    }

    @Override // com.pingplusplus.android.g
    protected void a() {
        WebViewEx webViewEx = this.a;
        webViewEx.getClass();
        webViewEx.setWebViewClient(new a(webViewEx));
    }

    @Override // com.pingplusplus.android.g
    protected void a(JSONObject jSONObject) {
        JSONObject optJSONObject = jSONObject.getJSONObject("credential").optJSONObject("cmb_wallet");
        this.n = jSONObject.getJSONObject(SonicSession.WEB_RESPONSE_EXTRA).optString("result_url");
        ArrayList arrayList = new ArrayList();
        Iterator<String> keys = optJSONObject.keys();
        String str = null;
        while (keys.hasNext()) {
            String next = keys.next();
            if ("ChannelUrl".equalsIgnoreCase(next)) {
                str = optJSONObject.optString(next);
            } else if (!"channelVersion".equalsIgnoreCase(next)) {
                ArrayList arrayList2 = new ArrayList();
                arrayList2.add(next);
                try {
                    arrayList2.add(URLEncoder.encode(optJSONObject.getString(next), "UTF-8"));
                } catch (UnsupportedEncodingException unused) {
                    this.b.a(CommonNetImpl.FAIL);
                }
                arrayList.add(TextUtils.join("=", arrayList2));
            }
        }
        if (arrayList.size() == 0) {
            this.b.a(CommonNetImpl.FAIL, "invalid_credential");
            return;
        }
        try {
            a(str + "?", TextUtils.join(com.alipay.sdk.sys.a.b, arrayList).getBytes("utf-8"));
        } catch (UnsupportedEncodingException e) {
            e.printStackTrace();
        }
    }

    @Override // com.pingplusplus.android.g
    public void b() {
        WebViewEx webViewEx = this.a;
        if (webViewEx == null || webViewEx.getUrl() == null || !this.a.getUrl().startsWith("https://netpay.cmbchina.com/EUserPayOS/BaseHttp.dll?MB_EUserPay")) {
            super.b();
        } else {
            PaymentActivity paymentActivity = this.b;
            paymentActivity.a(paymentActivity.e);
        }
    }
}
