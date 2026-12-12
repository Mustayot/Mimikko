package com.pingplusplus.android.k;

import android.app.Activity;
import android.graphics.Bitmap;
import android.text.TextUtils;
import android.webkit.WebView;
import com.pingplusplus.android.PingppLog;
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
public class c extends g {
    private String n;
    private String o;
    private String p;

    class a extends WebViewEx.b {
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        a(WebViewEx webViewEx) {
            super();
            webViewEx.getClass();
        }

        @Override // com.pingplusplus.android.WebViewEx.b, android.webkit.WebViewClient
        public void onPageFinished(WebView webView, String str) {
            super.onPageFinished(webView, str);
            ((g) c.this).e.setVisibility(8);
        }

        @Override // com.pingplusplus.android.WebViewEx.b, android.webkit.WebViewClient
        public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
            super.onPageStarted(webView, str, bitmap);
            if (c.this.n == null || !str.startsWith(c.this.n)) {
                return;
            }
            if (((g) c.this).h) {
                ((g) c.this).b.a("success");
            } else {
                ((g) c.this).b.e = "success";
                ((g) c.this).j = true;
            }
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, String str) {
            String str2;
            if (str.startsWith(c.this.n)) {
                ((g) c.this).b.a("success");
                ((g) c.this).a.destroy();
                ((g) c.this).a = null;
                str2 = "jdPay success";
            } else {
                if (!str.equals(c.this.p)) {
                    if ("https://www.jdpay.com/".equals(str)) {
                        c.this.a(str);
                    } else if (str.startsWith(c.this.o)) {
                        ((g) c.this).k = false;
                    }
                    return super.shouldOverrideUrlLoading(webView, str);
                }
                ((g) c.this).b.a(CommonNetImpl.FAIL);
                ((g) c.this).a.destroy();
                ((g) c.this).a = null;
                str2 = "jdPay fail";
            }
            PingppLog.d(str2);
            return true;
        }
    }

    public c(Activity activity, JSONObject jSONObject) {
        super(activity, jSONObject);
        this.o = "https://h5pay.jd.com/jdpay/payResult?";
    }

    @Override // com.pingplusplus.android.g
    protected void a() {
        WebViewEx webViewEx = this.a;
        webViewEx.getClass();
        webViewEx.setWebViewClient(new a(webViewEx));
    }

    @Override // com.pingplusplus.android.g
    protected void a(JSONObject jSONObject) {
        JSONObject optJSONObject = jSONObject.optJSONObject(SonicSession.WEB_RESPONSE_EXTRA);
        this.n = optJSONObject.optString("success_url");
        this.p = optJSONObject.optString("fail_url");
        JSONObject jSONObject2 = jSONObject.getJSONObject("credential");
        JSONObject jSONObject3 = jSONObject2.getJSONObject("jdpay_wap");
        PingppLog.d("PaymentActivity start jdpay_wap credential : " + jSONObject2);
        ArrayList arrayList = new ArrayList();
        Iterator<String> keys = jSONObject3.keys();
        String str = "https://m.jdpay.com/wepay/web/pay";
        while (keys.hasNext()) {
            String next = keys.next();
            if ("channelUrl".equals(next)) {
                str = jSONObject3.getString(next);
            } else {
                ArrayList arrayList2 = new ArrayList();
                arrayList2.add(next);
                try {
                    arrayList2.add(URLEncoder.encode(jSONObject3.getString(next), "UTF-8"));
                } catch (UnsupportedEncodingException e) {
                    e.printStackTrace();
                }
                arrayList.add(TextUtils.join("=", arrayList2));
            }
        }
        if (arrayList.size() == 0) {
            this.b.a(CommonNetImpl.FAIL, "invalid_credential");
        } else {
            a(str, TextUtils.join(com.alipay.sdk.sys.a.b, arrayList).getBytes());
        }
    }
}
