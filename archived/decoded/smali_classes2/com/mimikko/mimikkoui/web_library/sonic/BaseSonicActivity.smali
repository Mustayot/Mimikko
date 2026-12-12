.class public abstract Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;
.super Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;
.source "BaseSonicActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BaseSonicX5Activity"


# instance fields
.field private dbI:Lcom/tencent/sonic/sdk/SonicSession;

.field dbJ:Lcom/mimikko/mimikkoui/web_library/sonic/b;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;)Lcom/tencent/sonic/sdk/SonicSession;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbI:Lcom/tencent/sonic/sdk/SonicSession;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 0

    .line 35
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;Ljava/lang/String;)Z
    .locals 0

    .line 35
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->ft(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;Z)Z
    .locals 0

    .line 35
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbM:Z

    return p1
.end method

.method private c(Landroid/webkit/WebView;)V
    .locals 3

    .line 53
    invoke-static {}, Lcom/tencent/sonic/sdk/SonicEngine;->isGetInstanceAllowed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 54
    new-instance v0, Lcom/mimikko/mimikkoui/web_library/sonic/a;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/web_library/sonic/a;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/tencent/sonic/sdk/SonicConfig$Builder;

    invoke-direct {v1}, Lcom/tencent/sonic/sdk/SonicConfig$Builder;-><init>()V

    invoke-virtual {v1}, Lcom/tencent/sonic/sdk/SonicConfig$Builder;->build()Lcom/tencent/sonic/sdk/SonicConfig;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/tencent/sonic/sdk/SonicEngine;->createInstance(Lcom/tencent/sonic/sdk/SonicRuntime;Lcom/tencent/sonic/sdk/SonicConfig;)Lcom/tencent/sonic/sdk/SonicEngine;

    .line 57
    :cond_0
    new-instance v0, Lcom/tencent/sonic/sdk/SonicSessionConfig$Builder;

    invoke-direct {v0}, Lcom/tencent/sonic/sdk/SonicSessionConfig$Builder;-><init>()V

    const/4 v1, 0x1

    .line 58
    invoke-virtual {v0, v1}, Lcom/tencent/sonic/sdk/SonicSessionConfig$Builder;->setReloadInBadNetwork(Z)Lcom/tencent/sonic/sdk/SonicSessionConfig$Builder;

    .line 61
    invoke-static {}, Lcom/tencent/sonic/sdk/SonicEngine;->getInstance()Lcom/tencent/sonic/sdk/SonicEngine;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->ahy()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/tencent/sonic/sdk/SonicSessionConfig$Builder;->build()Lcom/tencent/sonic/sdk/SonicSessionConfig;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/tencent/sonic/sdk/SonicEngine;->createSession(Ljava/lang/String;Lcom/tencent/sonic/sdk/SonicSessionConfig;)Lcom/tencent/sonic/sdk/SonicSession;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbI:Lcom/tencent/sonic/sdk/SonicSession;

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbI:Lcom/tencent/sonic/sdk/SonicSession;

    if-eqz v0, :cond_1

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbI:Lcom/tencent/sonic/sdk/SonicSession;

    new-instance v1, Lcom/mimikko/mimikkoui/web_library/sonic/b;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/web_library/sonic/b;-><init>()V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbJ:Lcom/mimikko/mimikkoui/web_library/sonic/b;

    invoke-virtual {v0, v1}, Lcom/tencent/sonic/sdk/SonicSession;->bindClient(Lcom/tencent/sonic/sdk/SonicSessionClient;)Z

    .line 67
    :cond_1
    new-instance v0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity$1;-><init>(Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 116
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbJ:Lcom/mimikko/mimikkoui/web_library/sonic/b;

    if-eqz v0, :cond_2

    .line 117
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbJ:Lcom/mimikko/mimikkoui/web_library/sonic/b;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/web_library/sonic/b;->d(Landroid/webkit/WebView;)V

    .line 118
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbJ:Lcom/mimikko/mimikkoui/web_library/sonic/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/web_library/sonic/b;->clientReady()V

    :cond_2
    return-void
.end method


# virtual methods
.method public abstract ahy()Ljava/lang/String;
.end method

.method protected b(Landroid/webkit/WebView;)V
    .locals 0

    .line 45
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->b(Landroid/webkit/WebView;)V

    .line 46
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->c(Landroid/webkit/WebView;)V

    return-void
.end method

.method public dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 0

    .line 151
    invoke-super {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 152
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->cYK:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "dump args="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 153
    aget-object p1, p4, p1

    const-string p2, "--clean"

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 154
    invoke-static {}, Lcom/tencent/sonic/sdk/SonicEngine;->getInstance()Lcom/tencent/sonic/sdk/SonicEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tencent/sonic/sdk/SonicEngine;->cleanCache()Z

    :cond_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbI:Lcom/tencent/sonic/sdk/SonicSession;

    if-eqz v0, :cond_0

    .line 163
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbI:Lcom/tencent/sonic/sdk/SonicSession;

    invoke-virtual {v0}, Lcom/tencent/sonic/sdk/SonicSession;->destroy()V

    const/4 v0, 0x0

    .line 164
    iput-object v0, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbI:Lcom/tencent/sonic/sdk/SonicSession;

    .line 166
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->onDestroy()V

    return-void
.end method

.method protected oq(I)V
    .locals 2

    .line 135
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->oq(I)V

    .line 136
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbO:Landroid/view/ViewGroup;

    if-eqz p1, :cond_0

    .line 137
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbO:Landroid/view/ViewGroup;

    sget v0, Lcom/mimikko/mimikkoui/web_library/b$i;->image_no_network:I

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 138
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbO:Landroid/view/ViewGroup;

    sget v1, Lcom/mimikko/mimikkoui/web_library/b$i;->text_load_failed:I

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 139
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbO:Landroid/view/ViewGroup;

    sget v0, Lcom/mimikko/mimikkoui/web_library/b$i;->error_btn:I

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 140
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    .line 139
    invoke-static {p1, v0}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 141
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->dbN:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v0, 0x0

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    :cond_0
    return-void
.end method

.method protected refresh()V
    .locals 4

    .line 124
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->ahy()Ljava/lang/String;

    move-result-object v0

    .line 125
    invoke-static {p0}, Ldef/bhc;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, -0x1

    .line 126
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->oq(I)V

    goto :goto_0

    :cond_0
    const-string v1, "BaseSonicX5Activity"

    .line 128
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "load url "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->loadUrl(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
