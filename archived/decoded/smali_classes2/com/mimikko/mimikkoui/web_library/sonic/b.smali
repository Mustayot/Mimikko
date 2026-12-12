.class public Lcom/mimikko/mimikkoui/web_library/sonic/b;
.super Lcom/tencent/sonic/sdk/SonicSessionClient;
.source "SonicSessionClientImpl.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SonicSessionClientImpl"


# instance fields
.field private cci:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/tencent/sonic/sdk/SonicSessionClient;-><init>()V

    return-void
.end method


# virtual methods
.method public d(Landroid/webkit/WebView;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/b;->cci:Landroid/webkit/WebView;

    return-void
.end method

.method public destroy()V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/sonic/b;->cci:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/sonic/b;->cci:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Lcom/mimikko/mimikkoui/web_library/sonic/b;->cci:Landroid/webkit/WebView;

    :cond_0
    return-void
.end method

.method public getWebView()Landroid/webkit/WebView;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/sonic/b;->cci:Landroid/webkit/WebView;

    return-object v0
.end method

.method public loadDataWithBaseUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const-string v0, "SonicSessionClientImpl"

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  loadDataWithBaseUrl  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    iget-object v2, p0, Lcom/mimikko/mimikkoui/web_library/sonic/b;->cci:Landroid/webkit/WebView;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-virtual/range {v2 .. v7}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public loadDataWithBaseUrlAndHeader(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 58
    invoke-virtual/range {p0 .. p5}, Lcom/mimikko/mimikkoui/web_library/sonic/b;->loadDataWithBaseUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public loadUrl(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 2

    const-string p2, "SonicSessionClientImpl"

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  loadUrl  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    iget-object p2, p0, Lcom/mimikko/mimikkoui/web_library/sonic/b;->cci:Landroid/webkit/WebView;

    invoke-virtual {p2, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method
