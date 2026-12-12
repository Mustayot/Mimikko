.class public Ldef/axi;
.super Ljava/lang/Object;
.source "LauncherSettingPresenter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LauncherSettingPresente"


# instance fields
.field private cdD:Ldef/axh;

.field private cdE:Ldef/bft;

.field private cdF:Z

.field private cdG:Ljava/lang/Runnable;

.field private cdH:Landroid/content/ServiceConnection;

.field public cdI:Ljava/lang/Runnable;

.field private cdJ:Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;


# direct methods
.method public constructor <init>(Ldef/axh;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Ldef/axi;->cdF:Z

    .line 32
    sget-object v0, Ldef/-$$Lambda$axi$Qslq4ZnRu5PPU89fAVoVi1fUWTQ;->INSTANCE:Ldef/-$$Lambda$axi$Qslq4ZnRu5PPU89fAVoVi1fUWTQ;

    iput-object v0, p0, Ldef/axi;->cdG:Ljava/lang/Runnable;

    .line 90
    new-instance v0, Ldef/axi$2;

    invoke-direct {v0, p0}, Ldef/axi$2;-><init>(Ldef/axi;)V

    iput-object v0, p0, Ldef/axi;->cdH:Landroid/content/ServiceConnection;

    .line 111
    new-instance v0, Ldef/axi$3;

    invoke-direct {v0, p0}, Ldef/axi$3;-><init>(Ldef/axi;)V

    iput-object v0, p0, Ldef/axi;->cdI:Ljava/lang/Runnable;

    .line 120
    new-instance v0, Ldef/axi$4;

    invoke-direct {v0, p0}, Ldef/axi$4;-><init>(Ldef/axi;)V

    iput-object v0, p0, Ldef/axi;->cdJ:Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;

    .line 38
    iput-object p1, p0, Ldef/axi;->cdD:Ldef/axh;

    return-void
.end method

.method static synthetic a(Ldef/axi;Landroid/content/ServiceConnection;)Landroid/content/ServiceConnection;
    .locals 0

    .line 24
    iput-object p1, p0, Ldef/axi;->cdH:Landroid/content/ServiceConnection;

    return-object p1
.end method

.method static synthetic a(Ldef/axi;)Ldef/axh;
    .locals 0

    .line 24
    iget-object p0, p0, Ldef/axi;->cdD:Ldef/axh;

    return-object p0
.end method

.method static synthetic a(Ldef/axi;Z)Z
    .locals 0

    .line 24
    iput-boolean p1, p0, Ldef/axi;->cdF:Z

    return p1
.end method

.method private afC()V
    .locals 1

    .line 59
    new-instance v0, Ldef/axi$1;

    invoke-direct {v0, p0}, Ldef/axi$1;-><init>(Ldef/axi;)V

    iput-object v0, p0, Ldef/axi;->cdE:Ldef/bft;

    return-void
.end method

.method private afD()V
    .locals 2

    .line 129
    iget-boolean v0, p0, Ldef/axi;->cdF:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/axi;->cdH:Landroid/content/ServiceConnection;

    if-eqz v0, :cond_0

    .line 131
    :try_start_0
    iget-object v0, p0, Ldef/axi;->cdD:Ldef/axh;

    iget-object v1, p0, Ldef/axi;->cdH:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Ldef/axh;->a(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    .line 132
    iput-object v0, p0, Ldef/axi;->cdH:Landroid/content/ServiceConnection;

    const/4 v0, 0x0

    .line 133
    iput-boolean v0, p0, Ldef/axi;->cdF:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 135
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private static synthetic afE()V
    .locals 2

    const-string v0, "LauncherSettingPresente"

    const-string v1, "checkUpgrade..."

    .line 33
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ldef/bfq;->jL(I)V

    return-void
.end method

.method static synthetic b(Ldef/axi;)Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;
    .locals 0

    .line 24
    iget-object p0, p0, Ldef/axi;->cdJ:Lcom/mimikko/mimikkoui/launcher_core_service/IClearIconCacheCallback;

    return-object p0
.end method

.method static synthetic c(Ldef/axi;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ldef/axi;->afD()V

    return-void
.end method

.method public static synthetic lambda$Qslq4ZnRu5PPU89fAVoVi1fUWTQ()V
    .locals 0

    invoke-static {}, Ldef/axi;->afE()V

    return-void
.end method


# virtual methods
.method public afB()V
    .locals 3

    .line 46
    invoke-direct {p0}, Ldef/axi;->afC()V

    .line 47
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v0

    iget-object v1, p0, Ldef/axi;->cdE:Ldef/bft;

    invoke-virtual {v0, v1}, Ldef/bfq;->a(Ldef/bft;)V

    .line 48
    iget-object v0, p0, Ldef/axi;->cdG:Ljava/lang/Runnable;

    const-wide/16 v1, 0xc8

    invoke-static {v0, v1, v2}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public aft()V
    .locals 4

    .line 141
    iget-boolean v0, p0, Ldef/axi;->cdF:Z

    if-nez v0, :cond_0

    .line 143
    :try_start_0
    iget-object v0, p0, Ldef/axi;->cdD:Ldef/axh;

    invoke-virtual {v0}, Ldef/axh;->auM()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/mimikko/mimikkoui/launcher_core_service/ILauncherCoreService;

    invoke-static {v0, v1}, Ldef/bhj;->b(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v0

    .line 145
    iget-object v1, p0, Ldef/axi;->cdD:Ldef/axh;

    invoke-virtual {v1}, Ldef/axh;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Ldef/axi;->cdH:Landroid/content/ServiceConnection;

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3}, Landroid/support/v4/app/FragmentActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 147
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 52
    iget-object v0, p0, Ldef/axi;->cdI:Ljava/lang/Runnable;

    invoke-static {v0}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    .line 53
    iget-object v0, p0, Ldef/axi;->cdG:Ljava/lang/Runnable;

    invoke-static {v0}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    .line 54
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldef/bfq;->a(Ldef/bft;)V

    .line 55
    invoke-direct {p0}, Ldef/axi;->afD()V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 42
    iget-object v0, p0, Ldef/axi;->cdD:Ldef/axh;

    iget-object v1, p0, Ldef/axi;->cdD:Ldef/axh;

    invoke-virtual {v1}, Ldef/axh;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/HomeWifiService;->getCurrentHomeWifi(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/axh;->fH(Ljava/lang/String;)V

    return-void
.end method
