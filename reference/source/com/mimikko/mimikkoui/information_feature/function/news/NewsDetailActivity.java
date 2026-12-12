package com.mimikko.mimikkoui.information_feature.function.news;

import android.content.Intent;
import android.text.TextUtils;
import android.view.View;
import android.webkit.JavascriptInterface;
import com.mimikko.mimikkoui.information_feature.c;
import com.mimikko.mimikkoui.information_feature.d;
import com.mimikko.mimikkoui.web_library.web.BaseWebViewActivity;
import def.atr;
import def.bjm;
import def.bzf;
import def.bzs;
import def.cka;
import def.ckb;
import def.ff;
import java.lang.ref.WeakReference;
import kotlin.s;

/* compiled from: NewsDetailActivity.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u0007\b\u0007\u0018\u0000 \u00102\u00020\u00012\u00020\u0002:\u0002\u0010\u0011B\u0005¢\u0006\u0002\u0010\u0003J\b\u0010\n\u001a\u00020\u000bH\u0016J\u0012\u0010\f\u001a\u00020\u000b2\b\u0010\r\u001a\u0004\u0018\u00010\u0005H\u0016J\u000e\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u0005R\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0006\u0010\u0007\"\u0004\b\b\u0010\t¨\u0006\u0012"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;", "Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;", "Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$ValueCallbackListener;", "()V", "newsId", "", "getNewsId", "()Ljava/lang/String;", "setNewsId", "(Ljava/lang/String;)V", "onInitView", "", "onResult", "answer", "shareNewsDetail", "jsonShareInfo", "Companion", "JsMethod", "information_feature_release"}, k = 1)
@ff(path = "/information/detail")
/* loaded from: classes2.dex */
public final class NewsDetailActivity extends BaseWebViewActivity implements BaseWebViewActivity.c {

    @cka
    public static final String TAG = "NewsDetail";
    public static final a ciW = new a(null);

    @ckb
    private String newsId;

    @ckb
    public final String getNewsId() {
        return this.newsId;
    }

    public final void setNewsId(@ckb String str) {
        this.newsId = str;
    }

    /* compiled from: NewsDetailActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0005"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$Companion;", "", "()V", "TAG", "", "information_feature_release"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }
    }

    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity
    public void abY() {
        atr.XL().inject(this);
        super.abY();
        eP(true);
        c(c.h.ic_btn_share_20dp, new c());
        Intent intent = getIntent();
        this.newsId = intent != null ? intent.getStringExtra(com.mimikko.mimikkoui.information_feature.b.chO) : null;
        if (TextUtils.isEmpty(this.newsId)) {
            finish();
            return;
        }
        aW(new b(this));
        a(this);
        bjm.d(TAG, "newsId=" + this.newsId);
        d dVar = d.chQ;
        String str = this.newsId;
        if (str == null) {
            bzs.aPe();
        }
        loadUrl(dVar.j(str, false));
    }

    /* compiled from: NewsDetailActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n¢\u0006\u0002\b\u0005"}, aMD = {"<anonymous>", "", "it", "Landroid/view/View;", "kotlin.jvm.PlatformType", "onClick"}, k = 3)
    static final class c implements View.OnClickListener {
        c() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            NewsDetailActivity.this.iW("share()");
        }
    }

    @Override // com.mimikko.mimikkoui.web_library.web.BaseWebViewActivity.c
    public void onResult(@ckb String str) {
        log("NewsDetail share jsonShareInfo=" + str);
        if (str != null) {
            gl(str);
        }
    }

    public final void gl(@cka String str) {
        bzs.j(str, "jsonShareInfo");
        d.chQ.d(str, this);
    }

    /* compiled from: NewsDetailActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0018\u00002\u00020\u0001B\u000f\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004B\u0005¢\u0006\u0002\u0010\u0005J\u0012\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0007R\"\u0010\u0006\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0007X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\b\u0010\t\"\u0004\b\n\u0010\u000b¨\u0006\u0010"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$JsMethod;", "", "activity", "Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;", "(Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;)V", "()V", "mActivity", "Ljava/lang/ref/WeakReference;", "getMActivity", "()Ljava/lang/ref/WeakReference;", "setMActivity", "(Ljava/lang/ref/WeakReference;)V", "share", "", "jsonShareInfo", "", "information_feature_release"}, k = 1)
    public static final class b {

        @ckb
        private WeakReference<NewsDetailActivity> bRY;

        public b() {
        }

        public final void a(@ckb WeakReference<NewsDetailActivity> weakReference) {
            this.bRY = weakReference;
        }

        @ckb
        public final WeakReference<NewsDetailActivity> ahm() {
            return this.bRY;
        }

        /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
        public b(@cka NewsDetailActivity newsDetailActivity) {
            this();
            bzs.j(newsDetailActivity, "activity");
            this.bRY = new WeakReference<>(newsDetailActivity);
        }

        @JavascriptInterface
        public final void share(@ckb String str) {
            WeakReference<NewsDetailActivity> weakReference = this.bRY;
            if ((weakReference != null ? weakReference.get() : null) == null || str == null) {
            }
        }
    }
}
