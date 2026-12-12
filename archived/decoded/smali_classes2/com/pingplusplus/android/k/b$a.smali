.class Lcom/pingplusplus/android/k/b$a;
.super Lcom/pingplusplus/android/WebViewEx$b;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pingplusplus/android/k/b;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/pingplusplus/android/k/b;


# direct methods
.method constructor <init>(Lcom/pingplusplus/android/k/b;Lcom/pingplusplus/android/WebViewEx;)V
    .locals 0

    iput-object p1, p0, Lcom/pingplusplus/android/k/b$a;->b:Lcom/pingplusplus/android/k/b;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0, p2}, Lcom/pingplusplus/android/WebViewEx$b;-><init>(Lcom/pingplusplus/android/WebViewEx;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/pingplusplus/android/WebViewEx$b;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/pingplusplus/android/k/b$a;->b:Lcom/pingplusplus/android/k/b;

    invoke-static {p1}, Lcom/pingplusplus/android/k/b;->g(Lcom/pingplusplus/android/k/b;)Landroid/widget/ProgressBar;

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

    const-string p1, "https://netpay.cmbchina.com/netpayment/BaseHttp.dll?MB_EUserP_PayOK"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "http://121.15.180.66:801/netpayment/BaseHttp.dll?MB_EUserP_PayOK"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    iget-object p1, p0, Lcom/pingplusplus/android/k/b$a;->b:Lcom/pingplusplus/android/k/b;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/pingplusplus/android/k/b;->a(Lcom/pingplusplus/android/k/b;Z)Z

    iget-object p1, p0, Lcom/pingplusplus/android/k/b$a;->b:Lcom/pingplusplus/android/k/b;

    invoke-static {p1}, Lcom/pingplusplus/android/k/b;->a(Lcom/pingplusplus/android/k/b;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object p1

    const-string p2, "success"

    iput-object p2, p1, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 3

    const-string v0, "cmb.pb.util.CMBKeyboardFunc"

    const/4 v1, 0x1

    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v0, Lcmb/pb/util/CMBKeyboardFunc;

    iget-object v2, p0, Lcom/pingplusplus/android/k/b$a;->b:Lcom/pingplusplus/android/k/b;

    invoke-static {v2}, Lcom/pingplusplus/android/k/b;->b(Lcom/pingplusplus/android/k/b;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object v2

    invoke-direct {v0, v2}, Lcmb/pb/util/CMBKeyboardFunc;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, p1, p2}, Lcmb/pb/util/CMBKeyboardFunc;->HandleUrlCall(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v0, v1, :cond_0

    return v1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    :cond_0
    iget-object v0, p0, Lcom/pingplusplus/android/k/b$a;->b:Lcom/pingplusplus/android/k/b;

    invoke-static {v0}, Lcom/pingplusplus/android/k/b;->c(Lcom/pingplusplus/android/k/b;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/pingplusplus/android/k/b$a;->b:Lcom/pingplusplus/android/k/b;

    invoke-static {v0}, Lcom/pingplusplus/android/k/b;->c(Lcom/pingplusplus/android/k/b;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/pingplusplus/android/k/b$a;->b:Lcom/pingplusplus/android/k/b;

    invoke-static {v0}, Lcom/pingplusplus/android/k/b;->d(Lcom/pingplusplus/android/k/b;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/pingplusplus/android/k/b$a;->b:Lcom/pingplusplus/android/k/b;

    invoke-static {v0}, Lcom/pingplusplus/android/k/b;->e(Lcom/pingplusplus/android/k/b;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object v0

    const-string v1, "success"

    invoke-virtual {v0, v1}, Lcom/pingplusplus/android/PaymentActivity;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/pingplusplus/android/k/b$a;->b:Lcom/pingplusplus/android/k/b;

    invoke-static {v0}, Lcom/pingplusplus/android/k/b;->f(Lcom/pingplusplus/android/k/b;)Lcom/pingplusplus/android/PaymentActivity;

    move-result-object v0

    const-string v2, "success"

    iput-object v2, v0, Lcom/pingplusplus/android/PaymentActivity;->e:Ljava/lang/String;

    iget-object v0, p0, Lcom/pingplusplus/android/k/b$a;->b:Lcom/pingplusplus/android/k/b;

    invoke-static {v0, v1}, Lcom/pingplusplus/android/k/b;->b(Lcom/pingplusplus/android/k/b;Z)Z

    :cond_2
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
