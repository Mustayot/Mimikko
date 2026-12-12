.class public Ldef/bjc;
.super Ljava/lang/Object;
.source "SkinSyncDataHelper.java"

# interfaces
.implements Ldef/bjf;


# static fields
.field private static final TAG:Ljava/lang/String; = "SkinSyncDataHelper"

.field private static cXL:Ldef/bjc;


# instance fields
.field private cXM:Ldef/bib;

.field private cXN:Z

.field private cXO:Landroid/content/ServiceConnection;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Ldef/bjc;->cXN:Z

    .line 65
    new-instance v0, Ldef/bjc$1;

    invoke-direct {v0, p0}, Ldef/bjc$1;-><init>(Ldef/bjc;)V

    iput-object v0, p0, Ldef/bjc;->cXO:Landroid/content/ServiceConnection;

    return-void
.end method

.method static synthetic a(Ldef/bjc;)Ldef/bib;
    .locals 0

    .line 18
    iget-object p0, p0, Ldef/bjc;->cXM:Ldef/bib;

    return-object p0
.end method

.method static synthetic a(Ldef/bjc;Ldef/bib;)Ldef/bib;
    .locals 0

    .line 18
    iput-object p1, p0, Ldef/bjc;->cXM:Ldef/bib;

    return-object p1
.end method

.method static synthetic a(Ldef/bjc;Z)Z
    .locals 0

    .line 18
    iput-boolean p1, p0, Ldef/bjc;->cXN:Z

    return p1
.end method

.method public static avk()Ldef/bjc;
    .locals 2

    .line 31
    sget-object v0, Ldef/bjc;->cXL:Ldef/bjc;

    if-nez v0, :cond_1

    .line 32
    const-class v0, Ldef/bjc;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Ldef/bjc;->cXL:Ldef/bjc;

    if-nez v1, :cond_0

    .line 34
    new-instance v1, Ldef/bjc;

    invoke-direct {v1}, Ldef/bjc;-><init>()V

    sput-object v1, Ldef/bjc;->cXL:Ldef/bjc;

    .line 36
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 38
    :cond_1
    :goto_0
    sget-object v0, Ldef/bjc;->cXL:Ldef/bjc;

    return-object v0
.end method


# virtual methods
.method public gF(Landroid/content/Context;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Ldef/bjc;->gG(Landroid/content/Context;)V

    return-void
.end method

.method public gG(Landroid/content/Context;)V
    .locals 3

    .line 48
    iget-boolean v0, p0, Ldef/bjc;->cXN:Z

    if-nez v0, :cond_0

    .line 49
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-class v2, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;

    invoke-direct {v1, p1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object p1, p0, Ldef/bjc;->cXO:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    .line 49
    invoke-virtual {v0, v1, p1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 54
    :cond_0
    iget-boolean p1, p0, Ldef/bjc;->cXN:Z

    if-eqz p1, :cond_1

    .line 55
    iget-object p1, p0, Ldef/bjc;->cXM:Ldef/bib;

    if-eqz p1, :cond_1

    .line 57
    :try_start_0
    iget-object p1, p0, Ldef/bjc;->cXM:Ldef/bib;

    invoke-interface {p1}, Ldef/bib;->aus()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "SkinSyncDataHelper"

    const-string v1, "syncWallPaperSkinData: "

    .line 59
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method
