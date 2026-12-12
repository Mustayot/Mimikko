.class public Ldef/biz;
.super Ljava/lang/Object;
.source "SkinLoadHelper.java"

# interfaces
.implements Ldef/bjd;


# static fields
.field private static final TAG:Ljava/lang/String; = "SkinLoadHelper"

.field private static cXw:Ldef/biz;

.field private static cXx:Ldef/bjb;

.field private static cXy:Ldef/bjc;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    invoke-static {}, Ldef/bjb;->avj()Ldef/bjb;

    move-result-object v0

    sput-object v0, Ldef/biz;->cXx:Ldef/bjb;

    .line 32
    invoke-static {}, Ldef/bjc;->avk()Ldef/bjc;

    move-result-object v0

    sput-object v0, Ldef/biz;->cXy:Ldef/bjc;

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;ILdef/bji;)V
    .locals 2

    .line 116
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    new-instance v1, Ldef/biz$2;

    invoke-direct {v1, p0, p4, p1}, Ldef/biz$2;-><init>(Ldef/biz;Ldef/bji;Landroid/content/Context;)V

    invoke-virtual {v0, p2, v1, p3}, Ldef/clo;->a(Ljava/lang/String;Ldef/clo$b;I)Landroid/os/AsyncTask;

    move-result-object p1

    .line 149
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-direct {p0, p1}, Ldef/biz;->ad(Ljava/lang/Class;)V

    return-void
.end method

.method private ad(Ljava/lang/Class;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    :try_start_0
    const-string v0, "THREAD_POOL_EXECUTOR"

    .line 161
    invoke-virtual {p1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 162
    instance-of v1, v0, Ljava/util/concurrent/ThreadPoolExecutor;

    if-eqz v1, :cond_0

    .line 163
    move-object v1, v0

    check-cast v1, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 165
    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;

    invoke-direct {v2}, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->setRejectedExecutionHandler(Ljava/util/concurrent/RejectedExecutionHandler;)V

    :cond_0
    const-string v1, "setDefaultExecutor"

    const/4 v2, 0x1

    .line 167
    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/util/concurrent/Executor;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {p1, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 168
    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 170
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static auV()Ldef/biz;
    .locals 2

    .line 36
    sget-object v0, Ldef/biz;->cXw:Ldef/biz;

    if-nez v0, :cond_1

    .line 37
    const-class v0, Ldef/biz;

    monitor-enter v0

    .line 38
    :try_start_0
    sget-object v1, Ldef/biz;->cXw:Ldef/biz;

    if-nez v1, :cond_0

    .line 39
    new-instance v1, Ldef/biz;

    invoke-direct {v1}, Ldef/biz;-><init>()V

    sput-object v1, Ldef/biz;->cXw:Ldef/biz;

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
    sget-object v0, Ldef/biz;->cXw:Ldef/biz;

    return-object v0
.end method

.method static synthetic auW()Ldef/bjc;
    .locals 1

    .line 21
    sget-object v0, Ldef/biz;->cXy:Ldef/bjc;

    return-object v0
.end method

.method static synthetic auX()Ldef/bjb;
    .locals 1

    .line 21
    sget-object v0, Ldef/biz;->cXx:Ldef/bjb;

    return-object v0
.end method


# virtual methods
.method public a(Landroid/content/Context;IIILjava/lang/String;Landroid/graphics/Bitmap;Ldef/bji;)V
    .locals 6

    .line 103
    sget-object v0, Ldef/biz;->cXx:Ldef/bjb;

    const/4 v4, 0x5

    move v1, p2

    move v2, p4

    move v3, p3

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Ldef/bjb;->b(IIIILjava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 107
    sget-object p2, Ldef/biz;->cXx:Ldef/bjb;

    invoke-virtual {p2, p1, p3, p6}, Ldef/bjb;->a(Landroid/content/Context;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 108
    sget-object p3, Ldef/biz;->cXx:Ldef/bjb;

    invoke-virtual {p3, p2}, Ldef/bjb;->I(Landroid/graphics/Bitmap;)V

    .line 109
    sget-object p2, Ldef/biz;->cXy:Ldef/bjc;

    invoke-virtual {p2, p1}, Ldef/bjc;->gF(Landroid/content/Context;)V

    const-string p2, "custom"

    .line 110
    invoke-virtual {p0, p1, p2, p7}, Ldef/biz;->c(Landroid/content/Context;Ljava/lang/String;Ldef/bji;)V

    :cond_0
    return-void
.end method

.method public a(Landroid/content/Context;IIILjava/lang/String;Ldef/bji;)V
    .locals 6

    .line 77
    sget-object v0, Ldef/biz;->cXx:Ldef/bjb;

    const/4 v4, 0x5

    move v1, p2

    move v2, p4

    move v3, p3

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Ldef/bjb;->b(IIIILjava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 81
    sget-object p2, Ldef/biz;->cXx:Ldef/bjb;

    new-instance p3, Ldef/biz$1;

    invoke-direct {p3, p0, p1, p6}, Ldef/biz$1;-><init>(Ldef/biz;Landroid/content/Context;Ldef/bji;)V

    invoke-virtual {p2, p1, p3}, Ldef/bjb;->a(Landroid/content/Context;Ldef/bjh;)V

    :cond_0
    return-void
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;Ldef/bji;)V
    .locals 1

    const/4 v0, 0x0

    .line 61
    invoke-direct {p0, p1, p2, v0, p3}, Ldef/biz;->a(Landroid/content/Context;Ljava/lang/String;ILdef/bji;)V

    return-void
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;Ldef/bji;)V
    .locals 1

    const/4 v0, 0x2

    .line 66
    invoke-direct {p0, p1, p2, v0, p3}, Ldef/biz;->a(Landroid/content/Context;Ljava/lang/String;ILdef/bji;)V

    return-void
.end method

.method public c(Landroid/content/Context;Ljava/lang/String;Ldef/bji;)V
    .locals 1

    const/16 v0, 0x64

    .line 71
    invoke-direct {p0, p1, p2, v0, p3}, Ldef/biz;->a(Landroid/content/Context;Ljava/lang/String;ILdef/bji;)V

    return-void
.end method

.method public gz(Landroid/content/Context;)V
    .locals 1

    .line 48
    sget-object v0, Ldef/biz;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->avd()Z

    move-result v0

    if-nez v0, :cond_0

    .line 49
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object p1

    invoke-virtual {p1}, Ldef/clo;->aCc()V

    return-void

    .line 52
    :cond_0
    sget-object v0, Ldef/biz;->cXx:Ldef/bjb;

    invoke-virtual {v0}, Ldef/bjb;->avg()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 54
    sget-object v0, Ldef/biz;->cXy:Ldef/bjc;

    invoke-virtual {v0, p1}, Ldef/bjc;->gF(Landroid/content/Context;)V

    .line 55
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object p1

    invoke-virtual {p1}, Ldef/clo;->aCc()V

    :cond_1
    return-void
.end method
