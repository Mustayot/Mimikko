.class Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity$1;
.super Landroid/webkit/WebViewClient;
.source "BaseSonicActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->c(Landroid/webkit/WebView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dbK:Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity$1;->dbK:Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 70
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 71
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity$1;->dbK:Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->a(Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;)Lcom/tencent/sonic/sdk/SonicSession;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 72
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity$1;->dbK:Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->a(Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;)Lcom/tencent/sonic/sdk/SonicSession;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tencent/sonic/sdk/SonicSession;->getSessionClient()Lcom/tencent/sonic/sdk/SonicSessionClient;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/tencent/sonic/sdk/SonicSessionClient;->pageFinish(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 99
    iget-object p3, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity$1;->dbK:Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BaseSonicX5Activity onReceivedError :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", description= , failingUrl= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p3, v0, v1}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->a(Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 100
    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 101
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity$1;->dbK:Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;

    const/4 p3, 0x1

    invoke-static {p1, p3}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->a(Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;Z)Z

    .line 102
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity$1;->dbK:Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->oq(I)V

    :cond_0
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .locals 0
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    .line 109
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 0
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    .line 85
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 0

    .line 90
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity$1;->dbK:Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->a(Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;)Lcom/tencent/sonic/sdk/SonicSession;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 91
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity$1;->dbK:Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->a(Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;)Lcom/tencent/sonic/sdk/SonicSession;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tencent/sonic/sdk/SonicSession;->getSessionClient()Lcom/tencent/sonic/sdk/SonicSessionClient;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/tencent/sonic/sdk/SonicSessionClient;->requestResource(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebResourceResponse;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    .line 79
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity$1;->dbK:Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->a(Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
