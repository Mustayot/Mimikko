.class public Lcom/pingplusplus/android/g;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/pingplusplus/android/g$c;,
        Lcom/pingplusplus/android/g$d;
    }
.end annotation


# instance fields
.field protected a:Lcom/pingplusplus/android/WebViewEx;

.field protected b:Lcom/pingplusplus/android/PaymentActivity;

.field protected c:Ljava/lang/String;

.field protected d:Landroid/widget/ImageView;

.field protected e:Landroid/widget/ProgressBar;

.field protected f:Landroid/widget/FrameLayout;

.field private g:Landroid/view/View;

.field protected h:Z

.field private i:Z

.field protected j:Z

.field protected k:Z

.field public l:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field public m:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iget-boolean v0, v0, Lcom/pingplusplus/android/PingppObject;->ignoreResultUrl:Z

    iput-boolean v0, p0, Lcom/pingplusplus/android/g;->h:Z

    invoke-static {}, Lcom/pingplusplus/android/PingppObject;->getInstance()Lcom/pingplusplus/android/PingppObject;

    move-result-object v0

    iget-boolean v0, v0, Lcom/pingplusplus/android/PingppObject;->ignoreTitleBar:Z

    iput-boolean v0, p0, Lcom/pingplusplus/android/g;->i:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/pingplusplus/android/g;->k:Z

    new-instance v0, Lcom/pingplusplus/android/WebViewEx;

    invoke-direct {v0, p1}, Lcom/pingplusplus/android/WebViewEx;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    move-object v0, p1

    check-cast v0, Lcom/pingplusplus/android/PaymentActivity;

    iput-object v0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "activity_pingpp_payment"

    const-string v3, "layout"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    :try_start_0
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/pingplusplus/android/g;->g:Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pingpp_webView"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/pingplusplus/android/g;->g:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/pingplusplus/android/WebViewEx;

    iput-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pingpp_progressbar"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/pingplusplus/android/g;->g:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/pingplusplus/android/g;->e:Landroid/widget/ProgressBar;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pingpp_title"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/pingplusplus/android/g;->g:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/pingplusplus/android/g;->f:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "pingpp_back"

    const-string v2, "id"

    invoke-virtual {v0, v1, v2, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/pingplusplus/android/g;->g:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/pingplusplus/android/g;->d:Landroid/widget/ImageView;

    iget-object p1, p0, Lcom/pingplusplus/android/g;->d:Landroid/widget/ImageView;

    new-instance v0, Lcom/pingplusplus/android/g$a;

    invoke-direct {v0, p0}, Lcom/pingplusplus/android/g$a;-><init>(Lcom/pingplusplus/android/g;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/pingplusplus/android/g;->d()V

    invoke-virtual {p0}, Lcom/pingplusplus/android/g;->c()V

    invoke-virtual {p0}, Lcom/pingplusplus/android/g;->a()V

    :try_start_1
    invoke-virtual {p0, p2}, Lcom/pingplusplus/android/g;->a(Lorg/json/JSONObject;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p2, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "fail"

    const-string v1, "invalid_credential"

    invoke-virtual {p2, v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-void

    :catch_1
    const-string p1, "PING++"

    const-string p2, "\u8bf7\u5bfc\u5165 activity_pingpp_payment.xml \u6587\u4ef6"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string p2, "fail"

    invoke-virtual {p1, p2}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    return-void
.end method

.method private d()V
    .locals 5

    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSavePassword(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSaveFormData(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    const-string v2, "PingppAndroidSDK"

    aput-object v2, v3, v1

    const-string v1, "2.2.6"

    const/4 v2, 0x2

    aput-object v1, v3, v2

    const-string v1, "%s; %s/%s"

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    new-instance v1, Lcom/pingplusplus/android/g$d;

    iget-object v2, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    invoke-direct {v1, p0, v2}, Lcom/pingplusplus/android/g$d;-><init>(Lcom/pingplusplus/android/g;Landroid/content/Context;)V

    const-string v2, "PingppAndroidSDK"

    invoke-virtual {v0, v1, v2}, Lcom/pingplusplus/android/WebViewEx;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    new-instance v1, Lcom/pingplusplus/android/g$d;

    iget-object v2, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    invoke-direct {v1, p0, v2}, Lcom/pingplusplus/android/g$d;-><init>(Lcom/pingplusplus/android/g;Landroid/content/Context;)V

    const-string v2, "PingppSDK"

    invoke-virtual {v0, v1, v2}, Lcom/pingplusplus/android/WebViewEx;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    new-instance v1, Lcom/pingplusplus/android/g$c;

    invoke-direct {v1, p0}, Lcom/pingplusplus/android/g$c;-><init>(Lcom/pingplusplus/android/g;)V

    const-string v2, "local_obj"

    invoke-virtual {v0, v1, v2}, Lcom/pingplusplus/android/WebViewEx;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    const-string v1, "accessibility"

    invoke-virtual {v0, v1}, Lcom/pingplusplus/android/WebViewEx;->removeJavascriptInterface(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    const-string v1, "searchBoxJavaBridge_"

    invoke-virtual {v0, v1}, Lcom/pingplusplus/android/WebViewEx;->removeJavascriptInterface(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    const-string v1, "accessibilityTraversal"

    invoke-virtual {v0, v1}, Lcom/pingplusplus/android/WebViewEx;->removeJavascriptInterface(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Z)Lcom/pingplusplus/android/g;
    .locals 1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/pingplusplus/android/g;->d:Landroid/widget/ImageView;

    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    :cond_0
    iget-object p1, p0, Lcom/pingplusplus/android/g;->d:Landroid/widget/ImageView;

    const/4 v0, 0x0

    goto :goto_0

    :goto_1
    return-object p0
.end method

.method protected a()V
    .locals 2

    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    new-instance v1, Lcom/pingplusplus/android/g$b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v1, p0, v0}, Lcom/pingplusplus/android/g$b;-><init>(Lcom/pingplusplus/android/g;Lcom/pingplusplus/android/WebViewEx;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    return-void
.end method

.method protected a(Ljava/lang/String;)V
    .locals 2

    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public a(Ljava/lang/String;[B)V
    .locals 2

    iget-object v0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    iget-object v1, p0, Lcom/pingplusplus/android/g;->g:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    invoke-virtual {p2, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebView;->postUrl(Ljava/lang/String;[B)V

    :goto_0
    return-void
.end method

.method protected a(Lorg/json/JSONObject;)V
    .locals 6

    const-string v0, "channel"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "order_id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6a21\u62df\u652f\u4ed8\u9875\u9762: \u652f\u4ed8\u6e20\u9053 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-eqz v2, :cond_0

    new-array v1, v5, [Ljava/lang/Object;

    aput-object p1, v1, v4

    aput-object v0, v1, v3

    const-string p1, "https://sissi.pingxx.com/mock.php?ch_id=%s&channel=%s"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v4

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    const-string p1, "https://sissi.pingxx.com/mock.php?ch_id=%s&channel=%s&or_id=%s"

    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {p1}, Lcom/pingplusplus/android/PingppLog;->a(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/g;->a(Ljava/lang/String;[B)V

    return-void
.end method

.method public b()V
    .locals 2

    iget-boolean v0, p0, Lcom/pingplusplus/android/g;->k:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/pingplusplus/android/g;->j:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    iget-object v1, v0, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public c()V
    .locals 2

    iget-boolean v0, p0, Lcom/pingplusplus/android/g;->i:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/pingplusplus/android/g;->f:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method
