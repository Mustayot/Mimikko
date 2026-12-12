.class Lcom/pingplusplus/android/k/a$a;
.super Lcom/pingplusplus/android/WebViewEx$b;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pingplusplus/android/k/a;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/pingplusplus/android/k/a;


# direct methods
.method constructor <init>(Lcom/pingplusplus/android/k/a;Lcom/pingplusplus/android/WebViewEx;)V
    .locals 0

    iput-object p1, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0, p2}, Lcom/pingplusplus/android/WebViewEx$b;-><init>(Lcom/pingplusplus/android/WebViewEx;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    const-string v0, "file:///android_asset/pingpp_web.html"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {v0}, Lcom/pingplusplus/android/k/a;->n(Lcom/pingplusplus/android/k/a;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/pingplusplus/android/k/a;->c(Lcom/pingplusplus/android/k/a;Z)Z

    iget-object v0, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {v0}, Lcom/pingplusplus/android/k/a;->d(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/WebViewEx;

    move-result-object v0

    iget-object v1, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {v1}, Lcom/pingplusplus/android/k/a;->c(Lcom/pingplusplus/android/k/a;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v0, "file:///android_asset/pingpp_web.html"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {v0}, Lcom/pingplusplus/android/k/a;->n(Lcom/pingplusplus/android/k/a;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {v0}, Lcom/pingplusplus/android/k/a;->f(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {v1}, Lcom/pingplusplus/android/k/a;->e(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object v1

    iget-object v1, v1, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v0, "file:///android_asset/pingpp_web.html"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {v0}, Lcom/pingplusplus/android/k/a;->g(Lcom/pingplusplus/android/k/a;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_2
    :goto_0
    const-string v0, "#PayResult"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {v0}, Lcom/pingplusplus/android/k/a;->h(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object v0

    const-string v1, "success"

    iput-object v1, v0, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    iget-object v0, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/pingplusplus/android/k/a;->a(Lcom/pingplusplus/android/k/a;Z)Z

    :cond_3
    invoke-super {p0, p1, p2}, Lcom/pingplusplus/android/WebViewEx$b;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation build Landroid/annotation/TargetApi;
        value = 0xb
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lcom/pingplusplus/android/WebViewEx$b;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {p1}, Lcom/pingplusplus/android/k/a;->a(Lcom/pingplusplus/android/k/a;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {p1}, Lcom/pingplusplus/android/k/a;->a(Lcom/pingplusplus/android/k/a;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {p1}, Lcom/pingplusplus/android/k/a;->b(Lcom/pingplusplus/android/k/a;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {p1}, Lcom/pingplusplus/android/k/a;->i(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object p1

    const-string p2, "success"

    invoke-virtual {p1, p2}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {p1}, Lcom/pingplusplus/android/k/a;->j(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object p1

    const-string p2, "success"

    iput-object p2, p1, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    iget-object p1, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/pingplusplus/android/k/a;->b(Lcom/pingplusplus/android/k/a;Z)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 2

    const-string v0, "https://www.baifubao.com/wap/0/wallet/0/transaction/0"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {v0}, Lcom/pingplusplus/android/k/a;->k(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object v0

    const-string v1, "success"

    iput-object v1, v0, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "https://m.baifubao.com/"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {v0}, Lcom/pingplusplus/android/k/a;->m(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {v1}, Lcom/pingplusplus/android/k/a;->l(Lcom/pingplusplus/android/k/a;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object v1

    iget-object v1, v1, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v0, "http://wappass.baidu.com/passport/reg?"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "http://wappass.baidu.com/passport/getpass?"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "http://wappass.baidu.com/passport/agreement?"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/pingplusplus/android/k/a$a;->b:Lcom/pingplusplus/android/k/a;

    invoke-static {p1, p2}, Lcom/pingplusplus/android/k/a;->a(Lcom/pingplusplus/android/k/a;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
