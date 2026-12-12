.class Lcom/pingplusplus/android/k/d$a;
.super Lcom/pingplusplus/android/WebViewEx$b;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pingplusplus/android/k/d;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/pingplusplus/android/k/d;


# direct methods
.method constructor <init>(Lcom/pingplusplus/android/k/d;Lcom/pingplusplus/android/WebViewEx;)V
    .locals 0

    iput-object p1, p0, Lcom/pingplusplus/android/k/d$a;->b:Lcom/pingplusplus/android/k/d;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0, p2}, Lcom/pingplusplus/android/WebViewEx$b;-><init>(Lcom/pingplusplus/android/WebViewEx;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/pingplusplus/android/WebViewEx$b;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/pingplusplus/android/k/d$a;->b:Lcom/pingplusplus/android/k/d;

    invoke-static {p1}, Lcom/pingplusplus/android/k/d;->g(Lcom/pingplusplus/android/k/d;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation build Landroid/annotation/TargetApi;
        value = 0xb
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lcom/pingplusplus/android/WebViewEx$b;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lcom/pingplusplus/android/k/d$a;->b:Lcom/pingplusplus/android/k/d;

    invoke-static {p1}, Lcom/pingplusplus/android/k/d;->a(Lcom/pingplusplus/android/k/d;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/pingplusplus/android/k/d$a;->b:Lcom/pingplusplus/android/k/d;

    invoke-static {p1}, Lcom/pingplusplus/android/k/d;->a(Lcom/pingplusplus/android/k/d;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/pingplusplus/android/k/d$a;->b:Lcom/pingplusplus/android/k/d;

    invoke-static {p1}, Lcom/pingplusplus/android/k/d;->b(Lcom/pingplusplus/android/k/d;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/pingplusplus/android/k/d$a;->b:Lcom/pingplusplus/android/k/d;

    invoke-static {p1}, Lcom/pingplusplus/android/k/d;->c(Lcom/pingplusplus/android/k/d;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object p1

    const-string p2, "success"

    invoke-virtual {p1, p2}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/pingplusplus/android/k/d$a;->b:Lcom/pingplusplus/android/k/d;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/pingplusplus/android/k/d;->a(Lcom/pingplusplus/android/k/d;Z)Z

    iget-object p1, p0, Lcom/pingplusplus/android/k/d$a;->b:Lcom/pingplusplus/android/k/d;

    invoke-static {p1}, Lcom/pingplusplus/android/k/d;->d(Lcom/pingplusplus/android/k/d;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object p1

    const-string p2, "success"

    iput-object p2, p1, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    :cond_1
    :goto_0
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 2

    const-string v0, "http://shouyin.yeepay.com/nc-cashier-wap/wap/query/result"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/pingplusplus/android/k/d$a;->b:Lcom/pingplusplus/android/k/d;

    invoke-static {v0}, Lcom/pingplusplus/android/k/d;->e(Lcom/pingplusplus/android/k/d;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object v0

    const-string v1, "success"

    iput-object v1, v0, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    iget-object v0, p0, Lcom/pingplusplus/android/k/d$a;->b:Lcom/pingplusplus/android/k/d;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/pingplusplus/android/k/d;->b(Lcom/pingplusplus/android/k/d;Z)Z

    :cond_0
    const-string v0, "https://ok.yeepay.com/paymobile/query/pay/success?"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "http://mobiletest.yeepay.com/paymobile/query/pay/success?"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/pingplusplus/android/k/d$a;->b:Lcom/pingplusplus/android/k/d;

    invoke-static {v0}, Lcom/pingplusplus/android/k/d;->f(Lcom/pingplusplus/android/k/d;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object v0

    const-string v1, "success"

    iput-object v1, v0, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    :cond_2
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
