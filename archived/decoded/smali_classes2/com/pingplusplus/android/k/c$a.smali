.class Lcom/pingplusplus/android/k/c$a;
.super Lcom/pingplusplus/android/WebViewEx$b;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pingplusplus/android/k/c;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/pingplusplus/android/k/c;


# direct methods
.method constructor <init>(Lcom/pingplusplus/android/k/c;Lcom/pingplusplus/android/WebViewEx;)V
    .locals 0

    iput-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0, p2}, Lcom/pingplusplus/android/WebViewEx$b;-><init>(Lcom/pingplusplus/android/WebViewEx;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/pingplusplus/android/WebViewEx$b;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {p1}, Lcom/pingplusplus/android/k/c;->e(Lcom/pingplusplus/android/k/c;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Lcom/pingplusplus/android/WebViewEx$b;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {p1}, Lcom/pingplusplus/android/k/c;->a(Lcom/pingplusplus/android/k/c;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {p1}, Lcom/pingplusplus/android/k/c;->a(Lcom/pingplusplus/android/k/c;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {p1}, Lcom/pingplusplus/android/k/c;->b(Lcom/pingplusplus/android/k/c;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {p1}, Lcom/pingplusplus/android/k/c;->f(Lcom/pingplusplus/android/k/c;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object p1

    const-string p2, "success"

    invoke-virtual {p1, p2}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {p1}, Lcom/pingplusplus/android/k/c;->g(Lcom/pingplusplus/android/k/c;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object p1

    const-string p2, "success"

    iput-object p2, p1, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    iget-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/pingplusplus/android/k/c;->b(Lcom/pingplusplus/android/k/c;Z)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 3

    iget-object v0, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {v0}, Lcom/pingplusplus/android/k/c;->a(Lcom/pingplusplus/android/k/c;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {p1}, Lcom/pingplusplus/android/k/c;->h(Lcom/pingplusplus/android/k/c;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object p1

    const-string p2, "success"

    invoke-virtual {p1, p2}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {p1}, Lcom/pingplusplus/android/k/c;->i(Lcom/pingplusplus/android/k/c;)Lcom/pingplusplus/android/WebViewEx;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    iget-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {p1, v2}, Lcom/pingplusplus/android/k/c;->b(Lcom/pingplusplus/android/k/c;Lcom/pingplusplus/android/WebViewEx;)Lcom/pingplusplus/android/WebViewEx;

    const-string p1, "jdPay success"

    :goto_0
    invoke-static {p1}, Lcom/pingplusplus/android/PingppLog;->d(Ljava/lang/String;)V

    return v1

    :cond_0
    iget-object v0, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {v0}, Lcom/pingplusplus/android/k/c;->j(Lcom/pingplusplus/android/k/c;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {p1}, Lcom/pingplusplus/android/k/c;->k(Lcom/pingplusplus/android/k/c;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object p1

    const-string p2, "fail"

    invoke-virtual {p1, p2}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {p1}, Lcom/pingplusplus/android/k/c;->c(Lcom/pingplusplus/android/k/c;)Lcom/pingplusplus/android/WebViewEx;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    iget-object p1, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {p1, v2}, Lcom/pingplusplus/android/k/c;->a(Lcom/pingplusplus/android/k/c;Lcom/pingplusplus/android/WebViewEx;)Lcom/pingplusplus/android/WebViewEx;

    const-string p1, "jdPay fail"

    goto :goto_0

    :cond_1
    const-string v0, "https://www.jdpay.com/"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {v0, p2}, Lcom/pingplusplus/android/k/c;->a(Lcom/pingplusplus/android/k/c;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    invoke-static {v0}, Lcom/pingplusplus/android/k/c;->d(Lcom/pingplusplus/android/k/c;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/pingplusplus/android/k/c$a;->b:Lcom/pingplusplus/android/k/c;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/pingplusplus/android/k/c;->a(Lcom/pingplusplus/android/k/c;Z)Z

    :cond_3
    :goto_1
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
