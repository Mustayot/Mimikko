.class public Lcom/mimikko/servant/utils/e;
.super Ljava/lang/Object;
.source "ServantNetworkHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantNetworkHelper"

.field private static dkr:Lcom/mimikko/servant/utils/e;


# instance fields
.field private dkq:Ldef/bky;

.field private mAppContext:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    invoke-static {}, Lcom/mimikko/common/App;->WY()Lcom/mimikko/common/App;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/utils/e;->mAppContext:Landroid/content/Context;

    .line 32
    iget-object v0, p0, Lcom/mimikko/servant/utils/e;->mAppContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/bky;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bky;

    iput-object v0, p0, Lcom/mimikko/servant/utils/e;->dkq:Ldef/bky;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/utils/e;)Lcom/mimikko/servant/utils/f;
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/mimikko/servant/utils/e;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/servant/utils/e;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/mimikko/servant/utils/e;->oN(I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/utils/e;Z)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/mimikko/servant/utils/e;->fg(Z)V

    return-void
.end method

.method private declared-synchronized axF()Lcom/mimikko/servant/utils/f;
    .locals 1

    monitor-enter p0

    .line 52
    :try_start_0
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public static ayU()Lcom/mimikko/servant/utils/e;
    .locals 2

    .line 36
    sget-object v0, Lcom/mimikko/servant/utils/e;->dkr:Lcom/mimikko/servant/utils/e;

    if-nez v0, :cond_1

    .line 37
    const-class v0, Lcom/mimikko/servant/utils/e;

    monitor-enter v0

    .line 38
    :try_start_0
    sget-object v1, Lcom/mimikko/servant/utils/e;->dkr:Lcom/mimikko/servant/utils/e;

    if-nez v1, :cond_0

    .line 39
    new-instance v1, Lcom/mimikko/servant/utils/e;

    invoke-direct {v1}, Lcom/mimikko/servant/utils/e;-><init>()V

    sput-object v1, Lcom/mimikko/servant/utils/e;->dkr:Lcom/mimikko/servant/utils/e;

    .line 41
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 43
    :cond_1
    :goto_0
    sget-object v0, Lcom/mimikko/servant/utils/e;->dkr:Lcom/mimikko/servant/utils/e;

    return-object v0
.end method

.method private ayV()V
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/mimikko/servant/utils/e;->dkq:Ldef/bky;

    invoke-static {}, Lcom/mimikko/servant/utils/g;->azr()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/bky;->jy(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/utils/e$1;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/utils/e$1;-><init>(Lcom/mimikko/servant/utils/e;)V

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method private fg(Z)V
    .locals 2

    .line 105
    iget-object v0, p0, Lcom/mimikko/servant/utils/e;->mAppContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fz(Landroid/content/Context;)Z

    move-result v0

    .line 106
    iget-object v1, p0, Lcom/mimikko/servant/utils/e;->mAppContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->o(Landroid/content/Context;Z)V

    if-eq v0, p1, :cond_0

    .line 108
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const v0, 0x30020

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private oN(I)V
    .locals 4

    .line 69
    iget-object v0, p0, Lcom/mimikko/servant/utils/e;->dkq:Ldef/bky;

    invoke-direct {p0}, Lcom/mimikko/servant/utils/e;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getServantId()Ljava/lang/String;

    move-result-object v1

    .line 71
    invoke-direct {p0}, Lcom/mimikko/servant/utils/e;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    .line 69
    invoke-interface {v0, v1, p1, v2, v3}, Ldef/bky;->a(Ljava/lang/String;ILjava/lang/String;I)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/servant/utils/e$2;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/utils/e$2;-><init>(Lcom/mimikko/servant/utils/e;)V

    invoke-static {p1, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method


# virtual methods
.method public ayW()V
    .locals 2

    .line 95
    iget-object v0, p0, Lcom/mimikko/servant/utils/e;->dkq:Ldef/bky;

    invoke-interface {v0}, Ldef/bky;->ayq()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/utils/e$3;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/utils/e$3;-><init>(Lcom/mimikko/servant/utils/e;)V

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method public requestLoginServantData()V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/mimikko/servant/utils/e;->ayV()V

    .line 48
    invoke-virtual {p0}, Lcom/mimikko/servant/utils/e;->ayW()V

    return-void
.end method
