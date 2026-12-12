.class public Lcom/mimikko/servant/ServantAppLife;
.super Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;
.source "ServantAppLife.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantAppLife"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;-><init>()V

    return-void
.end method

.method private synthetic agD()V
    .locals 3

    .line 42
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/servant/ServantAppLife;->aX:Landroid/app/Application;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    invoke-static {v0, v1}, Lcom/mimikko/servant/utils/g;->k(Landroid/content/Context;Landroid/content/Intent;)Z

    const-string v0, "ServantAppLife"

    const-string v1, "delay start service"

    .line 43
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "ServantAppLife"

    const-string v2, "onCreate"

    .line 45
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private axo()V
    .locals 2

    const-string v0, "ServantAppLife"

    const-string v1, "in init initCDownload."

    .line 54
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    invoke-static {}, Ldef/bgp;->afV()Z

    move-result v0

    sput-boolean v0, Ldef/apc;->bBo:Z

    .line 56
    iget-object v0, p0, Lcom/mimikko/servant/ServantAppLife;->aX:Landroid/app/Application;

    invoke-static {v0}, Ldef/anh;->bD(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic lambda$zDbHdXMVmVb6zxLGR1OePtSFeLM(Lcom/mimikko/servant/ServantAppLife;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/servant/ServantAppLife;->agD()V

    return-void
.end method


# virtual methods
.method public e(Landroid/app/Application;)V
    .locals 0

    .line 24
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->e(Landroid/app/Application;)V

    .line 25
    iget-object p1, p0, Lcom/mimikko/servant/ServantAppLife;->aX:Landroid/app/Application;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/c;->init(Landroid/content/Context;)V

    return-void
.end method

.method public onCreate()V
    .locals 3

    .line 30
    invoke-super {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->onCreate()V

    const-string v0, "ServantAppLife"

    .line 31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCreate progress="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/ServantAppLife;->aX:Landroid/app/Application;

    invoke-static {v2}, Ldef/bhh;->fu(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    invoke-static {}, Ldef/auc;->Yt()Ldef/auc;

    move-result-object v0

    new-instance v1, Ldef/bkw;

    iget-object v2, p0, Lcom/mimikko/servant/ServantAppLife;->aX:Landroid/app/Application;

    invoke-direct {v1, v2}, Ldef/bkw;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Ldef/auc;->a(Ldef/aua;)V

    .line 34
    iget-object v0, p0, Lcom/mimikko/servant/ServantAppLife;->aX:Landroid/app/Application;

    invoke-static {v0}, Ldef/bhh;->fv(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 38
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/ServantAppLife;->aX:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/servant/utils/g;->ck(Landroid/content/Context;)V

    .line 39
    new-instance v0, Lcom/mimikko/servant/-$$Lambda$ServantAppLife$zDbHdXMVmVb6zxLGR1OePtSFeLM;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/-$$Lambda$ServantAppLife$zDbHdXMVmVb6zxLGR1OePtSFeLM;-><init>(Lcom/mimikko/servant/ServantAppLife;)V

    const-wide/16 v1, 0x7d0

    invoke-static {v0, v1, v2}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    .line 50
    invoke-direct {p0}, Lcom/mimikko/servant/ServantAppLife;->axo()V

    return-void
.end method
