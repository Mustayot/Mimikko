.class Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$a;
.super Landroid/webkit/WebChromeClient;
.source "BaseWebViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic dbR:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;


# direct methods
.method private constructor <init>(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$a;->dbR:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$1;)V
    .locals 0

    .line 289
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$a;-><init>(Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 0

    .line 292
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$a;->dbR:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->kZ(I)V

    return-void
.end method

.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 300
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 301
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$a;->dbR:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;

    iget-boolean p1, p1, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->dbM:Z

    if-eqz p1, :cond_0

    .line 302
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$a;->dbR:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onReceivedTitle mLoadError title:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->log(Ljava/lang/String;)V

    return-void

    .line 305
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity$a;->dbR:Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->iP(Ljava/lang/String;)V

    return-void
.end method
