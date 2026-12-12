.class public Ldef/bhp;
.super Ljava/lang/Object;
.source "ThreadUtils.java"


# static fields
.field private static final CORE_POOL_SIZE:I

.field private static final KEEP_ALIVE:I = 0x1

.field private static final MAXIMUM_POOL_SIZE:I

.field public static final THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

.field private static aK:Landroid/os/Handler;

.field private static final ni:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 20
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    sput v0, Ldef/bhp;->ni:I

    .line 21
    sget v0, Ldef/bhp;->ni:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldef/bhp;->CORE_POOL_SIZE:I

    .line 22
    sget v0, Ldef/bhp;->ni:I

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldef/bhp;->MAXIMUM_POOL_SIZE:I

    .line 27
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget v2, Ldef/bhp;->CORE_POOL_SIZE:I

    sget v3, Ldef/bhp;->MAXIMUM_POOL_SIZE:I

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v7}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const-wide/16 v4, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    sput-object v0, Ldef/bhp;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static F(Ljava/lang/Runnable;)V
    .locals 2

    const-wide/16 v0, 0x0

    .line 50
    invoke-static {p0, v0, v1}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public static G(Ljava/lang/Runnable;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 74
    :cond_0
    invoke-static {}, Ldef/bhp;->vQ()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic H(Ljava/lang/Runnable;)V
    .locals 0
    .param p0    # Ljava/lang/Runnable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 41
    invoke-static {p0}, Ldef/bhp;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static b(Ljava/lang/Runnable;I)V
    .locals 1
    .param p0    # Ljava/lang/Runnable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 41
    new-instance v0, Ldef/-$$Lambda$bhp$DRLHW0s6Cfw4YOGQ7-ToabTSW2s;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$bhp$DRLHW0s6Cfw4YOGQ7-ToabTSW2s;-><init>(Ljava/lang/Runnable;)V

    int-to-long p0, p1

    invoke-static {v0, p0, p1}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public static d(Ljava/lang/Runnable;J)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 62
    :cond_0
    invoke-static {}, Ldef/bhp;->vQ()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static execute(Ljava/lang/Runnable;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 37
    :cond_0
    sget-object v0, Ldef/bhp;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    invoke-interface {v0, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic lambda$DRLHW0s6Cfw4YOGQ7-ToabTSW2s(Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0}, Ldef/bhp;->H(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static vQ()Landroid/os/Handler;
    .locals 2

    .line 78
    sget-object v0, Ldef/bhp;->aK:Landroid/os/Handler;

    if-nez v0, :cond_0

    .line 79
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldef/bhp;->aK:Landroid/os/Handler;

    .line 81
    :cond_0
    sget-object v0, Ldef/bhp;->aK:Landroid/os/Handler;

    return-object v0
.end method
