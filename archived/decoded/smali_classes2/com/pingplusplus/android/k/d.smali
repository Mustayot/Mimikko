.class public Lcom/pingplusplus/android/k/d;
.super Lcom/pingplusplus/android/g;
.source ""


# instance fields
.field private n:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pingplusplus/android/g;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic a(Lcom/pingplusplus/android/k/d;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/k/d;->n:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(Lcom/pingplusplus/android/k/d;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/pingplusplus/android/g;->j:Z

    return p1
.end method

.method static synthetic b(Lcom/pingplusplus/android/k/d;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/pingplusplus/android/g;->h:Z

    return p0
.end method

.method static synthetic b(Lcom/pingplusplus/android/k/d;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/pingplusplus/android/g;->j:Z

    return p1
.end method

.method static synthetic c(Lcom/pingplusplus/android/k/d;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic d(Lcom/pingplusplus/android/k/d;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic e(Lcom/pingplusplus/android/k/d;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic f(Lcom/pingplusplus/android/k/d;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic g(Lcom/pingplusplus/android/k/d;)Landroid/widget/ProgressBar;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->e:Landroid/widget/ProgressBar;

    return-object p0
.end method


# virtual methods
.method protected a()V
    .locals 2

    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    new-instance v1, Lcom/pingplusplus/android/k/d$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v1, p0, v0}, Lcom/pingplusplus/android/k/d$a;-><init>(Lcom/pingplusplus/android/k/d;Lcom/pingplusplus/android/WebViewEx;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    return-void
.end method

.method protected a(Lorg/json/JSONObject;)V
    .locals 6

    const-string v0, "extra"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "result_url"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/pingplusplus/android/k/d;->n:Ljava/lang/String;

    const-string v0, "credential"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "yeepay_wap"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PaymentActivity start yeepay_wap credential : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    const-string p1, "merchantaccount"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "encryptkey"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-static {v2, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    const-string v3, "data"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-static {v3, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    goto :goto_0

    :catch_1
    move-exception v3

    move-object v2, v1

    :goto_0
    invoke-virtual {v3}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    move-object v3, v1

    :goto_1
    const-string v4, "mode"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "live"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "https://ok.yeepay.com/paymobile/api/pay/request?merchantaccount=%s&encryptkey=%s&data=%s"

    goto :goto_2

    :cond_0
    const-string v0, "http://mobiletest.yeepay.com/paymobile/api/pay/request?merchantaccount=%s&encryptkey=%s&data=%s"

    :goto_2
    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 p1, 0x1

    aput-object v2, v4, p1

    const/4 p1, 0x2

    aput-object v3, v4, p1

    invoke-static {v0, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lcom/pingplusplus/android/g;->a(Ljava/lang/String;[B)V

    return-void
.end method
