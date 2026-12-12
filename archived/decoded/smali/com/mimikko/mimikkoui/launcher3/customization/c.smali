.class public Lcom/mimikko/mimikkoui/launcher3/customization/c;
.super Ljava/lang/Object;
.source "MimikkoLauncherPresenter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MimikkoLauncherPresente"

.field public static final ckM:J = 0x96L


# instance fields
.field private ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

.field private ckO:Lcom/mimikko/launcher_settings_service/ISetDefLauncherDialogService;

.field private ckP:Ldef/ayi;

.field private ckQ:Z

.field private ckR:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;

.field private ckS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/servant_service/IAppResumeService;",
            ">;"
        }
    .end annotation
.end field

.field private ckT:Ldef/azf;

.field private ckU:J

.field private ckV:Lcom/mimikko/mimikkoui/user_service/IOutUserService;

.field private ckW:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;

.field private ckX:Ljava/lang/Runnable;

.field private ckY:Ljava/lang/Runnable;

.field private ckZ:Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;

.field private cla:Landroid/content/ServiceConnection;

.field private context:Landroid/content/Context;

.field private state:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/launcher3/customization/a;)V
    .locals 1

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckQ:Z

    const/4 v0, 0x0

    .line 78
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckS:Ljava/util/List;

    .line 83
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/c$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/c;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckW:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;

    .line 455
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/c$3;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c$3;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/c;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckX:Ljava/lang/Runnable;

    .line 463
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c$4;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/c;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckY:Ljava/lang/Runnable;

    .line 505
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/c$5;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c$5;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/c;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->cla:Landroid/content/ServiceConnection;

    .line 106
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    .line 107
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 108
    new-instance p2, Ldef/azf;

    invoke-direct {p2}, Ldef/azf;-><init>()V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckT:Ldef/azf;

    .line 109
    const-class p2, Lcom/mimikko/mimikkoui/servant_service/IAppResumeService;

    invoke-static {p2}, Ldef/ec;->l(Ljava/lang/Class;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckS:Ljava/util/List;

    .line 110
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckS:Ljava/util/List;

    if-eqz p2, :cond_0

    .line 111
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckS:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/servant_service/IAppResumeService;

    .line 112
    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/servant_service/IAppResumeService;->init(Landroid/content/Context;)V

    goto :goto_0

    .line 115
    :cond_0
    const-class p1, Lcom/mimikko/mimikkoui/user_service/IOutUserService;

    invoke-static {p1}, Ldef/ec;->k(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/user_service/IOutUserService;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckV:Lcom/mimikko/mimikkoui/user_service/IOutUserService;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/launcher3/customization/a;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/c;Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;)Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckZ:Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/c;Ljava/util/List;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->au(Ljava/util/List;)V

    return-void
.end method

.method private aiY()V
    .locals 3

    .line 444
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "key_open_notification"

    const/4 v2, 0x0

    .line 448
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Boolean;)Ldef/yt;

    move-result-object v0

    .line 449
    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    .line 450
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/yt;->set(Ljava/lang/Object;)V

    .line 451
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/utils/e;->l(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method

.method private aiZ()V
    .locals 0

    .line 500
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aja()V

    return-void
.end method

.method private aja()V
    .locals 3

    .line 529
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckZ:Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 530
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->state:I

    .line 531
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ajc()V

    goto :goto_0

    .line 534
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckZ:Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;->checkWeeklyWallpaper()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "MimikkoLauncherPresente"

    const-string v2, "bindWeeklyWallpaperService: "

    .line 536
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private ajc()V
    .locals 4

    .line 555
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 556
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    const-class v1, Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;

    invoke-static {v0, v1}, Ldef/bhj;->b(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 559
    :try_start_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->cla:Landroid/content/ServiceConnection;

    const/16 v3, 0x21

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "MimikkoLauncherPresente"

    const-string v2, "bindWallpaperService: "

    .line 562
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private ajd()V
    .locals 4

    const-string v0, "MimikkoLauncherPresente"

    const-string v1, "unBindWallpaperService..."

    .line 569
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 571
    :try_start_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->cla:Landroid/content/ServiceConnection;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 572
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckZ:Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "MimikkoLauncherPresente"

    const-string v3, "unBindWallpaperService: "

    .line 574
    invoke-static {v2, v3, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 577
    :goto_0
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    return-void
.end method

.method private synthetic aje()V
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-static {v0}, Ldef/azm;->k(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Z

    return-void
.end method

.method private au(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;)V"
        }
    .end annotation

    .line 136
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;

    const/4 v2, 0x1

    .line 137
    invoke-interface {v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->N(Z)V

    goto :goto_0

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->ait()Lcom/mimikko/mimikkoui/launcher3/customization/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/b;->as(Ljava/util/List;)V

    .line 140
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 141
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 140
    invoke-static {v0}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v0

    .line 142
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->ky()Lcom/mimikko/mimikkoui/launcher3/customization/model/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->aI(Ljava/util/List;)V

    .line 143
    invoke-static {}, Ldef/ayr;->alr()Ldef/ayr;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/ayr;->aH(Ljava/util/List;)V

    .line 144
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->aiv()V

    .line 145
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/apphider/main"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 146
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Ldef/azf;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckT:Ldef/azf;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/launcher3/customization/c;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiY()V

    return-void
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/launcher_settings_service/ISetDefLauncherDialogService;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckO:Lcom/mimikko/launcher_settings_service/ISetDefLauncherDialogService;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Landroid/content/Context;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/launcher3/customization/c;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiZ()V

    return-void
.end method

.method static synthetic g(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/user_service/IOutUserService;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckV:Lcom/mimikko/mimikkoui/user_service/IOutUserService;

    return-object p0
.end method

.method static synthetic h(Lcom/mimikko/mimikkoui/launcher3/customization/c;)I
    .locals 0

    .line 66
    iget p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->state:I

    return p0
.end method

.method static synthetic i(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckZ:Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;

    return-object p0
.end method

.method public static synthetic lambda$lvkT4Ilfgr1zA-fzG3BzMsAQAIg(Lcom/mimikko/mimikkoui/launcher3/customization/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aje()V

    return-void
.end method


# virtual methods
.method public a(ILandroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    .locals 1

    .line 412
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckR:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->a(ILandroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;)Landroid/view/View;
    .locals 4

    .line 361
    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->Cm:Landroid/content/ComponentName;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 366
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->alW()Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    move-result-object v0

    iget-object v2, p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->Cm:Landroid/content/ComponentName;

    invoke-virtual {v0, v2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->g(Landroid/content/ComponentName;Landroid/os/UserHandle;)Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "MimikkoLauncherPresente"

    .line 368
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "inflateMimikkoSpecWidgets: providerName = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->Cm:Landroid/content/ComponentName;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    .line 371
    :cond_1
    iget v2, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->zf:I

    iput v2, p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->zf:I

    .line 372
    iget v2, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->zg:I

    iput v2, p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->zg:I

    .line 373
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 374
    invoke-interface {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v2

    .line 373
    invoke-static {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->eA(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;

    move-result-object v2

    .line 375
    iget v0, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->csA:I

    iget-object v3, p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->csx:Ljava/lang/String;

    invoke-virtual {p0, v0, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(ILandroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_2

    .line 378
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 379
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 380
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jz()Lcom/android/launcher3/model/j;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/model/j;->a(Ljava/lang/Iterable;)V

    return-object v1

    .line 385
    :cond_2
    invoke-virtual {v2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->addView(Landroid/view/View;)V

    .line 386
    invoke-virtual {p0, v2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;Lcom/android/launcher3/af;)V

    return-object v2
.end method

.method public a(Lcom/android/launcher3/aa;Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;)V
    .locals 6

    .line 315
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;

    iget-object v1, p2, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    iget v2, p2, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->csA:I

    invoke-direct {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;-><init>(Landroid/content/ComponentName;I)V

    .line 319
    iget v1, p1, Lcom/android/launcher3/aa;->spanX:I

    iput v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->spanX:I

    .line 320
    iget v1, p1, Lcom/android/launcher3/aa;->spanY:I

    iput v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->spanY:I

    .line 321
    iget v1, p1, Lcom/android/launcher3/aa;->zf:I

    iput v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->zf:I

    .line 322
    iget v1, p1, Lcom/android/launcher3/aa;->zg:I

    iput v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->zg:I

    .line 323
    iget v1, p1, Lcom/android/launcher3/aa;->tN:I

    iput v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->tN:I

    .line 324
    iget v1, p1, Lcom/android/launcher3/aa;->tO:I

    iput v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->tO:I

    .line 325
    iget-wide v1, p1, Lcom/android/launcher3/aa;->tH:J

    iput-wide v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->tH:J

    .line 326
    iget-wide v1, p1, Lcom/android/launcher3/aa;->tG:J

    iput-wide v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->tG:J

    .line 327
    sget-boolean v1, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v1, :cond_0

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    goto :goto_0

    .line 328
    :cond_0
    invoke-static {}, Lcom/android/launcher3/compat/r;->oY()Landroid/os/UserHandle;

    move-result-object v1

    :goto_0
    iput-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->yl:Landroid/os/UserHandle;

    const/16 v1, 0x3e9

    .line 329
    iput v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->csw:I

    .line 331
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->eA(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;

    move-result-object v1

    .line 332
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckR:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;

    iget v3, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->ze:I

    iget-object v4, p2, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    new-instance v5, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;

    invoke-direct {v5, p0, v1, v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c$2;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/c;Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;Lcom/android/launcher3/aa;)V

    invoke-virtual {v2, v3, v1, v4, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->a(ILandroid/view/ViewGroup;Landroid/content/ComponentName;Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v0, "MimikkoLauncherPresente"

    .line 352
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "completeAddMimikkoSpecWidget, null targetView itemInfo="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", appWidgetInfo="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 356
    :cond_1
    invoke-virtual {p0, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;Lcom/android/launcher3/af;)V

    .line 357
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/android/launcher3/Workspace;->b(Landroid/view/View;Lcom/android/launcher3/aa;)V

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;Lcom/android/launcher3/af;)V
    .locals 0

    .line 406
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->setTag(Ljava/lang/Object;)V

    const/4 p2, 0x1

    .line 407
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->setFocusable(Z)V

    .line 408
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->aiu()Ldef/ha;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method public aiH()Ldef/azf;
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckT:Ldef/azf;

    return-object v0
.end method

.method public aiI()Ldef/ayi;
    .locals 2

    .line 123
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckP:Ldef/ayi;

    if-nez v0, :cond_0

    .line 124
    new-instance v0, Ldef/ayi;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-direct {v0, v1}, Ldef/ayi;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckP:Ldef/ayi;

    .line 126
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckP:Ldef/ayi;

    return-object v0
.end method

.method public aiJ()V
    .locals 2

    .line 153
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->alW()Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->init(Landroid/content/Context;)V

    .line 154
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckR:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;

    return-void
.end method

.method public aiK()V
    .locals 1

    .line 162
    const-class v0, Lcom/mimikko/launcher_settings_service/ISetDefLauncherDialogService;

    invoke-static {v0}, Ldef/bhj;->ac(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/launcher_settings_service/ISetDefLauncherDialogService;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckO:Lcom/mimikko/launcher_settings_service/ISetDefLauncherDialogService;

    return-void
.end method

.method public aiL()Z
    .locals 3

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "key_inited"

    const/4 v2, 0x0

    .line 181
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 183
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/launcher_init/guide"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    return v2

    .line 185
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fA(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 186
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/launcher_init/new_features"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    return v2

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public aiM()Z
    .locals 4

    .line 198
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    const-string v1, "key_inited"

    const/4 v2, 0x0

    .line 199
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Boolean;)Ldef/yt;

    move-result-object v0

    .line 200
    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fA(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    :goto_0
    return v2
.end method

.method public aiN()V
    .locals 1

    .line 207
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    return-void
.end method

.method public aiO()V
    .locals 1

    .line 211
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    return-void
.end method

.method public aiP()V
    .locals 0

    .line 219
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiJ()V

    .line 220
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiK()V

    .line 221
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiN()V

    return-void
.end method

.method public aiQ()V
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckY:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public aiR()V
    .locals 0

    return-void
.end method

.method public aiS()V
    .locals 2

    const/4 v0, 0x0

    .line 257
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckQ:Z

    .line 258
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckS:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 259
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/servant_service/IAppResumeService;

    .line 260
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/servant_service/IAppResumeService;->onResume()V

    goto :goto_0

    .line 264
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiI()Ldef/ayi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ayi;->onResume()V

    .line 265
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/-$$Lambda$c$lvkT4Ilfgr1zA-fzG3BzMsAQAIg;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/-$$Lambda$c$lvkT4Ilfgr1zA-fzG3BzMsAQAIg;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/c;)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public aiT()V
    .locals 2

    const/4 v0, 0x1

    .line 272
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckQ:Z

    .line 273
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckS:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 274
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/servant_service/IAppResumeService;

    .line 275
    invoke-interface {v1}, Lcom/mimikko/mimikkoui/servant_service/IAppResumeService;->onPause()V

    goto :goto_0

    .line 278
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckU:J

    return-void
.end method

.method public aiU()V
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckX:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public aiV()V
    .locals 2

    const/4 v0, 0x0

    .line 292
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckP:Ldef/ayi;

    .line 293
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckT:Ldef/azf;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-virtual {v0, v1}, Ldef/azf;->b(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V

    .line 295
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckO:Lcom/mimikko/launcher_settings_service/ISetDefLauncherDialogService;

    if-eqz v0, :cond_0

    .line 296
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckO:Lcom/mimikko/launcher_settings_service/ISetDefLauncherDialogService;

    invoke-interface {v0}, Lcom/mimikko/launcher_settings_service/ISetDefLauncherDialogService;->onDilaogDismiss()V

    .line 298
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ajd()V

    return-void
.end method

.method public aiW()V
    .locals 1

    .line 302
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckT:Ldef/azf;

    invoke-virtual {v0}, Ldef/azf;->aiW()V

    return-void
.end method

.method public aiX()V
    .locals 1

    .line 306
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckT:Ldef/azf;

    invoke-virtual {v0}, Ldef/azf;->aiX()V

    return-void
.end method

.method public ajb()V
    .locals 3

    .line 542
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckZ:Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 543
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->state:I

    .line 544
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ajc()V

    goto :goto_0

    .line 547
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckZ:Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/wallpaper_service/IWallpaperService;->checkRandomWallpaper()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "MimikkoLauncherPresente"

    const-string v2, "checkNeedChangeRandomWallpaper: "

    .line 549
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public c(IILandroid/content/Intent;)Z
    .locals 1

    .line 425
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckR:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->c(IILandroid/content/Intent;)Z

    move-result p1

    return p1
.end method

.method public d(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public d(Lcom/android/launcher3/af;)V
    .locals 1

    .line 396
    instance-of v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;

    if-nez v0, :cond_0

    return-void

    .line 399
    :cond_0
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;

    .line 400
    iget v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->ze:I

    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->csx:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->y(ILjava/lang/String;)V

    return-void
.end method

.method public dA(Z)V
    .locals 1
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30014
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 589
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->dC(Z)V

    return-void
.end method

.method public dE(Z)V
    .locals 0

    return-void
.end method

.method public dF(Z)Z
    .locals 6

    .line 225
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckQ:Z

    .line 226
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckQ:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 229
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckQ:Z

    :cond_0
    if-eqz p1, :cond_1

    .line 232
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckU:J

    sub-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/16 v4, 0x96

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    const/4 p1, 0x0

    .line 236
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiI()Ldef/ayi;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/ayi;->dL(Z)Z

    move-result p1

    return p1
.end method

.method public dG(Z)V
    .locals 0
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30015
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    const-string p1, "notifyFolderIconTypeChanged"

    .line 594
    invoke-static {p1}, Ldef/bjm;->d(Ljava/lang/String;)V

    .line 595
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->nE()V

    return-void
.end method

.method public dH(Z)V
    .locals 2
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30019
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 601
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$j;->launcher:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 602
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 603
    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x15e

    .line 604
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 605
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public dI(Z)V
    .locals 3
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30020
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 611
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fz(Landroid/content/Context;)Z

    move-result p1

    const-string v0, "MimikkoLauncherPresente"

    .line 612
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyRefreshAllWidgets hasServantBoarTool="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 614
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->aiz()V

    :cond_0
    return-void
.end method

.method public gq(Ljava/lang/String;)V
    .locals 2

    .line 433
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 438
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->isAppSilent()Z

    move-result v0

    if-nez v0, :cond_1

    .line 439
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->Q(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    :goto_0
    const-string p1, "MimikkoLauncherPresente"

    .line 434
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "letServantTease mimikkoLauncher == null "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method jm()V
    .locals 2

    .line 169
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 170
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$j;->mimikko_apps_view:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    .line 171
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckW:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->setAppListSelectedCallback(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;)V

    return-void
.end method

.method public y(ILjava/lang/String;)V
    .locals 1

    .line 417
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 421
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ckR:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/e;->y(ILjava/lang/String;)V

    return-void
.end method
