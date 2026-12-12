package com.mimikko.mimikkoui.feature_store.ui;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.support.v4.os.EnvironmentCompat;
import android.webkit.JavascriptInterface;
import com.google.gson.k;
import com.google.gson.n;
import com.mimikko.common.b;
import com.mimikko.common.bean.d;
import com.mimikko.common.network.ErrorCode;
import com.mimikko.common.network.c;
import com.mimikko.mimikkoui.feature_store.ui.WebShopActivity;
import com.mimikko.mimikkoui.web_library.web.BaseWebViewActivity;
import com.pingplusplus.android.Pingpp;
import com.trello.rxlifecycle2.android.ActivityEvent;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.ath;
import def.atr;
import def.axp;
import def.axr;
import def.bgl;
import def.bgp;
import def.bhm;
import def.bjm;
import def.fc;
import def.ff;
import io.reactivex.Observable;
import java.lang.ref.WeakReference;
import java.util.Calendar;

@ff(eV = 1, path = "/store/shopcenter")
/* loaded from: classes.dex */
public class WebShopActivity extends BaseWebViewActivity {
    private static final String TAG = "WebShopActivity";
    private static final String ceW = "The purchase is successful";
    private static final String cfb = "https://prod.console.mimikko.cn/shop_v3/";

    @fc(name = "WhichPage")
    public String ceV = "";
    private boolean ceX = false;
    private c<com.mimikko.common.bean.c<n>> ceY;
    private axr ceZ;
    private boolean cfa;

    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity
    protected boolean agC() {
        return true;
    }

    private String agB() {
        return ath.bIT ? ath.bJk : "http://www.mimikko.cn/client/web_store/shop_v3/";
    }

    private enum ResultState {
        success("success"),
        fail(CommonNetImpl.FAIL),
        cancel(CommonNetImpl.CANCEL),
        invalid("invalid"),
        unknown(EnvironmentCompat.MEDIA_UNKNOWN);

        private String type;

        ResultState(String str) {
            this.type = str;
        }

