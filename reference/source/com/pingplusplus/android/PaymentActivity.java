package com.pingplusplus.android;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.support.v4.os.EnvironmentCompat;
import android.util.Log;
import com.alipay.sdk.app.PayTask;
import com.alipay.sdk.util.l;
import com.ccb.ccbnetpay.message.CcbPayResultListener;
import com.ccb.ccbnetpay.platform.CcbPayPlatform;
import com.ccb.ccbnetpay.platform.Platform;
import com.cmcc.wallet.openpay.MocamOpenPayManager;
import com.pingplusplus.android.PingppDataCollection;
import com.tencent.sonic.sdk.SonicSession;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import com.unionpay.UPPayAssistEx;
import com.unionpay.UPQuerySEPayInfoCallback;
import java.io.UnsupportedEncodingException;
import java.lang.ref.WeakReference;
import java.net.URLEncoder;
import java.util.Arrays;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes2.dex */
public class PaymentActivity extends Activity implements com.pingplusplus.android.b {
    public static final String EXTRA_CHARGE = "com.pingplusplus.android.PaymentActivity.CHARGE";
    private static final String[] o = {"alipay", "wx", "upacp", "yeepay_wap", "jdpay_wap", "bfb_wap", "qpay", "cmb_wallet", "isv_wap", "isv_qr", "cb_alipay", "cb_wx", "ccb_pay", "cmpay", "cb_isv_alipay", "cb_isv_wx"};
    private JSONObject f;
    private com.pingplusplus.android.d k;
    private String l;
    private g m;
    private String a = null;
    public int b = 0;
    public int c = 0;
    public int d = 0;
    public String e = CommonNetImpl.CANCEL;
    private j g = null;
    private boolean h = false;
    private boolean i = false;
    private boolean j = false;
    private Handler n = new e(this);

    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (PingppObject.getInstance().isOne) {
                PingppObject.getInstance().dataCollection.a(PingppDataCollection.b.ONE);
                PingppObject.getInstance().dataCollection.a(PaymentActivity.this.f);
            } else {
                PingppDataCollection pingppDataCollection = new PingppDataCollection(PaymentActivity.this);
                pingppDataCollection.a(PaymentActivity.this.f);
                pingppDataCollection.a(PingppDataCollection.b.SDK);
                pingppDataCollection.sendToServer();
            }
        }
    }

    class b extends Thread {
        final /* synthetic */ String a;

        b(String str) {
            this.a = str;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            try {
                PayTask payTask = new PayTask(PaymentActivity.this);
                PingppLog.d("alipaysdk version: " + payTask.getVersion());
                Map<String, String> payV2 = payTask.payV2(this.a, true);
                PingppLog.d("PaymentActivity alipay result: " + payV2);
                Message message = new Message();
                message.what = 1;
                message.obj = payV2;
                PaymentActivity.this.n.sendMessage(message);
            } catch (NoClassDefFoundError e) {
                e.printStackTrace();
                String str = PingppObject.getInstance().currentChannel;
                PaymentActivity.this.a(CommonNetImpl.FAIL, "channel_sdk_not_included:" + str, "不支持该渠道: " + str + "。缺少支付宝的 SDK。");
            }
        }
    }

    class c implements UPQuerySEPayInfoCallback {
        final /* synthetic */ String a;
        final /* synthetic */ String b;

        c(String str, String str2) {
            this.a = str;
            this.b = str2;
        }

        public void onError(String str, String str2, String str3, String str4) {
            PingppLog.d("UPPayAssistEx.getSEPayInfo->onError seName=" + str + " seType=" + str2 + " errorCode=" + str3 + " errorDesc=" + str4);
            UPPayAssistEx.startPay(PaymentActivity.this, (String) null, (String) null, this.a, this.b);
        }

        public void onResult(String str, String str2, int i, Bundle bundle) {
            if (!Pingpp.isPermissionSEPay) {
                UPPayAssistEx.startPay(PaymentActivity.this, (String) null, (String) null, this.a, this.b);
                return;
            }
            PingppLog.d("seName=" + str + " seType=" + str2);
            UPPayAssistEx.startSEPay(PaymentActivity.this, (String) null, (String) null, this.a, this.b, str2);
        }
    }

    class d implements CcbPayResultListener {
        d() {
        }

        public void onFailed(String str) {
            PaymentActivity.this.a(CommonNetImpl.FAIL, str);
        }

        public void onSuccess(Map<String, String> map) {
            PaymentActivity paymentActivity;
            String str;
            if ("Y".equals(map.get(com.alipay.security.mobile.module.http.model.c.g))) {
                paymentActivity = PaymentActivity.this;
                str = "success";
            } else {
                paymentActivity = PaymentActivity.this;
                str = CommonNetImpl.FAIL;
            }
            paymentActivity.a(str);
        }
    }

    static class e extends Handler {
        WeakReference<PaymentActivity> a;

        e(PaymentActivity paymentActivity) {
            this.a = new WeakReference<>(paymentActivity);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            PaymentActivity paymentActivity = this.a.get();
            int i = message.what;
            if (i != 1) {
                if (i == 2) {
                    paymentActivity.a("success");
                    return;
                } else {
                    if (i != 3) {
                        paymentActivity.a(CommonNetImpl.FAIL, "testmode_notify_failed");
                        return;
                    }
                    return;
                }
            }
            Map map = (Map) message.obj;
            try {
                String str = (String) map.get(l.a);
                int intValue = str == null ? 0 : Integer.valueOf(str).intValue();
                if (intValue == 9000) {
                    paymentActivity.a("success");
                } else if (intValue == 6001) {
                    paymentActivity.a(CommonNetImpl.CANCEL, "user_cancelled");
                } else {
                    paymentActivity.a(CommonNetImpl.FAIL, "channel_returns_fail", (String) map.get("meno"));
                }
            } catch (Exception unused) {
                paymentActivity.a(CommonNetImpl.FAIL, "channel_returns_fail", map.toString());
            }
        }
    }

    private void a(JSONObject jSONObject) {
        try {
            if (a(jSONObject, "upacp", this.a)) {
                k(jSONObject);
            } else if (a(jSONObject, "wx", this.a) || a(jSONObject, "cb_wx", this.a) || a(jSONObject, "cb_isv_wx", this.a)) {
                l(jSONObject);
            } else if (a(jSONObject, "alipay", this.a) || a(jSONObject, "cb_alipay", this.a) || a(jSONObject, "cb_isv_alipay", this.a)) {
                b(jSONObject);
            } else if (a(jSONObject, "bfb_wap", this.a)) {
                c(jSONObject);
            } else if (a(jSONObject, "yeepay_wap", this.a)) {
                m(jSONObject);
            } else if (a(jSONObject, "jdpay_wap", this.a)) {
                i(jSONObject);
            } else if (a(jSONObject, "qpay", this.a)) {
                j(jSONObject);
            } else if (a(jSONObject, "cmb_wallet", this.a)) {
                e(jSONObject);
            } else if (a(jSONObject, "isv_wap", this.a)) {
                h(jSONObject);
            } else if (a(jSONObject, "isv_qr", this.a)) {
                g(jSONObject);
            } else if (a(jSONObject, "ccb_pay", this.a)) {
                d(jSONObject);
            } else if (a(jSONObject, "cmpay", this.a)) {
                f(jSONObject);
            } else {
                PingppObject.getInstance().currentChannel = null;
                a(CommonNetImpl.FAIL, "invalid_credential");
            }
        } catch (JSONException e2) {
            e2.printStackTrace();
            PingppObject.getInstance().currentChannel = null;
            a(CommonNetImpl.FAIL, "invalid_credential");
        }
    }

    private boolean a(JSONObject jSONObject, String str, String str2) {
        return (str2 == null || str2.equals(str)) && jSONObject.has(str) && !jSONObject.getString(str).equals("[]") && !jSONObject.getString(str).equals("{}");
    }

    private void b(String str, String str2) {
        this.m = new g(this, this.f);
    }

    private void b(JSONObject jSONObject) {
        String str;
        String str2;
        JSONObject jSONObject2 = jSONObject.getJSONObject(this.a);
        PingppLog.d("PaymentActivity start alipay credential : " + jSONObject);
        String string = jSONObject2.getString("orderInfo");
        if (!"https://".equals(string.substring(0, 8))) {
            new b(string).start();
            return;
        }
        if (f.a(this, "com.eg.android.AlipayGphone")) {
            Intent intent = new Intent("android.intent.action.VIEW");
            StringBuilder sb = new StringBuilder();
            sb.append("alipays://platformapi/startapp?appId=20000067&url=");
            try {
                sb.append(URLEncoder.encode(string, "UTF-8"));
                String sb2 = sb.toString();
                PingppLog.d("Opening URL: " + sb2);
                intent.setData(Uri.parse(sb2));
                this.d = 1;
                startActivity(intent);
                return;
            } catch (UnsupportedEncodingException e2) {
                e2.printStackTrace();
                str = CommonNetImpl.FAIL;
                str2 = "URL_encode_failed";
            }
        } else {
            str = CommonNetImpl.FAIL;
            str2 = "alipay_app_not_installed";
        }
        a(str, str2);
    }

    private void c() {
        new Thread(new a()).start();
    }

    private void c(JSONObject jSONObject) {
        this.m = new com.pingplusplus.android.k.a(this, this.f);
    }

    private void d(JSONObject jSONObject) {
        new CcbPayPlatform.Builder().setActivity(this).setListener(new d()).setParams(jSONObject.getJSONObject("ccb_pay").getString("orderinfo")).setPayStyle(Platform.PayStyle.APP_OR_H5_PAY).build().pay();
    }

    private void e(JSONObject jSONObject) {
        String string = jSONObject.getString("cmb_wallet");
        if (!string.startsWith("cmbmobilebank://")) {
            this.m = new com.pingplusplus.android.k.b(this, this.f);
            return;
        }
        try {
            Intent intent = new Intent();
            intent.setData(Uri.parse(string));
            intent.setAction("android.intent.action.VIEW");
            startActivity(intent);
            this.i = true;
        } catch (Exception unused) {
            a(CommonNetImpl.FAIL, "cmbwallet_app_not_installed");
        }
    }

    private void f(JSONObject jSONObject) {
        String queryParameter = Uri.parse(jSONObject.optString("cmpay")).getQueryParameter("SESSIONID");
        String optString = this.f.optJSONObject(SonicSession.WEB_RESPONSE_EXTRA).optString("user_token");
        MocamOpenPayManager.getInstance().setMocamOpenPayListener(new com.pingplusplus.android.a(this));
        MocamOpenPayManager.getInstance().pay(this, queryParameter, optString);
    }

    private void g(JSONObject jSONObject) {
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse("alipays://platformapi/startApp?saId=10000007&qrcode=" + jSONObject.optString("isv_qr"))));
        } catch (Exception unused) {
            a(CommonNetImpl.FAIL, "alipay_app_not_installed");
        }
    }

    private void h(JSONObject jSONObject) {
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse("alipays://platformapi/startApp?appId=10000011&url=" + jSONObject.optString("isv_wap"))));
        } catch (Exception unused) {
            a(CommonNetImpl.FAIL, "alipay_app_not_installed");
        }
    }

    private void i(JSONObject jSONObject) {
        this.m = new com.pingplusplus.android.k.c(this, this.f);
    }

    private void j(JSONObject jSONObject) {
        try {
            JSONObject jSONObject2 = jSONObject.getJSONObject("qpay");
            PingppLog.d("PaymentActivity start qpay credential : " + jSONObject);
            String string = jSONObject2.getString("app_id");
            PingppObject.getInstance().qqAppId = string;
            try {
                this.k = new com.pingplusplus.android.d(this, string);
                PingppObject.getInstance().pingppQPayHandler = this.k;
                if (!this.k.b()) {
                    a("invalid", "qq_app_not_installed");
                } else if (!this.k.a()) {
                    a(CommonNetImpl.FAIL, "qq_app_not_support");
                } else {
                    this.c = 1;
                    this.k.a(jSONObject2);
                }
            } catch (NoClassDefFoundError e2) {
                e2.printStackTrace();
                String str = PingppObject.getInstance().currentChannel;
                a(CommonNetImpl.FAIL, "channel_sdk_not_included:" + str, "不支持该渠道: " + str + "。缺少QQ钱包的 SDK。");
            }
        } catch (Exception e3) {
            e3.printStackTrace();
        }
    }

    private void k(JSONObject jSONObject) {
        if (PaymentActivity.class.getResourceAsStream("/assets/data.bin") != null) {
            n(jSONObject);
        } else {
            Log.e("PING++", "缺少 data.bin 文件, 将 SDK 中 assets 下 data.bin  文件拷贝到项目中");
            a(CommonNetImpl.FAIL);
        }
    }

    private void l(JSONObject jSONObject) {
        JSONObject jSONObject2 = jSONObject.getJSONObject(this.a);
        PingppLog.d("PaymentActivity start wx credential : " + jSONObject);
        String string = jSONObject2.getString("appId");
        PingppObject.getInstance().wxAppId = string;
        try {
            this.g = new i(this, string);
            PingppObject pingppObject = PingppObject.getInstance();
            j jVar = this.g;
            pingppObject.pingppWxHandler = jVar;
            if (!jVar.b()) {
                a("invalid", "wx_app_not_installed");
                return;
            }
            if (!(this.g.a() >= 570425345)) {
                a(CommonNetImpl.FAIL, "wx_app_not_support");
            } else {
                this.b = 1;
                this.g.a(jSONObject2);
            }
        } catch (NoClassDefFoundError e2) {
            e2.printStackTrace();
            String str = PingppObject.getInstance().currentChannel;
            a(CommonNetImpl.FAIL, "channel_sdk_not_included:" + str, "不支持该渠道: " + str + "。缺少微信的 SDK。");
        }
    }

    private void m(JSONObject jSONObject) {
        this.m = new com.pingplusplus.android.k.d(this, this.f).a(PingppObject.getInstance().ignoreTitleBar);
    }

    private void n(JSONObject jSONObject) {
        JSONObject jSONObject2 = jSONObject.getJSONObject("upacp");
        StringBuilder sb = new StringBuilder();
        sb.append("PaymentActivity start upacp credential: ");
        sb.append(jSONObject);
        sb.append(", isPermissionSEPay: ");
        sb.append(Pingpp.isPermissionSEPay ? SonicSession.OFFLINE_MODE_TRUE : SonicSession.OFFLINE_MODE_FALSE);
        PingppLog.d(sb.toString());
        try {
            UPPayAssistEx.getSEPayInfo(this, new c(jSONObject2.getString("tn"), jSONObject2.getString("mode")));
        } catch (NoClassDefFoundError e2) {
            e2.printStackTrace();
            String str = PingppObject.getInstance().currentChannel;
            a(CommonNetImpl.FAIL, "channel_sdk_not_included:" + str, "不支持该渠道: " + str + "。缺少银联的 SDK。");
        }
    }

    public void a() {
        int i = PingppObject.getInstance().qpayErrCode;
        if (i == 0) {
            a("success");
        } else if (i == -1) {
            a(CommonNetImpl.CANCEL, "user_cancelled");
        } else {
            a(CommonNetImpl.FAIL, "channel_returns_fail", "qpay_err_code:" + i);
        }
        PingppObject.getInstance().qpayErrCode = -10;
    }

    public void a(String str) {
        a(str, "");
    }

    public void a(String str, String str2) {
        a(str, str2, "");
    }

    public void a(String str, String str2, String str3) {
        PingppLog.a("setResultAndFinish result=" + str + " isWXPayEntryActivity=" + this.h);
        PingppObject.getInstance().currentChannel = null;
        PingppObject.getInstance().pingppWxHandler = null;
        PingppObject.getInstance().pingppQPayHandler = null;
        PingppObject.getInstance().qpayScheme = null;
        PingppObject.getInstance().wxAppId = null;
        PingppObject.getInstance().qqAppId = null;
        Intent intent = new Intent();
        intent.putExtra("pay_result", str);
        intent.putExtra("error_msg", str2);
        intent.putExtra("extra_msg", str3);
        setResult(-1, intent);
        finish();
    }

    public void a(boolean z, String str, int i) {
        this.c = 0;
        if (z) {
            a("success");
        } else {
            a(i == -1 ? CommonNetImpl.CANCEL : CommonNetImpl.FAIL, str);
        }
    }

    protected boolean a(Intent intent) {
        Uri data = intent.getData();
        if (data == null || !"alipayagreementresult".equals(data.getHost())) {
            return false;
        }
        setIntent(intent);
        return true;
    }

    protected boolean a(Intent intent, boolean z) {
        if (z && this.d == 1) {
            this.d = 0;
        } else {
            Uri data = intent.getData();
            if (data == null || !"alipayagreementresult".equals(data.getHost())) {
                return false;
            }
        }
        a(EnvironmentCompat.MEDIA_UNKNOWN, "please_check_result_from_server");
        return true;
    }

    public void b() {
        int i = PingppObject.getInstance().wxErrCode;
        if (i == 0) {
            a("success");
        } else if (i == -2) {
            a(CommonNetImpl.CANCEL, "user_cancelled");
        } else {
            a(CommonNetImpl.FAIL, "channel_returns_fail", "wx_err_code:" + i);
        }
        PingppObject.getInstance().wxErrCode = -10;
    }

    protected boolean b(Intent intent) {
        return a(intent, false);
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        String str;
        String str2;
        String str3;
        g gVar = this.m;
        if (gVar != null) {
            gVar.getClass();
            if (i != 1) {
                this.m.getClass();
                if (i == 2) {
                    if (this.m.m == null) {
                        return;
                    }
                    Uri data = (intent == null || i2 != -1) ? null : intent.getData();
                    if (data != null) {
                        this.m.m.onReceiveValue(new Uri[]{data});
                    } else {
                        this.m.m.onReceiveValue(new Uri[0]);
                    }
                    this.m.m = null;
                }
            } else {
                if (this.m.l == null) {
                    return;
                }
                this.m.l.onReceiveValue((intent == null || i2 != -1) ? null : intent.getData());
                this.m.l = null;
            }
        }
        if (i == 16) {
            a("success");
        }
        super.onActivityResult(i, i2, intent);
        if (PingppObject.getInstance().currentChannel == null || PingppObject.getInstance().currentChannel.equalsIgnoreCase("upacp")) {
            if (intent == null) {
                a(CommonNetImpl.FAIL, "");
                return;
            }
            String string = intent.getExtras().getString("pay_result");
            if (string == null) {
                str3 = CommonNetImpl.FAIL;
            } else {
                if (!string.equalsIgnoreCase("success")) {
                    if (string.equalsIgnoreCase(CommonNetImpl.FAIL)) {
                        str = CommonNetImpl.FAIL;
                        str2 = "channel_returns_fail";
                    } else if (string.equalsIgnoreCase(CommonNetImpl.CANCEL)) {
                        str = CommonNetImpl.CANCEL;
                        str2 = "user_cancelled";
                    } else {
                        str = CommonNetImpl.FAIL;
                        str2 = "unknown_error";
                    }
                    a(str, str2);
                    return;
                }
                str3 = "success";
            }
            a(str3);
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        PingppLog.d("ACTIVITY_LIFE_CYCLE: onBackPressed");
        g gVar = this.m;
        if (gVar != null) {
            gVar.b();
            return;
        }
        PingppObject.getInstance().currentChannel = null;
        Intent intent = new Intent();
        intent.putExtra("pay_result", this.e);
        setResult(-1, intent);
        super.onBackPressed();
    }

    /* JADX WARN: Removed duplicated region for block: B:44:0x01ad  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x01eb  */
    @Override // android.app.Activity
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected void onCreate(Bundle bundle) {
        JSONObject jSONObject;
        String str;
        PingppLog.d("ACTIVITY_LIFE_CYCLE: onCreate");
        super.onCreate(bundle);
        if (bundle != null) {
            a(EnvironmentCompat.MEDIA_UNKNOWN);
            return;
        }
        Intent intent = getIntent();
        if (b(intent)) {
            return;
        }
        this.f = null;
        String stringExtra = intent.getStringExtra(EXTRA_CHARGE);
        if (stringExtra != null) {
            PingppLog.d("PaymentActivity received charge: " + stringExtra);
            try {
                this.f = new JSONObject(stringExtra);
                if (com.mimikko.servant.utils.g.dkZ.equals(this.f.optString("object"))) {
                    boolean optBoolean = this.f.optBoolean("livemode");
                    this.f.optString("charge");
                    String optString = this.f.optString("app");
                    this.l = this.f.optString("id");
                    JSONObject optJSONObject = this.f.optJSONObject("charge_essentials");
                    optJSONObject.put("livemode", optBoolean);
                    optJSONObject.put("app", optString);
                    optJSONObject.put("order_id", this.l);
                    if (this.f.has("charge") && this.f.getString("charge") != null && !"null".equals(this.f.getString("charge"))) {
                        str = this.f.getString("charge");
                    } else if (!optJSONObject.has("id") || optJSONObject.getString("id") == null || "null".equals(optJSONObject.getString("id"))) {
                        if (this.f.has("charges")) {
                            JSONArray jSONArray = this.f.getJSONObject("charges").getJSONArray("data");
                            String optString2 = optJSONObject.optString("channel");
                            for (int i = 0; i < jSONArray.length(); i++) {
                                if (jSONArray.getJSONObject(i).optString("channel").equals(optString2)) {
                                    str = jSONArray.getJSONObject(i).optString("id");
                                    break;
                                }
                            }
                        }
                        str = null;
                    } else {
                        str = optJSONObject.getString("id");
                    }
                    if (str == null) {
                        str = this.l;
                    }
                    optJSONObject.put("id", str);
                    this.f = optJSONObject;
                } else if ("recharge".equals(this.f.optString("object"))) {
                    this.f = this.f.optJSONObject("charge");
                }
                c();
            } catch (JSONException unused) {
                a(CommonNetImpl.FAIL, "invalid_charge_json_decode_fail");
            }
            if (this.f.has("credential")) {
                this.a = this.f.getString("channel");
                if (this.f.has("livemode") && !this.f.getBoolean("livemode")) {
                    if (this.f.optBoolean("paid")) {
                        a(CommonNetImpl.FAIL, "invalid_charge");
                        return;
                    } else {
                        b(this.f.getString("id"), this.a);
                        return;
                    }
                }
                jSONObject = this.f.getJSONObject("credential");
                if (jSONObject == null) {
                    PingppObject.getInstance().currentChannel = this.a;
                    PingppLog.d("PaymentActivity received channel: " + this.a);
                    if (Arrays.asList(o).contains(this.a)) {
                        a(jSONObject);
                        return;
                    } else {
                        PingppObject.getInstance().currentChannel = null;
                        a(CommonNetImpl.FAIL, "invalid_charge_no_such_channel");
                        return;
                    }
                }
                String str2 = PingppObject.getInstance().wxAppId;
                String str3 = PingppObject.getInstance().qqAppId;
                if (str2 != null) {
                    PingppLog.a("isWXPayEntryActivity");
                    this.h = true;
                    this.g = PingppObject.getInstance().pingppWxHandler;
                    j jVar = this.g;
                    if (jVar != null) {
                        jVar.a(this);
                        this.g.a(getIntent());
                        return;
                    }
                    return;
                }
                if (str3 == null) {
                    finish();
                    return;
                }
                this.k = PingppObject.getInstance().pingppQPayHandler;
                com.pingplusplus.android.d dVar = this.k;
                if (dVar != null) {
                    dVar.a(this);
                    this.k.a(getIntent());
                    return;
                }
                return;
            }
            a(CommonNetImpl.FAIL, "invalid_charge_no_credential");
        }
        jSONObject = null;
        if (jSONObject == null) {
        }
    }

    @Override // android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        PingppLog.d("ACTIVITY_LIFE_CYCLE: onDestroy");
        PingppLog.a("onDestroy isWXPayEntryActivity=" + this.h);
        this.d = 0;
    }

    @Override // android.app.Activity
    protected void onNewIntent(Intent intent) {
        PingppLog.d("ACTIVITY_LIFE_CYCLE: onNewIntent");
        super.onNewIntent(intent);
        PingppLog.a("onNewIntent isWXPayEntryActivity=" + this.h);
        if (a(intent)) {
            return;
        }
        if (this.g != null) {
            setIntent(intent);
            this.g.a(getIntent());
        } else if (this.k != null) {
            setIntent(intent);
            this.k.a(getIntent());
        }
    }

    @Override // android.app.Activity
    protected void onPause() {
        PingppLog.d("ACTIVITY_LIFE_CYCLE: onPause");
        super.onPause();
        if (this.b == 1) {
            this.b = 2;
        } else if (this.c == 1) {
            this.c = 2;
        }
    }

    @Override // android.app.Activity
    protected void onResume() {
        PingppLog.d("ACTIVITY_LIFE_CYCLE: onResume");
        super.onResume();
        PingppLog.a("onResume wxPayStatus=" + this.b + " isWXPayEntryActivity=" + this.h);
        if (a(getIntent(), true)) {
            return;
        }
        int i = this.b;
        if (i == 2 || this.c == 2) {
            a(CommonNetImpl.CANCEL, "user_cancelled");
            return;
        }
        if (i == 0 && PingppObject.getInstance().wxErrCode != -10 && "wx".equals(PingppObject.getInstance().currentChannel)) {
            b();
            return;
        }
        if (this.c == 0 && PingppObject.getInstance().qpayErrCode != -10 && "qpay".equals(PingppObject.getInstance().currentChannel)) {
            a();
            return;
        }
        if (!"isv_wap".equals(this.a) && !"isv_qr".equals(this.a)) {
            if (this.i) {
                this.i = false;
            } else {
                if (!this.j) {
                    if (!"ccb_pay".equals(this.a) || this.j) {
                        return;
                    }
                    this.j = true;
                    return;
                }
                this.j = false;
            }
        }
        a(EnvironmentCompat.MEDIA_UNKNOWN);
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        PingppLog.d("ACTIVITY_LIFE_CYCLE: onSaveInstanceState");
        super.onSaveInstanceState(bundle);
    }
}
