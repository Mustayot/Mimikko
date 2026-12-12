.class public Lcom/pingplusplus/android/k/c;
.super Lcom/pingplusplus/android/g;
.source ""


# instance fields
.field private n:Ljava/lang/String;

.field private o:Ljava/lang/String;

.field private p:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pingplusplus/android/g;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;)V

    const-string p1, "https://h5pay.jd.com/jdpay/payResult?"

    iput-object p1, p0, Lcom/pingplusplus/android/k/c;->o:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/pingplusplus/android/k/c;Lcom/pingplusplus/android/WebViewEx;)Lcom/pingplusplus/android/WebViewEx;
    .locals 0

    iput-object p1, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    return-object p1
.end method

.method static synthetic a(Lcom/pingplusplus/android/k/c;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/k/c;->n:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(Lcom/pingplusplus/android/k/c;Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/pingplusplus/android/g;->a(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/pingplusplus/android/k/c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/pingplusplus/android/g;->k:Z

    return p1
.end method

.method static synthetic b(Lcom/pingplusplus/android/k/c;Lcom/pingplusplus/android/WebViewEx;)Lcom/pingplusplus/android/WebViewEx;
    .locals 0

    iput-object p1, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    return-object p1
.end method

.method static synthetic b(Lcom/pingplusplus/android/k/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/pingplusplus/android/g;->h:Z

    return p0
.end method

.method static synthetic b(Lcom/pingplusplus/android/k/c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/pingplusplus/android/g;->j:Z

    return p1
.end method

.method static synthetic c(Lcom/pingplusplus/android/k/c;)Lcom/pingplusplus/android/WebViewEx;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    return-object p0
.end method

.method static synthetic d(Lcom/pingplusplus/android/k/c;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/k/c;->o:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic e(Lcom/pingplusplus/android/k/c;)Landroid/widget/ProgressBar;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->e:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic f(Lcom/pingplusplus/android/k/c;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic g(Lcom/pingplusplus/android/k/c;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic h(Lcom/pingplusplus/android/k/c;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic i(Lcom/pingplusplus/android/k/c;)Lcom/pingplusplus/android/WebViewEx;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    return-object p0
.end method

.method static synthetic j(Lcom/pingplusplus/android/k/c;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/k/c;->p:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic k(Lcom/pingplusplus/android/k/c;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method


# virtual methods
.method protected a()V
    .locals 2

    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    new-instance v1, Lcom/pingplusplus/android/k/c$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v1, p0, v0}, Lcom/pingplusplus/android/k/c$a;-><init>(Lcom/pingplusplus/android/k/c;Lcom/pingplusplus/android/WebViewEx;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    return-void
.end method

.method protected a(Lorg/json/JSONObject;)V
    .locals 6

    const-string v0, "extra"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "success_url"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/pingplusplus/android/k/c;->n:Ljava/lang/String;

    const-string v1, "fail_url"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/pingplusplus/android/k/c;->p:Ljava/lang/String;

    const-string v0, "credential"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "jdpay_wap"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PaymentActivity start jdpay_wap credential : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    const-string v2, "https://m.jdpay.com/wepay/web/pay"

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "channelUrl"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :try_start_0
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "UTF-8"

    invoke-static {v3, v5}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    invoke-virtual {v3}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    :goto_1
    const-string v3, "="

    invoke-static {v3, v4}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2

    iget-object p1, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "fail"

    const-string v1, "invalid_credential"

    invoke-virtual {p1, v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    const-string v0, "&"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Lcom/pingplusplus/android/g;->a(Ljava/lang/String;[B)V

    return-void
.end method
