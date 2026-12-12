.class Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$b;
.super Landroid/webkit/WebViewClient;
.source "BaseWebViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic dbR:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;


# direct methods
.method private constructor <init>(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;)V
    .locals 0

    .line 252
    iput-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$b;->dbR:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$1;)V
    .locals 0

    .line 252
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$b;-><init>(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;)V

    return-void
.end method


# virtual methods
.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 256
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    const-string p1, "BaseWebViewActivity"

    .line 257
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onPageStarted url = "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string p3, "BaseWebViewActivity"

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " onReceivedError :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", description=, failingUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 276
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$b;->dbR:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;

    const/4 p3, 0x1

    iput-boolean p3, p1, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->dbM:Z

    .line 277
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$b;->dbR:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->oq(I)V

    :cond_0
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .locals 0
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    .line 284
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    .line 268
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$b;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 0

    .line 262
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$b;->dbR:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->ft(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
