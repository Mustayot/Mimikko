package com.mimikko.mimikkoui.feature_checkin.function.sign;

import android.annotation.SuppressLint;
import android.app.Dialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.net.Uri;
import android.support.design.widget.AppBarLayout;
import android.support.v4.content.ContextCompat;
import android.support.v4.widget.NestedScrollView;
import android.support.v7.widget.Toolbar;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.webkit.ValueCallback;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.ImageView;
import android.widget.TextView;
import com.dd.processbutton.iml.ActionProcessButton;
import com.mimikko.common.bean.ShareInfo;
import com.mimikko.mimikkoui.feature_checkin.beans.SignInformation;
import com.mimikko.mimikkoui.feature_checkin.function.sign.a;
import com.mimikko.mimikkoui.share_service.IResultCallback;
import com.mimikko.mimikkoui.share_service.IShareService;
import com.mimikko.mimikkoui.toolkit.widget.VectorCompatTextView;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.servant.utils.c;
import com.tencent.sonic.sdk.SonicSession;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.atp;
import def.atr;
import def.auu;
import def.awd;
import def.bfy;
import def.bfz;
import def.bgl;
import def.bgp;
import def.bgt;
import def.bgw;
import def.bha;
import def.bhj;
import def.bho;
import def.bhs;
import def.bht;
import def.bja;
import def.ff;
import io.reactivex.Observable;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Predicate;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@ff(path = "/checkin/sign")
/* loaded from: classes.dex */
public class SignActivity extends MvpActivity<b> implements a.b {
    private static final String TAG = "SignActivity";
    private static final String bXs = "https://static.mimikko.cn/billboards/billboards.html";
    private static final int bXt = 7123;
    private static final int bXu = 7124;
    private static final boolean bXv = true;
    private int bWC;
    private AppBarLayout bWz;
    private TextView bXA;
    private TextView bXB;
    private TextView bXC;
    private TextView bXD;
    private TextView bXE;
    private TextView bXF;
    private View bXG;
    private VectorCompatTextView bXH;
    private Dialog bXI;
    private boolean bXJ;
    private SimpleDateFormat bXw = new SimpleDateFormat("yyyyMMdd");
    private ActionProcessButton bXx;
    private Toolbar bXy;
    private TextView bXz;
    private Dialog mDialog;
    private NestedScrollView mScrollView;
    private WebView mWebView;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return auu.l.common_new_toolbar;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return auu.l.activity_sign;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        bhs.a(this.bXB, i);
        bhs.a(this.bXC, i);
        bhs.a(this.bXD, i);
        bhs.a(this.bXE, this.bXE.isEnabled() ? i : -3355444);
        this.bXz.setTextColor(i);
        this.bXF.setTextColor(i);
        this.bXH.setDrawableTint(i);
        this.mScrollView.setBackgroundResource(bja.auY().avd() ? auu.f.contentBackgroundWhite_custom : auu.f.contentBackgroundWhite);
        kc(i);
        ViewGroup.LayoutParams layoutParams = this.bXG.getLayoutParams();
        layoutParams.height = getResources().getDimensionPixelOffset(auu.g.item_line_space);
        this.bXG.setLayoutParams(layoutParams);
        acw();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.mWebView = (WebView) kf(auu.i.webView);
        this.mScrollView = (NestedScrollView) kf(auu.i.sign_scrollview);
        View kf = kf(auu.i.sign_linear);
        this.bXx = (ActionProcessButton) kf.findViewById(auu.i.button_sign);
        this.bXz = (TextView) kf.findViewById(auu.i.sign_rules);
        this.bWz = (AppBarLayout) kf(auu.i.appbar);
        this.bXy = (Toolbar) kf(auu.i.toolBar);
        this.bXH = (VectorCompatTextView) kf(auu.i.tv_sign_board_title);
        this.bXA = (TextView) kf(auu.i.continunousSignDays);
        this.bXB = (TextView) kf(auu.i.item_today_bangumi);
        this.bXC = (TextView) kf(auu.i.item_today_game);
        this.bXD = (TextView) kf(auu.i.item_today_retroactive);
        this.bXE = (TextView) kf(auu.i.item_checkin_card);
        this.bXF = (TextView) kf(auu.i.sign_records);
        this.bXG = kf(auu.i.header_bg);
        this.bXy.setPivotY(0.0f);
        getWindow().getDecorView().post(new Runnable() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$Urd36EcJykVS0XF07lTgnkyAs2Y
            @Override // java.lang.Runnable
            public final void run() {
                SignActivity.this.acc();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acc() {
        this.bXJ = true;
        awd.p(this);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.mWebView.setBackgroundColor(0);
        this.mWebView.getBackground().setAlpha(0);
        this.mWebView.setWebViewClient(new WebViewClient() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.SignActivity.1
            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView webView, String str) {
                return str != null && SignActivity.this.ft(str);
            }

            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView webView, String str) {
                super.onPageFinished(webView, str);
                SignActivity.this.acw();
            }
        });
        if (bgp.cSU) {
            WebView.setWebContentsDebuggingEnabled(true);
        }
        this.mWebView.getSettings().setJavaScriptEnabled(true);
        this.mWebView.loadUrl(bXs);
        ((b) this.cYO).acE();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.bWz.addOnOffsetChangedListener(new AppBarLayout.OnOffsetChangedListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$JnuUJ6XglD6zY6zzNC1miI9Zqmw
            @Override // android.support.design.widget.AppBarLayout.OnOffsetChangedListener, android.support.design.widget.AppBarLayout.BaseOnOffsetChangedListener
            public final void onOffsetChanged(AppBarLayout appBarLayout, int i) {
                SignActivity.this.a(appBarLayout, i);
            }
        });
        c(auu.h.ic_btn_share_20dp, new View.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$VWPAGK8mafhowS1I-pHA9uoBN44
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SignActivity.this.aU(view);
            }
        });
        e(auu.i.sign_rules, new View.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$eNmYDJy8S3MTDgHe6ZiClwCFJpY
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SignActivity.this.aT(view);
            }
        });
        a(this.bXB, new View.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$2FYrHfMaqkIQckuLCelL_sWjcPM
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SignActivity.this.aS(view);
            }
        });
        a(this.bXC, new View.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$WWlu5PnOV5QVh31aU8KWgL6ZsNI
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SignActivity.this.aR(view);
            }
        });
        e(auu.i.button_sign, new View.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$klL0499P4yFaihQyO0iJ1UK6Ja0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SignActivity.this.aQ(view);
            }
        });
        a(this.bXD, new View.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$jiLGP21f0RVwlD76U-PPa-X2aDk
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SignActivity.this.aP(view);
            }
        });
        a(this.bXE, new View.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$wutK6r0pJnSshRw7UmBj47lqCYI
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SignActivity.this.aO(view);
            }
        });
        a(this.bXF, new View.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$uyRzddPSnpjcw-RhCAqD3brMNko
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SignActivity.this.aN(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(AppBarLayout appBarLayout, int i) {
        this.bWC = i;
        this.bXy.setPivotX(this.bXy.getMeasuredWidth() * 0.5f);
        float f = -i;
        this.bXy.setTranslationY(f);
        float measuredHeight = (f * 1.0f) / this.bXy.getMeasuredHeight();
        this.bXy.setAlpha(bha.b(1.0f - measuredHeight, 0.0f, 1.0f));
        float f2 = 1.0f - (measuredHeight * 0.1f);
        this.bXy.setScaleX(f2);
        this.bXy.setScaleY(f2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(View view) {
        ((b) this.cYO).acH();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aT(View view) {
        acA();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aS(View view) {
        ((b) this.cYO).acI();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aR(View view) {
        ((b) this.cYO).acJ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aQ(View view) {
        ((b) this.cYO).acG();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aP(View view) {
        atr.XL().eA("/checkin/reSign").cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aO(View view) {
        ((b) this.cYO).acK();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aN(View view) {
        atr.XL().eA("/checkin/record").cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void acw() {
        int color = ContextCompat.getColor(this, bja.auY().avd() ? auu.f.textColorGrayDarkX_custom : auu.f.textColorGrayDarkX);
        String str = "javascript:(function() { document.body.style.color='" + ("rgba(" + Color.red(color) + "," + Color.green(color) + "," + Color.blue(color) + "," + (Color.alpha(color) / 255.0f) + ")") + "'})()";
        if (this.mWebView != null) {
            this.mWebView.evaluateJavascript(str, new ValueCallback() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$PrkbqhfiuZ3Ac1YkAGr-TnpyKd8
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    SignActivity.fw((String) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void fw(String str) {
        bgl.d(TAG, "onReceiveValue: " + str);
    }

    protected boolean ft(String str) {
        bgl.d(TAG, "interceptUrlLoading url=" + str);
        if (str.startsWith(SonicSession.OFFLINE_MODE_HTTP) || str.startsWith(com.alipay.sdk.cons.b.a)) {
            try {
                Intent intent = new Intent();
                intent.setAction("android.intent.action.VIEW");
                intent.setData(Uri.parse(str));
                intent.addFlags(CommonNetImpl.FLAG_AUTH);
                startActivity(intent);
                return true;
            } catch (Exception unused) {
                bgl.e(TAG, "can not open url=SignActivity");
                return false;
            }
        }
        if (!str.startsWith(c.djU)) {
            return false;
        }
        atr.XL().s(Uri.parse(str)).cn(this);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: acx, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.b
    public void cQ(boolean z) {
        if (this.bXJ) {
            this.bXx.post(new Runnable() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$AQN8igvhiXAqp7nOREhlHfnEcsE
                @Override // java.lang.Runnable
                public final void run() {
                    SignActivity.this.acD();
                }
            });
            if (z) {
                awd.a(this, (com.mimikko.mimikkoui.task.ui.b) null, this.bWC != 0);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acD() {
        if (isDestroyed()) {
            return;
        }
        awd.q(this);
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.b
    public void fu(String str) {
        ((TextView) kf(auu.i.sign_date)).setText(str);
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.b
    public void cR(boolean z) {
        this.bXx.setEnabled(z);
        this.bXx.setProgress(z ? 1 : 0);
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.b
    public void cS(boolean z) {
        this.bXx.setEnabled(!z);
        this.bXx.setProgress(0);
        this.bXx.setNormalText(getString(z ? auu.m.servant_signed : auu.m.servant_sign));
        if (this.bXx.getBackground() != null) {
            if (z) {
                this.bXx.getBackground().setColorFilter(-3355444, PorterDuff.Mode.SRC_ATOP);
            } else {
                kc(bja.auY().getSkinThemeColor());
            }
        }
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.b
    public void kb(int i) {
        this.bXA.setText(bho.B(getResources().getString(auu.m.sign_continues_checkin, Integer.valueOf(i)), bja.auY().getSkinThemeColor()));
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.b
    public void cT(boolean z) {
        this.bXE.setEnabled(z);
        bhs.a(this.bXE, z ? bja.auY().getSkinThemeColor() : -3355444);
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.b
    public void a(SignInformation signInformation, final boolean z) {
        if (acB() && isDestroyed()) {
            return;
        }
        final View inflate = LayoutInflater.from(this).inflate(auu.l.dialog_sign_share, (ViewGroup) null, false);
        final TextView textView = (TextView) inflate.findViewById(auu.i.reward);
        ImageView imageView = (ImageView) inflate.findViewById(auu.i.cover);
        TextView textView2 = (TextView) inflate.findViewById(auu.i.tips);
        TextView textView3 = (TextView) inflate.findViewById(auu.i.label);
        textView2.setText(signInformation.getDescription());
        textView3.setText(signInformation.getName());
        if (!z) {
            textView.setVisibility(8);
        }
        textView.setText(getResources().getString(auu.m.sign_get_experiences, Integer.valueOf(signInformation.getReward()), Integer.valueOf(signInformation.getCoins()), Integer.valueOf(signInformation.getExp())));
        String pictureUrl = signInformation.getPictureUrl();
        if (pictureUrl != null) {
            com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().a(this, pictureUrl.replace("\\\\", atp.bKk), imageView);
        }
        this.mDialog = new bfz.a(this).nM(z ? auu.m.sign_success : auu.m.sign_today_checkin_card).bW(inflate).nQ(bgt.dip2px(this, 350.0f)).b(auu.m.sign_i_know, (DialogInterface.OnClickListener) null).a(auu.m.app_share, new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$gDo7fwoAmxJv_noRPyKoW-0qZE8
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SignActivity.this.a(z, textView, inflate, dialogInterface, i);
            }
        }).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$A3hon6Pvdk9W6E2oIQCnGYHRWCg
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                SignActivity.this.a(z, dialogInterface);
            }
        }).atN();
        if (z || this.mDialog.getWindow() == null) {
            return;
        }
        this.mDialog.getWindow().getDecorView().post(new Runnable() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$kfd9Rj_TLW__IA3SABy_SZa5cvc
            @Override // java.lang.Runnable
            public final void run() {
                SignActivity.this.acC();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(boolean z, TextView textView, View view, DialogInterface dialogInterface, int i) {
        a(view, "signedcard_" + getDate(), new int[]{auu.h.ui_share_sign}, new Rect(5, z ? (-bgt.g(this, textView.getHeight())) - 4 : -4, 5, 30), 100);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(boolean z, DialogInterface dialogInterface) {
        if (z) {
            awd.a(this, (com.mimikko.mimikkoui.task.ui.b) null, this.bWC != 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acC() {
        if (isDestroyed() || this.mDialog == null || !this.mDialog.isShowing()) {
            return;
        }
        awd.a(this, this.mDialog);
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.b
    public void a(ShareInfo shareInfo) {
        atr.XL().eA("/share/main").c("shareInfo", shareInfo).Q("message", getString(auu.m.share_reward_tip)).o(this, 7123);
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.b
    public void ak(List<CharSequence> list) {
        b(list, false);
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.b
    public void al(List<CharSequence> list) {
        b(list, true);
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.b
    public void acy() {
        if (this.bXI != null) {
            this.bXI.dismiss();
            this.bXI = null;
        }
    }

    @Override // com.mimikko.mimikkoui.feature_checkin.function.sign.a.b
    public void acz() {
        acy();
        this.bXI = bfy.fU(this);
    }

    /* JADX WARN: Removed duplicated region for block: B:14:0x0049  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x006e  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x0089  */
    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected void onActivityResult(int i, int i2, Intent intent) {
        char c;
        super.onActivityResult(i, i2, intent);
        if (i == 7123 && intent != null) {
            String stringExtra = intent.getStringExtra("status");
            int hashCode = stringExtra.hashCode();
            if (hashCode == -1367724422) {
                if (stringExtra.equals(CommonNetImpl.CANCEL)) {
                    c = 2;
                    switch (c) {
                    }
                }
                c = 65535;
                switch (c) {
                }
            } else if (hashCode != -934426595) {
                if (hashCode == 96784904 && stringExtra.equals("error")) {
                    c = 1;
                    switch (c) {
                        case 0:
                            ((b) this.cYO).acL();
                            break;
                        case 1:
                            bht.ad(this, "分享失败" + intent.getStringExtra("error_msg"));
                            break;
                        case 2:
                            String stringExtra2 = intent.getStringExtra("share_media");
                            if ("QQ".equalsIgnoreCase(stringExtra2) || "QZONE".equalsIgnoreCase(stringExtra2)) {
                                ((b) this.cYO).acL();
                                break;
                            } else {
                                bht.c(this, "分享取消了");
                                break;
                            }
                            break;
                    }
                }
                c = 65535;
                switch (c) {
                }
            } else {
                if (stringExtra.equals("result")) {
                    c = 0;
                    switch (c) {
                    }
                }
                c = 65535;
                switch (c) {
                }
            }
        }
        if (i == bXu) {
            awd.c(this, this.bWC != 0);
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (com.mimikko.mimikkoui.task.b.asG().fJ(this)) {
            return;
        }
        super.onBackPressed();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        if (this.mWebView != null) {
            ViewParent parent = this.mWebView.getParent();
            if (parent != null) {
                ((ViewGroup) parent).removeView(this.mWebView);
            }
            this.mWebView.stopLoading();
            this.mWebView.getSettings().setJavaScriptEnabled(false);
            this.mWebView.clearHistory();
            this.mWebView.clearView();
            this.mWebView.removeAllViews();
            this.mWebView.destroy();
            this.mWebView = null;
        }
        acy();
        dismissDialog();
        super.onDestroy();
    }

    private void b(List<CharSequence> list, final boolean z) {
        if (acB()) {
            return;
        }
        this.mDialog = new bfz.a(this).nM(z ? auu.m.sign_month_games : auu.m.sign_today_dramas_short).a(list, (DialogInterface.OnClickListener) null).b(auu.m.cancel, (DialogInterface.OnClickListener) null).nQ(bgt.dip2px(getContext(), 350.0f)).a(auu.m.app_share, new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$n3-7HOZHrMEmYSFsQjFxlqgZV1M
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SignActivity.this.a(z, dialogInterface, i);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(boolean z, DialogInterface dialogInterface, int i) {
        a(((bfz) dialogInterface).getListView(), z ? "game_" : com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.cuZ, z ? new int[]{auu.h.ui_share_game_1, auu.h.ui_share_game_2, auu.h.ui_share_game_3} : new int[]{auu.h.ui_share_bangumi_1, auu.h.ui_share_bangumi_2, auu.h.ui_share_bangumi_3}, new Rect(0, 50, 0, 60), 300);
    }

    private void acA() {
        dismissDialog();
        this.mDialog = new bfz.a(this).nM(auu.m.sign_rules).nS(auu.l.dialog_rule).a(getResources().getString(auu.m.sign_i_know), (DialogInterface.OnClickListener) null).atN();
    }

    @SuppressLint({"CheckResult"})
    private void a(final View view, final String str, final int[] iArr, final Rect rect, final int i) {
        Observable.just("").compose(new com.tbruyelle.rxpermissions2.b(this).o("android.permission.WRITE_EXTERNAL_STORAGE")).filter(new Predicate() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$Zv_ViqlE2H1_qCHxk2v5FAzU3Ds
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean booleanValue;
                booleanValue = ((Boolean) obj).booleanValue();
                return booleanValue;
            }
        }).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$mnAotehDTHJWTL1IM0xie9LW8Nc
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                SignActivity.this.a(view, rect, i, str, iArr, (Boolean) obj);
            }
        }, new Consumer() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                ((Throwable) obj).printStackTrace();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(View view, Rect rect, int i, String str, int[] iArr, Boolean bool) throws Exception {
        view.buildDrawingCache();
        a(view.getDrawingCache(), rect, i, str + getDate(), iArr);
    }

    private void a(Bitmap bitmap, Rect rect, int i, String str, int[] iArr) {
        IShareService iShareService = (IShareService) bhj.ac(IShareService.class);
        if (iShareService == null) {
            Log.d("generateShareImage", "can't find the mService");
        } else {
            iShareService.generateShareImage(this, Bitmap.createBitmap(bitmap), rect, i, str, iArr, new IResultCallback() { // from class: com.mimikko.mimikkoui.feature_checkin.function.sign.-$$Lambda$SignActivity$AD1Ju_FkBBYUefvs7xIGU5hf9CM
                @Override // com.mimikko.mimikkoui.share_service.IResultCallback
                public final void onResult(String str2) {
                    SignActivity.this.fv(str2);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void fv(String str) {
        bgw.Y(this, str);
        atr.XL().eA("/share/main").Q("imagePath", str).o(this, bXu);
    }

    private void kc(int i) {
        if (bja.auY().avd()) {
            this.bXx.getBackground().setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
        } else {
            this.bXx.getBackground().clearColorFilter();
        }
    }

    private boolean acB() {
        if (this.mDialog != null) {
            return this.mDialog.isShowing();
        }
        return false;
    }

    private void dismissDialog() {
        if (this.mDialog != null) {
            this.mDialog.dismiss();
            this.mDialog = null;
        }
    }

    private String getDate() {
        return this.bXw.format(new Date());
    }
}
