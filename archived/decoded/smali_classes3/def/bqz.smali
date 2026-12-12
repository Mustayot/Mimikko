.class public Ldef/bqz;
.super Ljava/lang/Object;
.source "QuerySubscription.java"

# interfaces
.implements Ldef/ckh;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/ckh;"
    }
.end annotation


# instance fields
.field private final dDf:Lio/requery/query/aj;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/aj<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final dHg:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final dHh:Ljava/util/concurrent/atomic/AtomicLong;

.field private final requested:Ljava/util/concurrent/atomic/AtomicLong;

.field private final subscriber:Ldef/ckg;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ckg<",
            "-TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lio/requery/query/aj;Ldef/ckg;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/aj<",
            "TT;>;",
            "Ldef/ckg<",
            "-TT;>;)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Ldef/bqz;->dDf:Lio/requery/query/aj;

    .line 37
    iput-object p2, p0, Ldef/bqz;->subscriber:Ldef/ckg;

    .line 38
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object p1, p0, Ldef/bqz;->dHg:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 39
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object p1, p0, Ldef/bqz;->dHh:Ljava/util/concurrent/atomic/AtomicLong;

    .line 40
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object p1, p0, Ldef/bqz;->requested:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method private aJi()V
    .locals 4

    .line 58
    iget-object v0, p0, Ldef/bqz;->dDf:Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->aHJ()Lio/requery/util/d;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    .line 59
    :try_start_0
    iget-object v2, p0, Ldef/bqz;->dHg:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_1

    .line 60
    invoke-interface {v0}, Lio/requery/util/d;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 61
    iget-object v2, p0, Ldef/bqz;->subscriber:Ldef/ckg;

    invoke-interface {v0}, Lio/requery/util/d;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ldef/ckg;->onNext(Ljava/lang/Object;)V

    .line 62
    iget-object v2, p0, Ldef/bqz;->dHh:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    goto :goto_0

    .line 64
    :cond_0
    iget-object v2, p0, Ldef/bqz;->subscriber:Ldef/ckg;

    invoke-interface {v2}, Ldef/ckg;->onComplete()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    if-eqz v0, :cond_2

    .line 68
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_2
    return-void

    :catchall_0
    move-exception v2

    goto :goto_1

    :catch_0
    move-exception v1

    .line 58
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    if-eqz v0, :cond_4

    if-eqz v1, :cond_3

    .line 68
    :try_start_2
    invoke-interface {v0}, Lio/requery/util/d;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_3
    invoke-interface {v0}, Lio/requery/util/d;->close()V

    :cond_4
    :goto_2
    throw v2
.end method

.method private static add(Ljava/util/concurrent/atomic/AtomicLong;J)J
    .locals 9

    .line 102
    :cond_0
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    return-wide v2

    :cond_1
    const/4 v4, 0x0

    add-long v4, v0, p1

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-gez v8, :cond_2

    goto :goto_0

    :cond_2
    move-wide v2, v4

    .line 113
    :goto_0
    invoke-virtual {p0, v0, v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v2

    if-eqz v2, :cond_0

    return-wide v0
.end method

.method private df(J)V
    .locals 9

    move-wide v0, p1

    :cond_0
    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_6

    .line 75
    iget-object v4, p0, Ldef/bqz;->dDf:Lio/requery/query/aj;

    iget-object v5, p0, Ldef/bqz;->dHh:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->intValue()I

    move-result v5

    long-to-int v6, p1

    invoke-interface {v4, v5, v6}, Lio/requery/query/aj;->cl(II)Lio/requery/util/d;

    move-result-object v4

    const/4 v5, 0x0

    .line 77
    :goto_1
    :try_start_0
    iget-object v6, p0, Ldef/bqz;->dHg:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    if-nez v6, :cond_2

    invoke-interface {v4}, Lio/requery/util/d;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    const-wide/16 v6, 0x1

    add-long/2addr v6, v2

    cmp-long v8, v2, v0

    if-gez v8, :cond_1

    .line 79
    iget-object v2, p0, Ldef/bqz;->subscriber:Ldef/ckg;

    invoke-interface {v4}, Lio/requery/util/d;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ldef/ckg;->onNext(Ljava/lang/Object;)V

    move-wide v2, v6

    goto :goto_1

    :cond_1
    move-wide v2, v6

    .line 84
    :cond_2
    iget-object v6, p0, Ldef/bqz;->dHh:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 86
    iget-object v6, p0, Ldef/bqz;->dHg:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    if-nez v6, :cond_3

    cmp-long v6, v2, v0

    if-gez v6, :cond_3

    .line 87
    iget-object p1, p0, Ldef/bqz;->subscriber:Ldef/ckg;

    invoke-interface {p1}, Ldef/ckg;->onComplete()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_6

    .line 91
    invoke-interface {v4}, Lio/requery/util/d;->close()V

    goto :goto_4

    .line 90
    :cond_3
    :try_start_1
    iget-object v2, p0, Ldef/bqz;->requested:Ljava/util/concurrent/atomic/AtomicLong;

    neg-long v0, v0

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    move-result-wide v0
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v4, :cond_0

    .line 91
    invoke-interface {v4}, Lio/requery/util/d;->close()V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v5, p1

    .line 75
    :try_start_2
    throw v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    if-eqz v4, :cond_5

    if-eqz v5, :cond_4

    .line 91
    :try_start_3
    invoke-interface {v4}, Lio/requery/util/d;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_3

    :catch_1
    move-exception p2

    invoke-virtual {v5, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_4
    invoke-interface {v4}, Lio/requery/util/d;->close()V

    :cond_5
    :goto_3
    throw p1

    :cond_6
    :goto_4
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 3

    .line 97
    iget-object v0, p0, Ldef/bqz;->dHg:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    return-void
.end method

.method public request(J)V
    .locals 5

    const-wide v0, 0x7fffffffffffffffL

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v0

    if-nez v4, :cond_0

    .line 46
    :try_start_0
    iget-object v4, p0, Ldef/bqz;->requested:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4, v2, v3, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 47
    invoke-direct {p0}, Ldef/bqz;->aJi()V

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :cond_0
    cmp-long v0, p1, v2

    if-lez v0, :cond_1

    .line 48
    iget-object v0, p0, Ldef/bqz;->requested:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0, p1, p2}, Ldef/bqz;->add(Ljava/util/concurrent/atomic/AtomicLong;J)J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    .line 49
    invoke-direct {p0, p1, p2}, Ldef/bqz;->df(J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 52
    :goto_0
    iget-object p2, p0, Ldef/bqz;->subscriber:Ldef/ckg;

    invoke-interface {p2, p1}, Ldef/ckg;->onError(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    return-void
.end method