        public String getType() {
            return this.type;
        }
    }

    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        String str;
        atr.XL().inject(this);
        this.cfa = "Vip".equals(this.ceV);
        super.onCreate(bundle);
        avt();
        bhm.ac(this);
        bhm.h(this, true);
        ZQ();
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, 0);
        calendar.set(12, 0);
        calendar.set(13, 0);
        calendar.set(14, 0);
        if (this.cfa) {
            str = agB() + "?t=" + calendar.getTimeInMillis() + "/#/?vip=1";
        } else {
            str = agB() + "?t=" + calendar.getTimeInMillis();
        }
        loadUrl(str);
        aW(new a(this));
        setMediaPlaybackRequiresUserGesture(false);
        awA();
        getWindow().getDecorView().post(new Runnable() { // from class: com.mimikko.mimikkoui.feature_store.ui.-$$Lambda$WebShopActivity$QQsnzSvS-KdqARMAO8Evv3lhpVc
            @Override // java.lang.Runnable
            public final void run() {
                WebShopActivity.this.agD();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void agD() {
        com.mimikko.mimikkoui.feature_store.ui.a.u(this);
    }

    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity
    public void abY() {
        awz();
        super.abY();
    }

    private void ZQ() {
        this.ceZ = (axr) com.mimikko.common.network.a.cl(this).create(axr.class);
        this.ceY = new c<com.mimikko.common.bean.c<n>>(this) { // from class: com.mimikko.mimikkoui.feature_store.ui.WebShopActivity.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                WebShopActivity.this.ceX = true;
                WebShopActivity.this.a(ShopJsMethods.PROCESS_IS_RUNNING, "");
                bjm.d("WebShopActivitymObserver start, isBusy = true");
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.c<n> cVar) {
                if (cVar == null || cVar.getValue() == null) {
                    WebShopActivity.this.ceX = false;
                    WebShopActivity.this.a(ShopJsMethods.OTHER_REASON, "支付失败");
                    return;
                }
                k ck = cVar.getValue().ck("credential");
                if (ck == null || ck.HH()) {
                    WebShopActivity.this.ceX = false;
                    if (WebShopActivity.ceW.equals(cVar.getValue().ck("app").Hw())) {
                        WebShopActivity.this.a(ShopJsMethods.PURCHASING_SUCCESS, "");
                        return;
                    } else {
                        WebShopActivity.this.a(ShopJsMethods.OTHER_REASON, "购买失败");
                        return;
                    }
                }
                Pingpp.createPayment(WebShopActivity.this, cVar.getValue().toString());
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                WebShopActivity.this.ceX = false;
                if (z) {
                    return;
                }
                WebShopActivity.this.a(ShopJsMethods.OTHER_REASON, "未知原因");
            }
        };
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        String string;
        super.onActivityResult(i, i2, intent);
        if (intent != null && i == Pingpp.REQUEST_CODE_PAYMENT) {
            this.ceX = false;
            Bundle extras = intent.getExtras();
            if (extras == null || (string = extras.getString("pay_result")) == null) {
                return;
            }
            bjm.d(TAG, "onActivityResult  result=" + string + ", errorMsg=" + extras.getString("error_msg") + ", extraMsg=" + extras.getString("extra_msg"));
            switch (ResultState.valueOf(string)) {
                case success:
                    a(ShopJsMethods.PURCHASING_SUCCESS, "");
                    if (!b.Xo()) {
                        b.bW(0L);
                        break;
                    }
                    break;
                case fail:
                    a(ShopJsMethods.OTHER_REASON, "支付失败");
                    break;
                case cancel:
                    a(ShopJsMethods.USER_CANCEL_BY_ONESELF, "");
                    break;
                case invalid:
                    a(ShopJsMethods.OTHER_REASON, "支付插件未安装");
                    break;
                case unknown:
                    a(ShopJsMethods.OTHER_REASON, "app进程异常");
                    break;
                default:
                    a(ShopJsMethods.OTHER_REASON, "未知错误");
                    break;
            }
        }
    }

    @Override // com.mimikko.mimikkoui.web_library.web.BaseWebViewActivity, com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        if (this.ceY != null) {
            this.ceY.aG(true);
        }
    }

    class a {
        private WeakReference<Context> cff;

        public a(Context context) {
            this.cff = new WeakReference<>(context);
        }

        @JavascriptInterface
        public String getToken() {
            bgl.d(WebShopActivity.TAG, "getToken");
            return b.getToken();
        }

        @JavascriptInterface
        public void invalidTokenFound() {
            bgl.d(WebShopActivity.TAG, "invalidTokenFound");
            WebShopActivity.this.runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.feature_store.ui.-$$Lambda$WebShopActivity$a$ll-qvUsSAosAp1jDO2n-5RXfi6c
                @Override // java.lang.Runnable
                public final void run() {
                    WebShopActivity.a.this.agE();
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void agE() {
            b.Xl();
            ErrorCode.n(WebShopActivity.this, ErrorCode.Error.AUTH.getCode());
            WebShopActivity.this.finish();
        }

        @JavascriptInterface
        public void playPreviewVideo(final String str) {
            bgl.d(WebShopActivity.TAG, "playPreviewVideo " + str);
            WebShopActivity.this.runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.feature_store.ui.-$$Lambda$WebShopActivity$a$AVtXDE2i_pZbYiBjSmfIDCZTt10
                @Override // java.lang.Runnable
                public final void run() {
                    WebShopActivity.a.this.fZ(str);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void fZ(String str) {
            com.jungle.mediaplayer.b.s(this.cff.get(), str);
        }

        @JavascriptInterface
        public void viewBannerLink(final String str) {
            bgl.d(WebShopActivity.TAG, "viewBannerLink " + str);
            WebShopActivity.this.runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.feature_store.ui.-$$Lambda$WebShopActivity$a$eeZx6fGQEHgJjTAKV44FZH4FkoI
                @Override // java.lang.Runnable
                public final void run() {
                    WebShopActivity.a.this.fY(str);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void fY(String str) {
            if (str == null) {
                bjm.e(WebShopActivity.TAG, "viewBannerLink: uuid == null");
            } else {
                atr.XL().eA("/store/commodityRecommendation").Q(axp.ceR, str).cn(this.cff.get());
            }
        }

        @JavascriptInterface
        public void buySubscription(final String str, final String str2, final int i) {
            bgl.d(WebShopActivity.TAG, "buySubscription " + str);
            WebShopActivity.this.runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.feature_store.ui.-$$Lambda$WebShopActivity$a$lfA6jm5lepnpRKdFPLJzDkKPubE
                @Override // java.lang.Runnable
                public final void run() {
                    WebShopActivity.a.this.c(str, str2, i);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void c(String str, String str2, int i) {
            if (!WebShopActivity.this.ceX && WebShopActivity.this.fX(str)) {
                Observable<d<com.mimikko.common.bean.c<n>>> a = WebShopActivity.this.ceZ.a(str2, PaymentMethods.valueOf(str).getChannel(), 1, i);
                bgl.d(WebShopActivity.TAG, "buySubscription " + a);
                com.mimikko.common.network.a.a(a, WebShopActivity.this.ceY, WebShopActivity.this.az(ActivityEvent.DESTROY));
            }
        }

        @JavascriptInterface
        public void buyCommodity(final String str, final String str2, final int i) {
            bgl.d(WebShopActivity.TAG, "buyCommodity " + str);
            WebShopActivity.this.runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.feature_store.ui.-$$Lambda$WebShopActivity$a$NeCiwpG3iY2lOeHI1FrXS8Ffcng
                @Override // java.lang.Runnable
                public final void run() {
                    WebShopActivity.a.this.b(str, str2, i);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void b(String str, String str2, int i) {
            if (WebShopActivity.this.ceX) {
                return;
            }
            if (str.equals(PaymentMethods.freeOfCharge.name()) || WebShopActivity.this.fX(str)) {
                Observable<d<com.mimikko.common.bean.c<n>>> b = WebShopActivity.this.ceZ.b(str2, PaymentMethods.valueOf(str).getChannel(), 1, i);
                bgl.d(WebShopActivity.TAG, "buyCommodityObservable " + b);
                com.mimikko.common.network.a.a(b, WebShopActivity.this.ceY, WebShopActivity.this.az(ActivityEvent.DESTROY));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean fX(String str) {
        boolean S = bgp.S(this, PaymentMethods.valueOf(str).getPkg());
        if (!S) {
            a(ShopJsMethods.APP_NOT_EXIST, str);
        }
        return S;
    }

    public void a(ShopJsMethods shopJsMethods, String str) {
        String format;
        switch (shopJsMethods) {
            case APP_NOT_EXIST:
                format = String.format("%snotifyElmOfUnavailablePaymentMethod('%s')", "javascript:shop.", str);
                break;
            case PROCESS_IS_RUNNING:
                format = String.format("%snotifyElmOfReceivedOrder()", "javascript:shop.");
                break;
            case PURCHASING_SUCCESS:
                format = String.format("%snotifyElmOfSuccessfulOrder()", "javascript:shop.");
                break;
            case USER_CANCEL_BY_ONESELF:
                format = String.format("%snotifyElmOfUserCancelledOrder()", "javascript:shop.");
                break;
            case NETWORK_ERROR:
                format = String.format("%snotifyElmOfNetworkError()", "javascript:shop.");
                break;
            case TIME_OUT:
                format = String.format("%snotifyElmOfTimedOutConnection()", "javascript:shop.");
                break;
            case OWNED_COMMODITY:
                format = String.format("%snotifyElmOfAlreadyOwnedItem()", "javascript:shop.");
                break;
            case OTHER_REASON:
                format = String.format("%snotifyElmOfFailedOrder('%s')", "javascript:shop.", str);
                break;
            default:
                format = String.format("%snotifyElmOfFailedOrder('%s')", "javascript:shop.", "未知错误");
                break;
        }
        iW(format);
    }
}
