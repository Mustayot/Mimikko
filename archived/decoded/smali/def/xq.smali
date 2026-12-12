.class Ldef/xq;
.super Ljava/lang/Object;
.source "ProxyCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/xq$a;
    }
.end annotation


# static fields
.field private static final aQD:I = 0x1

.field private static final aQc:Ldef/ckk;


# instance fields
.field private final aQE:Ldef/xu;

.field private final aQF:Ldef/xe;

.field private final aQG:Ljava/lang/Object;

.field private final aQH:Ljava/lang/Object;

.field private final aQI:Ljava/util/concurrent/atomic/AtomicInteger;

.field private volatile aQJ:Ljava/lang/Thread;

.field private volatile aQK:Z

.field private volatile aQL:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "ProxyCache"

    .line 21
    invoke-static {v0}, Ldef/ckl;->pG(Ljava/lang/String;)Ldef/ckk;

    move-result-object v0

    sput-object v0, Ldef/xq;->aQc:Ldef/ckk;

    return-void
.end method

.method public constructor <init>(Ldef/xu;Ldef/xe;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ldef/xq;->aQG:Ljava/lang/Object;

    .line 27
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ldef/xq;->aQH:Ljava/lang/Object;

    const/4 v0, -0x1

    .line 31
    iput v0, p0, Ldef/xq;->aQL:I

    .line 34
    invoke-static {p1}, Ldef/xp;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/xu;

    iput-object p1, p0, Ldef/xq;->aQE:Ldef/xu;

    .line 35
    invoke-static {p2}, Ldef/xp;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/xe;

    iput-object p1, p0, Ldef/xq;->aQF:Ldef/xe;

    .line 36
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object p1, p0, Ldef/xq;->aQI:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private GA()V
    .locals 4

    .line 168
    :try_start_0
    iget-object v0, p0, Ldef/xq;->aQE:Ldef/xu;

    invoke-interface {v0}, Ldef/xu;->close()V
    :try_end_0
    .catch Ldef/xr; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 170
    new-instance v1, Ldef/xr;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error closing source "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldef/xq;->aQE:Ldef/xu;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ldef/xr;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Ldef/xq;->onError(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private Gv()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Ldef/xq;->aQI:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    return-void

    .line 58
    :cond_0
    iget-object v1, p0, Ldef/xq;->aQI:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 59
    new-instance v1, Ldef/xr;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error reading source "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " times"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ldef/xr;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private declared-synchronized Gw()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    monitor-enter p0

    .line 79
    :try_start_0
    iget-object v0, p0, Ldef/xq;->aQJ:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/xq;->aQJ:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->getState()Ljava/lang/Thread$State;

    move-result-object v0

    sget-object v1, Ljava/lang/Thread$State;->TERMINATED:Ljava/lang/Thread$State;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 80
    :goto_0
    iget-boolean v1, p0, Ldef/xq;->aQK:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Ldef/xq;->aQF:Ldef/xe;

    invoke-interface {v1}, Ldef/xe;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_1

    if-nez v0, :cond_1

    .line 81
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ldef/xq$a;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Ldef/xq$a;-><init>(Ldef/xq;Ldef/xq$1;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Source reader for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldef/xq;->aQE:Ldef/xu;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Ldef/xq;->aQJ:Ljava/lang/Thread;

    .line 82
    iget-object v0, p0, Ldef/xq;->aQJ:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 78
    monitor-exit p0

    throw v0
.end method

.method private Gx()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    .line 87
    iget-object v0, p0, Ldef/xq;->aQG:Ljava/lang/Object;

    monitor-enter v0

    .line 89
    :try_start_0
    iget-object v1, p0, Ldef/xq;->aQG:Ljava/lang/Object;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    :try_start_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 91
    new-instance v2, Ldef/xr;

    const-string v3, "Waiting source data is interrupted!"

    invoke-direct {v2, v3, v1}, Ldef/xr;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 93
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private Gy()V
    .locals 10

    const-wide/16 v0, -0x1

    const-wide/16 v2, 0x0

    .line 122
    :try_start_0
    iget-object v4, p0, Ldef/xq;->aQF:Ldef/xe;

    invoke-interface {v4}, Ldef/xe;->Gg()J

    move-result-wide v4
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 123
    :try_start_1
    iget-object v2, p0, Ldef/xq;->aQE:Ldef/xu;

    invoke-interface {v2, v4, v5}, Ldef/xu;->aP(J)V

    .line 124
    iget-object v2, p0, Ldef/xq;->aQE:Ldef/xu;

    invoke-interface {v2}, Ldef/xu;->length()J

    move-result-wide v2
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v0, 0x2000

    .line 125
    :try_start_2
    new-array v0, v0, [B

    .line 127
    :goto_0
    iget-object v1, p0, Ldef/xq;->aQE:Ldef/xu;

    invoke-interface {v1, v0}, Ldef/xu;->read([B)I

    move-result v1

    const/4 v6, -0x1

    if-eq v1, v6, :cond_1

    .line 128
    iget-object v6, p0, Ldef/xq;->aQH:Ljava/lang/Object;

    monitor-enter v6
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 129
    :try_start_3
    invoke-direct {p0}, Ldef/xq;->isStopped()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 130
    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 143
    invoke-direct {p0}, Ldef/xq;->GA()V

    .line 144
    invoke-direct {p0, v4, v5, v2, v3}, Ldef/xq;->m(JJ)V

    return-void

    .line 132
    :cond_0
    :try_start_4
    iget-object v7, p0, Ldef/xq;->aQF:Ldef/xe;

    invoke-interface {v7, v0, v1}, Ldef/xe;->h([BI)V

    .line 133
    monitor-exit v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    int-to-long v6, v1

    add-long/2addr v4, v6

    .line 135
    :try_start_5
    invoke-direct {p0, v4, v5, v2, v3}, Ldef/xq;->m(JJ)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 133
    :try_start_6
    monitor-exit v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    throw v0

    .line 137
    :cond_1
    invoke-direct {p0}, Ldef/xq;->tryComplete()V

    .line 138
    invoke-direct {p0}, Ldef/xq;->Gz()V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 143
    invoke-direct {p0}, Ldef/xq;->GA()V

    .line 144
    invoke-direct {p0, v4, v5, v2, v3}, Ldef/xq;->m(JJ)V

    goto :goto_4

    :catchall_1
    move-exception v0

    goto :goto_5

    :catch_0
    move-exception v0

    move-wide v8, v2

    goto :goto_1

    :catchall_2
    move-exception v2

    move-wide v8, v0

    move-object v0, v2

    goto :goto_2

    :catch_1
    move-exception v2

    move-wide v8, v0

    move-object v0, v2

    :goto_1
    move-wide v2, v4

    goto :goto_3

    :catchall_3
    move-exception v4

    move-wide v8, v0

    move-object v0, v4

    move-wide v4, v2

    :goto_2
    move-wide v2, v8

    goto :goto_5

    :catch_2
    move-exception v4

    move-wide v8, v0

    move-object v0, v4

    :goto_3
    move-wide v4, v8

    .line 140
    :try_start_8
    iget-object v1, p0, Ldef/xq;->aQI:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 141
    invoke-virtual {p0, v0}, Ldef/xq;->onError(Ljava/lang/Throwable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 143
    invoke-direct {p0}, Ldef/xq;->GA()V

    .line 144
    invoke-direct {p0, v2, v3, v4, v5}, Ldef/xq;->m(JJ)V

    :goto_4
    return-void

    :catchall_4
    move-exception v0

    move-wide v8, v2

    move-wide v2, v4

    move-wide v4, v8

    .line 143
    :goto_5
    invoke-direct {p0}, Ldef/xq;->GA()V

    .line 144
    invoke-direct {p0, v4, v5, v2, v3}, Ldef/xq;->m(JJ)V

    .line 145
    throw v0
.end method

.method private Gz()V
    .locals 1

    const/16 v0, 0x64

    .line 150
    iput v0, p0, Ldef/xq;->aQL:I

    .line 151
    iget v0, p0, Ldef/xq;->aQL:I

    invoke-virtual {p0, v0}, Ldef/xq;->ey(I)V

    return-void
.end method

.method static synthetic a(Ldef/xq;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ldef/xq;->Gy()V

    return-void
.end method

.method private isStopped()Z
    .locals 1

    .line 163
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Ldef/xq;->aQK:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private m(JJ)V
    .locals 0

    .line 97
    invoke-virtual {p0, p1, p2, p3, p4}, Ldef/xq;->n(JJ)V

    .line 99
    iget-object p1, p0, Ldef/xq;->aQG:Ljava/lang/Object;

    monitor-enter p1

    .line 100
    :try_start_0
    iget-object p2, p0, Ldef/xq;->aQG:Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/Object;->notifyAll()V

    .line 101
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method

.method private tryComplete()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    .line 155
    iget-object v0, p0, Ldef/xq;->aQH:Ljava/lang/Object;

    monitor-enter v0

    .line 156
    :try_start_0
    invoke-direct {p0}, Ldef/xq;->isStopped()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Ldef/xq;->aQF:Ldef/xe;

    invoke-interface {v1}, Ldef/xe;->Gg()J

    move-result-wide v1

    iget-object v3, p0, Ldef/xq;->aQE:Ldef/xu;

    invoke-interface {v3}, Ldef/xu;->length()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    .line 157
    iget-object v1, p0, Ldef/xq;->aQF:Ldef/xe;

    invoke-interface {v1}, Ldef/xe;->complete()V

    .line 159
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public a([BJI)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/xr;
        }
    .end annotation

    .line 40
    invoke-static {p1, p2, p3, p4}, Ldef/xs;->b([BJI)V

    .line 42
    :goto_0
    iget-object v0, p0, Ldef/xq;->aQF:Ldef/xe;

    invoke-interface {v0}, Ldef/xe;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/xq;->aQF:Ldef/xe;

    invoke-interface {v0}, Ldef/xe;->Gg()J

    move-result-wide v0

    int-to-long v2, p4

    add-long/2addr v2, p2

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    iget-boolean v0, p0, Ldef/xq;->aQK:Z

    if-nez v0, :cond_0

    .line 43
    invoke-direct {p0}, Ldef/xq;->Gw()V

    .line 44
    invoke-direct {p0}, Ldef/xq;->Gx()V

    .line 45
    invoke-direct {p0}, Ldef/xq;->Gv()V

    goto :goto_0

    .line 47
    :cond_0
    iget-object v0, p0, Ldef/xq;->aQF:Ldef/xe;

    invoke-interface {v0, p1, p2, p3, p4}, Ldef/xe;->a([BJI)I

    move-result p1

    .line 48
    iget-object p2, p0, Ldef/xq;->aQF:Ldef/xe;

    invoke-interface {p2}, Ldef/xe;->isCompleted()Z

    move-result p2

    if-eqz p2, :cond_1

    iget p2, p0, Ldef/xq;->aQL:I

    const/16 p3, 0x64

    if-eq p2, p3, :cond_1

    .line 49
    iput p3, p0, Ldef/xq;->aQL:I

    .line 50
    invoke-virtual {p0, p3}, Ldef/xq;->ey(I)V

    :cond_1
    return p1
.end method

.method protected ey(I)V
    .locals 0

    return-void
.end method

.method protected n(JJ)V
    .locals 5

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    cmp-long v4, p3, v0

    if-nez v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_1

    const/16 p1, 0x64

    goto :goto_1

    :cond_1
    long-to-float p1, p1

    long-to-float p2, p3

    div-float/2addr p1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    .line 107
    :goto_1
    iget p2, p0, Ldef/xq;->aQL:I

    if-eq p1, p2, :cond_2

    const/4 p2, 0x1

    goto :goto_2

    :cond_2
    const/4 p2, 0x0

    :goto_2
    cmp-long v4, p3, v0

    if-ltz v4, :cond_3

    const/4 v2, 0x1

    :cond_3
    if-eqz v2, :cond_4

    if-eqz p2, :cond_4

    .line 110
    invoke-virtual {p0, p1}, Ldef/xq;->ey(I)V

    .line 112
    :cond_4
    iput p1, p0, Ldef/xq;->aQL:I

    return-void
.end method

.method protected final onError(Ljava/lang/Throwable;)V
    .locals 2

    .line 175
    instance-of v0, p1, Ldef/xn;

    if-eqz v0, :cond_0

    .line 177
    sget-object p1, Ldef/xq;->aQc:Ldef/ckk;

    const-string v0, "ProxyCache is interrupted"

    invoke-interface {p1, v0}, Ldef/ckk;->debug(Ljava/lang/String;)V

    goto :goto_0

    .line 179
    :cond_0
    sget-object v0, Ldef/xq;->aQc:Ldef/ckk;

    const-string v1, "ProxyCache error"

    invoke-interface {v0, v1, p1}, Ldef/ckk;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public shutdown()V
    .locals 4

    .line 64
    iget-object v0, p0, Ldef/xq;->aQH:Ljava/lang/Object;

    monitor-enter v0

    .line 65
    :try_start_0
    sget-object v1, Ldef/xq;->aQc:Ldef/ckk;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Shutdown proxy for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldef/xq;->aQE:Ldef/xu;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ldef/ckk;->debug(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    .line 67
    :try_start_1
    iput-boolean v1, p0, Ldef/xq;->aQK:Z

    .line 68
    iget-object v1, p0, Ldef/xq;->aQJ:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    .line 69
    iget-object v1, p0, Ldef/xq;->aQJ:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 71
    :cond_0
    iget-object v1, p0, Ldef/xq;->aQF:Ldef/xe;

    invoke-interface {v1}, Ldef/xe;->close()V
    :try_end_1
    .catch Ldef/xr; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 73
    :try_start_2
    invoke-virtual {p0, v1}, Ldef/xq;->onError(Ljava/lang/Throwable;)V

    .line 75
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
