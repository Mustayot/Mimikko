.class Ldef/brl$a;
.super Ljava/lang/Object;
.source "OnSubscribeFromQuery.java"

# interfaces
.implements Lrx/Producer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/brl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private final dHh:Ljava/util/concurrent/atomic/AtomicLong;

.field private final dHt:Lrx/Subscriber;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lrx/Subscriber<",
            "-TT;>;"
        }
    .end annotation
.end field

.field final synthetic dHu:Ldef/brl;

.field private final requested:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method constructor <init>(Ldef/brl;Lrx/Subscriber;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lrx/Subscriber<",
            "-TT;>;)V"
        }
    .end annotation

    .line 59
    iput-object p1, p0, Ldef/brl$a;->dHu:Ldef/brl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p2, p0, Ldef/brl$a;->dHt:Lrx/Subscriber;

    .line 61
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object p1, p0, Ldef/brl$a;->requested:Ljava/util/concurrent/atomic/AtomicLong;

    .line 62
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object p1, p0, Ldef/brl$a;->dHh:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method


# virtual methods
.method public request(J)V
    .locals 11

    const/4 v0, 0x0

    const-wide v1, 0x7fffffffffffffffL

    const-wide/16 v3, 0x0

    cmp-long v5, p1, v1

    if-nez v5, :cond_4

    .line 67
    iget-object v5, p0, Ldef/brl$a;->requested:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5, v3, v4, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 69
    iget-object p1, p0, Ldef/brl$a;->dHu:Ldef/brl;

    invoke-static {p1}, Ldef/brl;->a(Ldef/brl;)Lio/requery/query/aj;

    move-result-object p1

    invoke-interface {p1}, Lio/requery/query/aj;->aHJ()Lio/requery/util/d;

    move-result-object p1

    .line 70
    :goto_0
    :try_start_0
    iget-object p2, p0, Ldef/brl$a;->dHt:Lrx/Subscriber;

    invoke-virtual {p2}, Lrx/Subscriber;->isUnsubscribed()Z

    move-result p2

    if-nez p2, :cond_1

    .line 71
    invoke-interface {p1}, Lio/requery/util/d;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 72
    iget-object p2, p0, Ldef/brl$a;->dHt:Lrx/Subscriber;

    invoke-interface {p1}, Lio/requery/util/d;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v1}, Lrx/Subscriber;->onNext(Ljava/lang/Object;)V

    .line 73
    iget-object p2, p0, Ldef/brl$a;->dHh:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    goto :goto_0

    .line 75
    :cond_0
    iget-object p2, p0, Ldef/brl$a;->dHt:Lrx/Subscriber;

    invoke-virtual {p2}, Lrx/Subscriber;->onCompleted()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    if-eqz p1, :cond_b

    .line 79
    invoke-interface {p1}, Lio/requery/util/d;->close()V

    goto/16 :goto_7

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p2

    move-object v0, p2

    .line 69
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    if-eqz p1, :cond_3

    if-eqz v0, :cond_2

    .line 79
    :try_start_2
    invoke-interface {p1}, Lio/requery/util/d;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_2
    invoke-interface {p1}, Lio/requery/util/d;->close()V

    :cond_3
    :goto_2
    throw p2

    :cond_4
    cmp-long v1, p1, v3

    if-lez v1, :cond_b

    .line 80
    iget-object v1, p0, Ldef/brl$a;->requested:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v1, p1, p2}, Lrx/internal/operators/BackpressureUtils;->getAndAddRequest(Ljava/util/concurrent/atomic/AtomicLong;J)J

    move-result-wide v1

    cmp-long v5, v1, v3

    if-nez v5, :cond_b

    move-wide v1, p1

    :cond_5
    :goto_3
    cmp-long v5, v1, v3

    if-lez v5, :cond_b

    .line 84
    iget-object v5, p0, Ldef/brl$a;->dHu:Ldef/brl;

    .line 85
    invoke-static {v5}, Ldef/brl;->a(Ldef/brl;)Lio/requery/query/aj;

    move-result-object v5

    iget-object v6, p0, Ldef/brl$a;->dHh:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->intValue()I

    move-result v6

    long-to-int v7, p1

    invoke-interface {v5, v6, v7}, Lio/requery/query/aj;->cl(II)Lio/requery/util/d;

    move-result-object v5

    move-wide v6, v3

    .line 87
    :goto_4
    :try_start_3
    iget-object v8, p0, Ldef/brl$a;->dHt:Lrx/Subscriber;

    invoke-virtual {v8}, Lrx/Subscriber;->isUnsubscribed()Z

    move-result v8

    if-nez v8, :cond_7

    invoke-interface {v5}, Lio/requery/util/d;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    const-wide/16 v8, 0x1

    add-long/2addr v8, v6

    cmp-long v10, v6, v1

    if-gez v10, :cond_6

    .line 89
    iget-object v6, p0, Ldef/brl$a;->dHt:Lrx/Subscriber;

    invoke-interface {v5}, Lio/requery/util/d;->next()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Lrx/Subscriber;->onNext(Ljava/lang/Object;)V

    move-wide v6, v8

    goto :goto_4

    :cond_6
    move-wide v6, v8

    .line 94
    :cond_7
    iget-object v8, p0, Ldef/brl$a;->dHh:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v8, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 96
    iget-object v8, p0, Ldef/brl$a;->dHt:Lrx/Subscriber;

    invoke-virtual {v8}, Lrx/Subscriber;->isUnsubscribed()Z

    move-result v8

    if-nez v8, :cond_8

    cmp-long v8, v6, v1

    if-gez v8, :cond_8

    .line 97
    iget-object p1, p0, Ldef/brl$a;->dHt:Lrx/Subscriber;

    invoke-virtual {p1}, Lrx/Subscriber;->onCompleted()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v5, :cond_b

    .line 101
    invoke-interface {v5}, Lio/requery/util/d;->close()V

    goto :goto_7

    .line 100
    :cond_8
    :try_start_4
    iget-object v6, p0, Ldef/brl$a;->requested:Ljava/util/concurrent/atomic/AtomicLong;

    neg-long v1, v1

    invoke-virtual {v6, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    move-result-wide v1
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v5, :cond_5

    .line 101
    invoke-interface {v5}, Lio/requery/util/d;->close()V

    goto :goto_3

    :catchall_1
    move-exception p1

    goto :goto_5

    :catch_2
    move-exception p1

    move-object v0, p1

    .line 84
    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_5
    if-eqz v5, :cond_a

    if-eqz v0, :cond_9

    .line 101
    :try_start_6
    invoke-interface {v5}, Lio/requery/util/d;->close()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_6

    :catch_3
    move-exception p2

    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_6

    :cond_9
    invoke-interface {v5}, Lio/requery/util/d;->close()V

    :cond_a
    :goto_6
    throw p1

    :cond_b
    :goto_7
    return-void
.end method
