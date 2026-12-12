package com.pingplusplus.android;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.JavascriptInterface;
import android.webkit.ValueCallback;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.ProgressBar;
import com.pingplusplus.android.WebViewEx;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes2.dex */
public class g {
    protected WebViewEx a;
    protected PaymentActivity b;
    protected String c;
    protected ImageView d;
    protected ProgressBar e;
    protected FrameLayout f;
    private View g;
    protected boolean j;
    public ValueCallback<Uri> l;
    public ValueCallback<Uri[]> m;
    protected boolean h = PingppObject.getInstance().ignoreResultUrl;
    private boolean i = PingppObject.getInstance().ignoreTitleBar;
    protected boolean k = true;

    class a implements View.OnClickListener {
        a() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            g.this.b();
        }
    }

    class b extends WebViewEx.b {
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        b(WebViewEx webViewEx) {
            super();
            webViewEx.getClass();
        }

        @Override // com.pingplusplus.android.WebViewEx.b, android.webkit.WebViewClient
        public void onPageFinished(WebView webView, String str) {
            super.onPageFinished(webView, str);
            g.this.e.setVisibility(8);
        }

        @Override // com.pingplusplus.android.WebViewEx.b, android.webkit.WebViewClient
        public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
            super.onPageStarted(webView, str, bitmap);
        }

        @Override // android.webkit.WebViewClient
        public void onReceivedError(WebView webView, int i, String str, String str2) {
            g.this.b.a(CommonNetImpl.FAIL);
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, String str) {
            return super.shouldOverrideUrlLoading(webView, str);
        }
    }

    public final class c {
        public c() {
        }

        @JavascriptInterface
        public void showSource(String str) {
            if (str.contains("支付成功")) {
                g gVar = g.this;
                gVar.j = true;
                gVar.b.e = "success";
            }
            if (str.contains("您已购买成功") || str.contains("本次消费已计入您的账单")) {
                g gVar2 = g.this;
                gVar2.j = true;
                gVar2.b.e = "success";
            }
        }
    }

    public class d {
        public d(Context context) {
        }

        @JavascriptInterface
        public void paymentResult(String str) {
            if (str == null) {
                g.this.b.a(CommonNetImpl.FAIL, "unknown_error");
            } else if (str.equals("success")) {
                g.this.b.a("success");
            } else {
                g.this.b.a(CommonNetImpl.FAIL, "unknown_error");
            }
        }

        @JavascriptInterface
        public void setResult(String str) {
            if (str == null) {
                g.this.b.a(CommonNetImpl.FAIL, "unknown_error");
            } else if (str.equals("success")) {
                g.this.b.a("success");
            } else {
                g.this.b.a(CommonNetImpl.FAIL, "unknown_error");
            }
        }

        @JavascriptInterface
        public void testmodeResult(String str) {
            PaymentActivity paymentActivity;
            String str2;
            String str3;
            if (str == null) {
                g.this.b.a(CommonNetImpl.FAIL, "unknown_error");
                return;
            }
            char c = 65535;
            int hashCode = str.hashCode();
            if (hashCode != -1867169789) {
                if (hashCode != -1367724422) {
                    if (hashCode != 3135262) {
                        if (hashCode == 96784904 && str.equals("error")) {
                            c = 3;
                        }
                    } else if (str.equals(CommonNetImpl.FAIL)) {
                        c = 2;
                    }
                } else if (str.equals(CommonNetImpl.CANCEL)) {
                    c = 1;
                }
            } else if (str.equals("success")) {
                c = 0;
            }
            switch (c) {
                case 0:
                    g.this.b.a("success");
                    return;
                case 1:
                    paymentActivity = g.this.b;
                    str2 = CommonNetImpl.CANCEL;
                    str3 = "user_cancelled";
                    break;
                case 2:
                    paymentActivity = g.this.b;
                    str2 = CommonNetImpl.FAIL;
                    str3 = "channel_returns_fail";
                    break;
                case 3:
                    paymentActivity = g.this.b;
                    str2 = CommonNetImpl.FAIL;
                    str3 = "testmode_notify_failed";
                    break;
                default:
                    paymentActivity = g.this.b;
                    str2 = CommonNetImpl.FAIL;
                    str3 = "unknown_error";
                    break;
            }
            paymentActivity.a(str2, str3);
        }
    }

    public g(Activity activity, JSONObject jSONObject) {
        this.a = new WebViewEx(activity);
        this.b = (PaymentActivity) activity;
        try {
            this.g = LayoutInflater.from(activity).inflate(activity.getResources().getIdentifier("activity_pingpp_payment", "layout", activity.getPackageName()), (ViewGroup) null);
            this.a = (WebViewEx) this.g.findViewById(activity.getResources().getIdentifier("pingpp_webView", "id", activity.getPackageName()));
            this.e = (ProgressBar) this.g.findViewById(activity.getResources().getIdentifier("pingpp_progressbar", "id", activity.getPackageName()));
            this.f = (FrameLayout) this.g.findViewById(activity.getResources().getIdentifier("pingpp_title", "id", activity.getPackageName()));
            this.d = (ImageView) this.g.findViewById(activity.getResources().getIdentifier("pingpp_back", "id", activity.getPackageName()));
            this.d.setOnClickListener(new a());
            d();
            c();
            a();
            try {
                a(jSONObject);
            } catch (JSONException e) {
                this.b.a(CommonNetImpl.FAIL, "invalid_credential");
                e.printStackTrace();
            }
        } catch (Exception unused) {
            Log.e("PING++", "请导入 activity_pingpp_payment.xml 文件");
            this.b.a(CommonNetImpl.FAIL);
        }
    }

    private void d() {
        WebSettings settings = this.a.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setSavePassword(false);
        settings.setSaveFormData(false);
        settings.setSupportZoom(false);
        settings.setJavaScriptCanOpenWindowsAutomatically(true);
        settings.setDomStorageEnabled(true);
        settings.setUserAgentString(String.format("%s; %s/%s", settings.getUserAgentString(), "PingppAndroidSDK", Pingpp.VERSION));
        this.a.a(new d(this.b), "PingppAndroidSDK");
        this.a.a(new d(this.b), "PingppSDK");
        this.a.a(new c(), "local_obj");
        this.a.removeJavascriptInterface("accessibility");
        this.a.removeJavascriptInterface("searchBoxJavaBridge_");
        this.a.removeJavascriptInterface("accessibilityTraversal");
    }

    public g a(boolean z) {
        ImageView imageView;
        int i;
        if (z) {
            imageView = this.d;
            i = 8;
        } else {
            imageView = this.d;
            i = 0;
        }
        imageView.setVisibility(i);
        return this;
    }

    protected void a() {
        WebViewEx webViewEx = this.a;
        webViewEx.getClass();
        webViewEx.setWebViewClient(new b(webViewEx));
    }

    /* JADX INFO: Access modifiers changed from: protected */
    public void a(String str) {
        try {
            Uri parse = Uri.parse(str);
            Intent intent = new Intent();
            intent.setAction("android.intent.action.VIEW");
            intent.setData(parse);
            this.b.startActivity(intent);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void a(String str, byte[] bArr) {
        this.b.setContentView(this.g);
        if (bArr == null) {
            this.a.loadUrl(str);
        } else {
            this.a.postUrl(str, bArr);
        }
    }

    protected void a(JSONObject jSONObject) {
        String optString = jSONObject.optString("channel");
        String optString2 = jSONObject.optString("order_id");
        String optString3 = jSONObject.optString("id");
        PingppLog.d("模拟支付页面: 支付渠道 " + optString);
        String format = TextUtils.isEmpty(optString2) ? String.format("https://sissi.pingxx.com/mock.php?ch_id=%s&channel=%s", optString3, optString) : String.format("https://sissi.pingxx.com/mock.php?ch_id=%s&channel=%s&or_id=%s", optString3, optString, optString2);
        PingppLog.a(format);
        a(format, null);
    }

    public void b() {
        if (this.k) {
            WebViewEx webViewEx = this.a;
            if (webViewEx != null && webViewEx.canGoBack() && !this.j) {
                this.a.goBack();
            } else {
                PaymentActivity paymentActivity = this.b;
                paymentActivity.a(paymentActivity.e);
            }
        }
    }

    public void c() {
        if (this.i) {
            this.f.setVisibility(8);
        }
    }
}
