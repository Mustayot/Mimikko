.class public Lcom/pingplusplus/android/k/a;
.super Lcom/pingplusplus/android/g;
.source ""


# instance fields
.field private n:Ljava/lang/String;

.field private o:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/pingplusplus/android/g;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/pingplusplus/android/k/a;->o:Z

    return-void
.end method

.method static synthetic a(Lcom/pingplusplus/android/k/a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/k/a;->n:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(Lcom/pingplusplus/android/k/a;Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/pingplusplus/android/g;->a(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/pingplusplus/android/k/a;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/pingplusplus/android/g;->j:Z

    return p1
.end method

.method static synthetic b(Lcom/pingplusplus/android/k/a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/pingplusplus/android/g;->h:Z

    return p0
.end method

.method static synthetic b(Lcom/pingplusplus/android/k/a;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/pingplusplus/android/g;->j:Z

    return p1
.end method

.method static synthetic c(Lcom/pingplusplus/android/k/a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->c:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic c(Lcom/pingplusplus/android/k/a;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/pingplusplus/android/k/a;->o:Z

    return p1
.end method

.method static synthetic d(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/WebViewEx;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    return-object p0
.end method

.method static synthetic e(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic f(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic g(Lcom/pingplusplus/android/k/a;)Landroid/widget/ProgressBar;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->e:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic h(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic i(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic j(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic k(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic l(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic m(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;
    .locals 0

    iget-object p0, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    return-object p0
.end method

.method static synthetic n(Lcom/pingplusplus/android/k/a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/pingplusplus/android/k/a;->o:Z

    return p0
.end method


# virtual methods
.method protected a()V
    .locals 2

    iget-object v0, p0, Lcom/pingplusplus/android/g;->a:Lcom/pingplusplus/android/WebViewEx;

    new-instance v1, Lcom/pingplusplus/android/k/a$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v1, p0, v0}, Lcom/pingplusplus/android/k/a$a;-><init>(Lcom/pingplusplus/android/k/a;Lcom/pingplusplus/android/WebViewEx;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    return-void
.end method

.method protected a(Lorg/json/JSONObject;)V
    .locals 5

    const-string v0, "extra"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "result_url"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/pingplusplus/android/k/a;->n:Ljava/lang/String;

    const-string v0, "credential"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "bfb_wap"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "url"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "url"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v3, "="

    invoke-static {v3, v4}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/pingplusplus/android/g;->b:Lcom/pingplusplus/android/PaymentActivity;

    const-string v0, "fail"

    const-string v1, "invalid_credential"

    invoke-virtual {p1, v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    const-string p1, "&"

    invoke-static {p1, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "?"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/pingplusplus/android/g;->c:Ljava/lang/String;

    const-string p1, "file:///android_asset/pingpp_web.html"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/pingplusplus/android/g;->a(Ljava/lang/String;[B)V

    return-void
.end method
