.class public final Ldef/aph;
.super Ldef/atb;
.source "SDKLogHandler.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/aph$a;
    }
.end annotation


# static fields
.field private static bCo:Ljava/util/concurrent/ExecutorService;

.field private static bCp:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final bCq:Ljava/util/concurrent/ThreadFactory;


# instance fields
.field private d:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Ldef/aph;->bCp:Ljava/util/Set;

    new-instance v0, Ldef/aph$2;

    invoke-direct {v0}, Ldef/aph$2;-><init>()V

    sput-object v0, Ldef/aph;->bCq:Ljava/util/concurrent/ThreadFactory;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Ldef/atb;-><init>()V

    iput-object p1, p0, Ldef/aph;->d:Landroid/content/Context;

    new-instance v0, Ldef/aph$a;

    invoke-direct {v0, p1}, Ldef/aph$a;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Ldef/aqt;->a(Ldef/aqu;)V

    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p1

    iput-object p1, p0, Ldef/aph;->bCO:Ljava/lang/Thread$UncaughtExceptionHandler;

    iget-object p1, p0, Ldef/aph;->bCO:Ljava/lang/Thread$UncaughtExceptionHandler;

    const/4 v0, 0x1

    if-nez p1, :cond_0

    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    iput-boolean v0, p0, Ldef/aph;->c:Z

    goto :goto_1

    :cond_0
    iget-object p1, p0, Ldef/aph;->bCO:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "com.amap.api"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_2

    const-string v1, "com.loc"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-eq p1, v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    iput-boolean v0, p0, Ldef/aph;->c:Z

    return-void

    :cond_2
    :goto_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldef/aph;->c:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public static declared-synchronized VI()Ljava/util/concurrent/ExecutorService;
    .locals 2

    const-class v0, Ldef/aph;

    monitor-enter v0

    :try_start_0
    sget-object v1, Ldef/aph;->bCo:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_0

    sget-object v1, Ldef/aph;->bCo:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    sget-object v1, Ldef/aph;->bCq:Ljava/util/concurrent/ThreadFactory;

    invoke-static {v1}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Ldef/aph;->bCo:Ljava/util/concurrent/ExecutorService;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    sget-object v1, Ldef/aph;->bCo:Ljava/util/concurrent/ExecutorService;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    :goto_1
    monitor-exit v0

    throw v1
.end method

.method static synthetic a(Ldef/aph;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Ldef/aph;->d:Landroid/content/Context;

    return-object p0
.end method

.method public static declared-synchronized a(Landroid/content/Context;Ldef/ast;)Ldef/aph;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/asq;
        }
    .end annotation

    const-class v0, Ldef/aph;

    monitor-enter v0

    if-eqz p1, :cond_3

    :try_start_0
    invoke-virtual {p1}, Ldef/ast;->a()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v1, ""

    invoke-virtual {p1}, Ldef/ast;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_2

    :try_start_1
    sget-object v1, Ldef/aph;->bCp:Ljava/util/Set;

    invoke-virtual {p1}, Ldef/ast;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object p0, Ldef/atb;->bGM:Ldef/atb;

    check-cast p0, Ldef/aph;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    :cond_0
    :try_start_2
    sget-object v1, Ldef/atb;->bGM:Ldef/atb;

    if-nez v1, :cond_1

    new-instance v1, Ldef/aph;

    invoke-direct {v1, p0}, Ldef/aph;-><init>(Landroid/content/Context;)V

    sput-object v1, Ldef/atb;->bGM:Ldef/atb;

    goto :goto_0

    :cond_1
    sget-object v1, Ldef/atb;->bGM:Ldef/atb;

    const/4 v2, 0x0

    iput-boolean v2, v1, Ldef/atb;->c:Z

    :goto_0
    sget-object v1, Ldef/atb;->bGM:Ldef/atb;

    sget-object v2, Ldef/atb;->bGM:Ldef/atb;

    iget-boolean v2, v2, Ldef/atb;->c:Z

    invoke-virtual {v1, p0, p1, v2}, Ldef/atb;->a(Landroid/content/Context;Ldef/ast;Z)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p0

    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    sget-object p0, Ldef/atb;->bGM:Ldef/atb;

    check-cast p0, Ldef/aph;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v0

    return-object p0

    :cond_2
    :try_start_4
    new-instance p0, Ldef/asq;

    const-string p1, "sdk name is invalid"

    invoke-direct {p0, p1}, Ldef/asq;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ldef/asq;

    const-string p1, "sdk info is null"

    invoke-direct {p0, p1}, Ldef/asq;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized a()V
    .locals 3

    const-class v0, Ldef/aph;

    monitor-enter v0

    :try_start_0
    sget-object v1, Ldef/aph;->bCo:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_0

    sget-object v1, Ldef/aph;->bCo:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    :goto_0
    :try_start_2
    sget-object v1, Ldef/atb;->bGM:Ldef/atb;

    if-eqz v1, :cond_1

    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v1

    sget-object v2, Ldef/atb;->bGM:Ldef/atb;

    if-ne v1, v2, :cond_1

    sget-object v1, Ldef/atb;->bGM:Ldef/atb;

    iget-object v1, v1, Ldef/atb;->bCO:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v1, :cond_1

    sget-object v1, Ldef/atb;->bGM:Ldef/atb;

    iget-object v1, v1, Ldef/atb;->bCO:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    :cond_1
    const/4 v1, 0x0

    sput-object v1, Ldef/atb;->bGM:Ldef/atb;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-void

    :catch_1
    move-exception v1

    :try_start_3
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0

    throw v1
.end method

.method public static a(Ldef/ast;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Ldef/atb;->bGM:Ldef/atb;

    if-eqz v0, :cond_0

    sget-object v0, Ldef/atb;->bGM:Ldef/atb;

    invoke-virtual {v0, p0, p1, p2}, Ldef/atb;->b(Ldef/ast;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-object v0, Ldef/atb;->bGM:Ldef/atb;

    if-eqz v0, :cond_0

    sget-object v0, Ldef/atb;->bGM:Ldef/atb;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1, p1, p2}, Ldef/atb;->a(Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected final a(Landroid/content/Context;Ldef/ast;Z)V
    .locals 2

    :try_start_0
    invoke-static {}, Ldef/aph;->VI()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ldef/aph$1;

    invoke-direct {v1, p0, p1, p2, p3}, Ldef/aph$1;-><init>(Ldef/aph;Landroid/content/Context;Ldef/ast;Z)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_0
    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :catch_1
    return-void
.end method

.method protected final a(Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Ldef/aph;->d:Landroid/content/Context;

    invoke-static {v0, p1, p2, p3, p4}, Ldef/atc;->a(Landroid/content/Context;Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected final b(Ldef/ast;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Ldef/aph;->d:Landroid/content/Context;

    invoke-static {v0, p1, p2, p3}, Ldef/atc;->a(Landroid/content/Context;Ldef/ast;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 2

    if-nez p2, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p2, v0, v1, v1}, Ldef/aph;->a(Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Ldef/aph;->bCO:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Ldef/aph;->bCO:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object v0, p0, Ldef/aph;->bCO:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method
