.class public Ldef/avx;
.super Ljava/lang/Object;
.source "TimerManager.java"


# static fields
.field private static bUN:Ldef/avx;


# instance fields
.field private bUK:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private bUL:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private bUM:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Runnable;",
            "Ljava/util/concurrent/RunnableScheduledFuture;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Ldef/avx;

    invoke-direct {v0}, Ldef/avx;-><init>()V

    sput-object v0, Ldef/avx;->bUN:Ldef/avx;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    iput-object v0, p0, Ldef/avx;->bUK:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 10
    new-instance v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-direct {v0, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    iput-object v0, p0, Ldef/avx;->bUL:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 11
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Ldef/avx;->bUM:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public static abH()Ldef/avx;
    .locals 1

    .line 19
    sget-object v0, Ldef/avx;->bUN:Ldef/avx;

    return-object v0
.end method


# virtual methods
.method public abI()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Runnable;",
            "Ljava/util/concurrent/RunnableScheduledFuture;",
            ">;"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Ldef/avx;->bUM:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public b(Ljava/lang/Runnable;J)V
    .locals 2

    .line 37
    invoke-virtual {p0, p1}, Ldef/avx;->v(Ljava/lang/Runnable;)V

    .line 38
    iget-object v0, p0, Ldef/avx;->bUK:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p1, p2, p3, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p2

    check-cast p2, Ljava/util/concurrent/RunnableScheduledFuture;

    .line 39
    iget-object p3, p0, Ldef/avx;->bUM:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public c(Ljava/lang/Runnable;J)V
    .locals 2

    .line 56
    invoke-virtual {p0, p1}, Ldef/avx;->w(Ljava/lang/Runnable;)V

    .line 57
    iget-object v0, p0, Ldef/avx;->bUL:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p1, p2, p3, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p2

    check-cast p2, Ljava/util/concurrent/RunnableScheduledFuture;

    .line 58
    iget-object p3, p0, Ldef/avx;->bUM:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public t(Ljava/lang/Runnable;)V
    .locals 2

    const-wide/16 v0, 0x0

    .line 23
    invoke-virtual {p0, p1, v0, v1}, Ldef/avx;->b(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public u(Ljava/lang/Runnable;)V
    .locals 2

    const-wide/16 v0, 0x0

    .line 27
    invoke-virtual {p0, p1, v0, v1}, Ldef/avx;->b(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public v(Ljava/lang/Runnable;)V
    .locals 1

    .line 43
    iget-object v0, p0, Ldef/avx;->bUM:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/RunnableScheduledFuture;

    if-eqz p1, :cond_0

    .line 45
    iget-object v0, p0, Ldef/avx;->bUK:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->remove(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public w(Ljava/lang/Runnable;)V
    .locals 1

    .line 62
    iget-object v0, p0, Ldef/avx;->bUM:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/RunnableScheduledFuture;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 64
    invoke-interface {p1, v0}, Ljava/util/concurrent/RunnableScheduledFuture;->cancel(Z)Z

    .line 65
    iget-object v0, p0, Ldef/avx;->bUL:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->remove(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
