.class Lcom/tencent/sonic/sdk/SonicSessionThreadPool;
.super Ljava/lang/Object;
.source "SonicSessionThreadPool.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/sonic/sdk/SonicSessionThreadPool$SessionThreadFactory;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SonicSdk_SonicSessionThreadPool"

.field private static final sInstance:Lcom/tencent/sonic/sdk/SonicSessionThreadPool;


# instance fields
.field private final executorServiceImpl:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    new-instance v0, Lcom/tencent/sonic/sdk/SonicSessionThreadPool;

    invoke-direct {v0}, Lcom/tencent/sonic/sdk/SonicSessionThreadPool;-><init>()V

    sput-object v0, Lcom/tencent/sonic/sdk/SonicSessionThreadPool;->sInstance:Lcom/tencent/sonic/sdk/SonicSessionThreadPool;

    return-void
.end method

.method private constructor <init>()V
    .locals 9

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/SynchronousQueue;

    invoke-direct {v6}, Ljava/util/concurrent/SynchronousQueue;-><init>()V

    new-instance v7, Lcom/tencent/sonic/sdk/SonicSessionThreadPool$SessionThreadFactory;

    invoke-direct {v7}, Lcom/tencent/sonic/sdk/SonicSessionThreadPool$SessionThreadFactory;-><init>()V

    const/4 v1, 0x1

    const/4 v2, 0x6

    const-wide/16 v3, 0x3c

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v8, p0, Lcom/tencent/sonic/sdk/SonicSessionThreadPool;->executorServiceImpl:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private execute(Ljava/lang/Runnable;)Z
    .locals 4

    .line 119
    :try_start_0
    iget-object v0, p0, Lcom/tencent/sonic/sdk/SonicSessionThreadPool;->executorServiceImpl:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    const-string v0, "SonicSdk_SonicSessionThreadPool"

    const/4 v1, 0x6

    .line 122
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "execute task error:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/tencent/sonic/sdk/SonicUtils;->log(Ljava/lang/String;ILjava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method static postTask(Ljava/lang/Runnable;)Z
    .locals 1

    .line 135
    sget-object v0, Lcom/tencent/sonic/sdk/SonicSessionThreadPool;->sInstance:Lcom/tencent/sonic/sdk/SonicSessionThreadPool;

    invoke-direct {v0, p0}, Lcom/tencent/sonic/sdk/SonicSessionThreadPool;->execute(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method
