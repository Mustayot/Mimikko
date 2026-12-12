.class public Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;
.super Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;
.source "BaseWebViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$a;,
        Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$b;,
        Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$c;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BaseWebViewActivity"


# instance fields
.field private dbP:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$c;

.field private dbQ:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;-><init>()V

    const/4 v0, 0x1

    .line 38
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->dbQ:Z

    return-void
.end method

.method private awB()V
    .locals 7

    .line 193
    invoke-static {}, Ldef/bgp;->afV()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 194
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->copyBackForwardList()Landroid/webkit/WebBackForwardList;

    move-result-object v0

    .line 195
    invoke-virtual {v0}, Landroid/webkit/WebBackForwardList;->getCurrentIndex()I

    move-result v1

    const/4 v2, 0x0

    .line 196
    :goto_0
    invoke-virtual {v0}, Landroid/webkit/WebBackForwardList;->getSize()I

    move-result v3

    if-ge v2, v3, :cond_0

    if-gt v2, v1, :cond_0

    .line 197
    invoke-virtual {v0, v2}, Landroid/webkit/WebBackForwardList;->getItemAtIndex(I)Landroid/webkit/WebHistoryItem;

    move-result-object v3

    .line 198
    invoke-virtual {v3}, Landroid/webkit/WebHistoryItem;->getUrl()Ljava/lang/String;

    move-result-object v3

    const-string v4, "BaseWebViewActivity"

    .line 199
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " The URl at index : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "  is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private synthetic iX(Ljava/lang/String;)V
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic iY(Ljava/lang/String;)V
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$BaseWebViewActivity$LxZ0MOQPAozeNhorkotHbf_K0Ck;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$BaseWebViewActivity$LxZ0MOQPAozeNhorkotHbf_K0Ck;-><init>(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;)V

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private synthetic iZ(Ljava/lang/String;)V
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->dbP:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$c;

    if-eqz v0, :cond_0

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->dbP:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$c;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$c;->onResult(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$LxZ0MOQPAozeNhorkotHbf_K0Ck(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->iZ(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$RyvEdKYy-MprXuZERYEzBU0jVZ0(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->iY(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$w4j3jxL7sYplZ1oWQ8Revs7AOv4(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->iX(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public I(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 188
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$c;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->dbP:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$c;

    return-void
.end method

.method public aW(Ljava/lang/Object;)V
    .locals 1

    const-string v0, "android"

    .line 85
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->c(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method protected avu()V
    .locals 4

    .line 42
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, -0x3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setFormat(I)V

    .line 44
    :try_start_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x1000000

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "BaseWebViewActivity"

    .line 49
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setFlags "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    :goto_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->avu()V

    return-void
.end method

.method public awA()V
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    const v1, 0x106000d

    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method protected awC()Z
    .locals 5

    .line 231
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getHitTestResult()Landroid/webkit/WebView$HitTestResult;

    move-result-object v0

    .line 232
    invoke-virtual {v0}, Landroid/webkit/WebView$HitTestResult;->getExtra()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BaseWebViewActivity"

    .line 233
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "showSaveImageTip url=${hitTestResult.extra}"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v1, :cond_0

    .line 234
    invoke-virtual {v0}, Landroid/webkit/WebView$HitTestResult;->getType()I

    move-result v2

    const/4 v3, 0x5

    if-eq v2, v3, :cond_1

    .line 235
    :cond_0
    invoke-virtual {v0}, Landroid/webkit/WebView$HitTestResult;->getType()I

    move-result v0

    const/16 v2, 0x8

    if-ne v0, v2, :cond_2

    .line 236
    :cond_1
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->iR(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method protected awv()Ljava/lang/String;
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected awy()V
    .locals 5

    .line 244
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getScrollY()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 247
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    const-string v1, "scrollY"

    const/4 v2, 0x2

    new-array v2, v2, [I

    iget-object v3, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->getScrollY()I

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    const/4 v3, 0x1

    aput v4, v2, v3

    invoke-static {v0, v1, v2}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    .line 248
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public awz()V
    .locals 1

    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->dbQ:Z

    return-void
.end method

.method protected b(Landroid/webkit/WebView;)V
    .locals 3

    .line 61
    new-instance v0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$b;-><init>(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$1;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 62
    new-instance v0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$a;

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$a;-><init>(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$1;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 63
    sget-boolean v0, Ldef/bgp;->cSU:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 64
    invoke-static {v0}, Landroid/webkit/WebView;->setWebContentsDebuggingEnabled(Z)V

    .line 65
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BaseWebViewActivity"

    .line 66
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " useragent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    :cond_0
    invoke-static {p0}, Landroid/webkit/CookieSyncManager;->createInstance(Landroid/content/Context;)Landroid/webkit/CookieSyncManager;

    .line 72
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/CookieSyncManager;->sync()V

    return-void
.end method

.method public c(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "JavascriptInterface"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method protected canGoBack()Z
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected e(Landroid/webkit/WebView;)V
    .locals 3

    .line 97
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 98
    invoke-virtual {p1}, Landroid/webkit/WebView;->requestFocusFromTouch()Z

    const/4 v1, 0x1

    .line 99
    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->setInitialScale(I)V

    .line 100
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 102
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 103
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    const/16 p1, 0x12

    .line 104
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setDefaultFontSize(I)V

    const/4 p1, 0x0

    .line 106
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 107
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 110
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 112
    sget-object v2, Landroid/webkit/WebSettings$LayoutAlgorithm;->SINGLE_COLUMN:Landroid/webkit/WebSettings$LayoutAlgorithm;

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setLayoutAlgorithm(Landroid/webkit/WebSettings$LayoutAlgorithm;)V

    .line 113
    invoke-virtual {v0}, Landroid/webkit/WebSettings;->supportMultipleWindows()Z

    const/4 v2, -0x1

    .line 114
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 115
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 116
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setNeedInitialFocus(Z)V

    .line 117
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 118
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    const-string v2, "utf-8"

    .line 119
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDefaultTextEncodingName(Ljava/lang/String;)V

    .line 120
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 129
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_0

    .line 130
    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    :cond_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 56
    sget v0, Lcom/mimikko/mimikkoui/web_library/b$l;->activity_base_webview:I

    return v0
.end method

.method protected goBack()V
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 149
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    :cond_0
    return-void
.end method

.method public iW(Ljava/lang/String;)V
    .locals 2

    .line 161
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    .line 162
    new-instance v0, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$BaseWebViewActivity$RyvEdKYy-MprXuZERYEzBU0jVZ0;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$BaseWebViewActivity$RyvEdKYy-MprXuZERYEzBU0jVZ0;-><init>(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 168
    :cond_0
    new-instance v0, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$BaseWebViewActivity$w4j3jxL7sYplZ1oWQ8Revs7AOv4;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$BaseWebViewActivity$w4j3jxL7sYplZ1oWQ8Revs7AOv4;-><init>(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method protected loadUrl(Ljava/lang/String;)V
    .locals 3

    .line 211
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->loadUrl(Ljava/lang/String;)V

    const-string v0, "BaseWebViewActivity"

    .line 212
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " load url is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 156
    invoke-super {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->onBackPressed()V

    .line 157
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->awB()V

    return-void
.end method

.method protected onDestroy()V
    .locals 7

    .line 218
    invoke-super {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->onDestroy()V

    .line 219
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 220
    iget-object v1, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    const/4 v2, 0x0

    const-string v3, ""

    const-string v4, "text/html"

    const-string v5, "utf-8"

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 223
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 224
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 226
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    :cond_1
    return-void
.end method

.method public os(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 181
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 182
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method public setMediaPlaybackRequiresUserGesture(Z)V
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 137
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    :cond_0
    return-void
.end method
