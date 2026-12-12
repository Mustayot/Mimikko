package com.pingplusplus.android;

import android.content.Context;
import android.content.Intent;
import com.tencent.mobileqq.openpay.api.IOpenApi;
import com.tencent.mobileqq.openpay.api.IOpenApiListener;
import com.tencent.mobileqq.openpay.api.OpenApiFactory;
import com.tencent.mobileqq.openpay.data.base.BaseResponse;
import com.tencent.mobileqq.openpay.data.pay.PayApi;
import com.tencent.mobileqq.openpay.data.pay.PayResponse;
import org.json.JSONObject;

/* loaded from: classes2.dex */
public class d implements IOpenApiListener {
    private IOpenApi a;
    public String b;
    private int c = 1;
    private PaymentActivity d;
    private PaymentActivity e;

    public d(Context context, String str) {
        this.b = str;
        this.a = OpenApiFactory.getInstance(context.getApplicationContext(), str);
        if (context instanceof PaymentActivity) {
            this.d = (PaymentActivity) context;
        }
    }

    public void a(Intent intent) {
        this.a.handleIntent(intent, this);
    }

    public void a(PaymentActivity paymentActivity) {
        if (paymentActivity.equals(this.d)) {
            return;
        }
        PingppLog.a("qPayEnActivity not equals paymentActivity");
        this.e = paymentActivity;
    }

    public void a(JSONObject jSONObject) {
        String str;
        PayApi payApi = new PayApi();
        StringBuilder sb = new StringBuilder();
        sb.append("");
        int i = this.c;
        this.c = i + 1;
        sb.append(i);
        payApi.serialNumber = sb.toString();
        if (PingppObject.getInstance().qpayScheme == null) {
            str = "qwallet" + this.b;
        } else {
            str = PingppObject.getInstance().qpayScheme;
        }
        payApi.callbackScheme = str;
        payApi.pubAcc = "";
        payApi.pubAccHint = "";
        payApi.timeStamp = System.currentTimeMillis() / 1000;
        payApi.sigType = "HMAC-SHA1";
        payApi.bargainorId = jSONObject.optString("bargainor_id");
        payApi.appId = this.b;
        payApi.nonce = jSONObject.optString("nonce");
        payApi.sig = jSONObject.optString("sign");
        payApi.tokenId = jSONObject.optString("token_id");
        if (payApi.checkParams()) {
            this.a.execApi(payApi);
        }
    }

    public boolean a() {
        return this.a.isMobileQQSupportApi("pay");
    }

    public boolean b() {
        return this.a.isMobileQQInstalled();
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x00c0  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x00b9  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void onOpenResponse(BaseResponse baseResponse) {
        String str;
        boolean isSuccess;
        int i;
        PaymentActivity paymentActivity;
        String str2 = "";
        if (baseResponse == null) {
            str = "response is null.";
        } else {
            if (baseResponse instanceof PayResponse) {
                PayResponse payResponse = (PayResponse) baseResponse;
                String str3 = " apiName:" + payResponse.apiName + " serialnumber:" + payResponse.serialNumber + " isSucess:" + payResponse.isSuccess() + " retCode:" + payResponse.retCode + " retMsg:" + payResponse.retMsg;
                isSuccess = payResponse.isSuccess();
                String str4 = payResponse.retMsg;
                i = payResponse.retCode;
                if (!payResponse.isSuccess() || payResponse.isPayByWeChat()) {
                    str = str3;
                } else {
                    str = str3 + " transactionId:" + payResponse.transactionId + " payTime:" + payResponse.payTime + " callbackUrl:" + payResponse.callbackUrl + " totalFee:" + payResponse.totalFee + " spData:" + payResponse.spData;
                }
                str2 = str4;
                PingppLog.d(str);
                this.d.c = 0;
                PingppObject.getInstance().qpayErrCode = i;
                paymentActivity = this.e;
                if (paymentActivity != null) {
                    this.d.a(isSuccess, str2, i);
                    return;
                } else {
                    paymentActivity.finish();
                    this.e = null;
                    return;
                }
            }
            str = "response is not PayResponse.";
        }
        isSuccess = false;
        i = 0;
        PingppLog.d(str);
        this.d.c = 0;
        PingppObject.getInstance().qpayErrCode = i;
        paymentActivity = this.e;
        if (paymentActivity != null) {
        }
    }
}
