package com.pingplusplus.android;

import com.cmcc.wallet.openpay.MocamOpenPayListener;
import com.umeng.socialize.net.dplus.CommonNetImpl;

/* loaded from: classes2.dex */
public class a implements MocamOpenPayListener {
    private PaymentActivity a;

    a(PaymentActivity paymentActivity) {
        this.a = paymentActivity;
    }

    public void onMocamPayResponse(int i, String str, String str2) {
        PaymentActivity paymentActivity;
        String str3;
        String str4;
        switch (i) {
            case -3:
                paymentActivity = this.a;
                str3 = CommonNetImpl.FAIL;
                str4 = "cmpay_app_need_upgrade";
                break;
            case -2:
                paymentActivity = this.a;
                str3 = CommonNetImpl.FAIL;
                str4 = "cmpay_app_not_installed";
                break;
            case -1:
                this.a.a(CommonNetImpl.CANCEL, "user_cancelled");
                return;
            case 0:
                this.a.a("success");
                return;
            default:
                return;
        }
        paymentActivity.a(str3, str4, str2);
    }
}
