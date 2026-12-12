.class public Lcom/mimikko/mimikkoui/web_library/WebLibraryAppLife;
.super Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;
.source "WebLibraryAppLife.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "WebLibraryAppLife"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;-><init>()V

    return-void
.end method

.method private Xc()V
    .locals 2

    const-string v0, "WebLibraryAppLife"

    const-string v1, "in init initSkin."

    .line 37
    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    const-string v0, "mimikko"

    .line 39
    invoke-static {v0}, Landroid/webkit/WebView;->setDataDirectorySuffix(Ljava/lang/String;)V

    .line 41
    :cond_0
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/web_library/WebLibraryAppLife;->aX:Landroid/app/Application;

    invoke-virtual {v0, v1}, Ldef/bja;->b(Landroid/app/Application;)V

    .line 42
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/web_library/-$$Lambda$WebLibraryAppLife$HGGE3JxRoX6q2Pmkkms_PSQv5z0;->INSTANCE:Lcom/mimikko/mimikkoui/web_library/-$$Lambda$WebLibraryAppLife$HGGE3JxRoX6q2Pmkkms_PSQv5z0;

    invoke-virtual {v0, v1}, Ldef/bja;->a(Ldef/bjg;)V

    return-void
.end method

.method private aws()V
    .locals 1

    .line 50
    new-instance v0, Lcom/mimikko/mimikkoui/web_library/-$$Lambda$WebLibraryAppLife$dujs9xzXpmALtskKqqvJgKhedLY;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/web_library/-$$Lambda$WebLibraryAppLife$dujs9xzXpmALtskKqqvJgKhedLY;-><init>(Lcom/mimikko/mimikkoui/web_library/WebLibraryAppLife;)V

    invoke-static {v0}, Ldef/bhp;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic awt()V
    .locals 2

    const-string v0, "WebLibraryAppLife#initSonicEngine"

    .line 51
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 52
    invoke-static {}, Lcom/tencent/sonic/sdk/SonicEngine;->isGetInstanceAllowed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 53
    new-instance v0, Lcom/mimikko/mimikkoui/web_library/sonic/a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/web_library/WebLibraryAppLife;->aX:Landroid/app/Application;

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/web_library/sonic/a;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/tencent/sonic/sdk/SonicConfig$Builder;

    invoke-direct {v1}, Lcom/tencent/sonic/sdk/SonicConfig$Builder;-><init>()V

    invoke-virtual {v1}, Lcom/tencent/sonic/sdk/SonicConfig$Builder;->build()Lcom/tencent/sonic/sdk/SonicConfig;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/tencent/sonic/sdk/SonicEngine;->createInstance(Lcom/tencent/sonic/sdk/SonicRuntime;Lcom/tencent/sonic/sdk/SonicConfig;)Lcom/tencent/sonic/sdk/SonicEngine;

    :cond_0
    const-string v0, "WebLibraryAppLife#initSonicEngine"

    .line 55
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic awu()V
    .locals 2

    const-string v0, "WebLibraryAppLife"

    const-string v1, "enter the addSkinChangeListener"

    .line 43
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    invoke-static {}, Ldef/bgc;->atT()Ldef/bgc;

    move-result-object v0

    .line 45
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/bgc;->init(I)V

    return-void
.end method

.method public static synthetic lambda$HGGE3JxRoX6q2Pmkkms_PSQv5z0()V
    .locals 0

    invoke-static {}, Lcom/mimikko/mimikkoui/web_library/WebLibraryAppLife;->awu()V

    return-void
.end method

.method public static synthetic lambda$dujs9xzXpmALtskKqqvJgKhedLY(Lcom/mimikko/mimikkoui/web_library/WebLibraryAppLife;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/web_library/WebLibraryAppLife;->awt()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 2

    .line 25
    invoke-super {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->onCreate()V

    const-string v0, "WebLibraryAppLife"

    const-string v1, "init"

    .line 26
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/WebLibraryAppLife;->aX:Landroid/app/Application;

    const-string v1, ":mimikko"

    invoke-static {v0, v1}, Ldef/bhh;->aa(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 31
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/web_library/WebLibraryAppLife;->aws()V

    .line 33
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/web_library/WebLibraryAppLife;->Xc()V

    return-void
.end method
