.class public Ldef/chs;
.super Ljava/lang/Object;
.source "AbstractDaoSession.java"


# instance fields
.field private final ech:Ldef/cid;

.field private final ecs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ldef/chq<",
            "**>;>;"
        }
    .end annotation
.end field

.field private volatile ect:Ldef/cjf;

.field private volatile ecu:Ldef/cjf;


# direct methods
.method public constructor <init>(Ldef/cid;)V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Ldef/chs;->ech:Ldef/cid;

    .line 61
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Ldef/chs;->ecs:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public K(Ljava/lang/Runnable;)V
    .locals 1

    .line 150
    iget-object v0, p0, Ldef/chs;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->beginTransaction()V

    .line 152
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 153
    iget-object p1, p0, Ldef/chs;->ech:Ldef/cid;

    invoke-interface {p1}, Ldef/cid;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 155
    iget-object p1, p0, Ldef/chs;->ech:Ldef/cid;

    invoke-interface {p1}, Ldef/cid;->endTransaction()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Ldef/chs;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->endTransaction()V

    throw p1
.end method

.method public varargs a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "K:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 127
    invoke-virtual {p0, p1}, Ldef/chs;->ba(Ljava/lang/Class;)Ldef/chq;

    move-result-object p1

    .line 128
    invoke-virtual {p1, p2, p3}, Ldef/chq;->e(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected a(Ljava/lang/Class;Ldef/chq;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ldef/chq<",
            "TT;*>;)V"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Ldef/chs;->ecs:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public aX(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 106
    invoke-virtual {p0, p1}, Ldef/chs;->ba(Ljava/lang/Class;)Ldef/chq;

    move-result-object p1

    .line 107
    invoke-virtual {p1}, Ldef/chq;->aXw()V

    return-void
.end method

.method public aXB()Ldef/cid;
    .locals 1

    .line 196
    iget-object v0, p0, Ldef/chs;->ech:Ldef/cid;

    return-object v0
.end method

.method public aXD()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ldef/chq<",
            "**>;>;"
        }
    .end annotation

    .line 201
    iget-object v0, p0, Ldef/chs;->ecs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public aXE()Lorg/greenrobot/greendao/async/d;
    .locals 1

    .line 208
    new-instance v0, Lorg/greenrobot/greendao/async/d;

    invoke-direct {v0, p0}, Lorg/greenrobot/greendao/async/d;-><init>(Ldef/chs;)V

    return-object v0
.end method

.method public aXF()Ldef/cjf;
    .locals 1
    .annotation build Ldef/cia;
    .end annotation

    .line 219
    iget-object v0, p0, Ldef/chs;->ect:Ldef/cjf;

    if-nez v0, :cond_0

    .line 220
    new-instance v0, Ldef/cjf;

    invoke-direct {v0, p0}, Ldef/cjf;-><init>(Ldef/chs;)V

    iput-object v0, p0, Ldef/chs;->ect:Ldef/cjf;

    .line 222
    :cond_0
    iget-object v0, p0, Ldef/chs;->ect:Ldef/cjf;

    return-object v0
.end method

.method public aXG()Ldef/cjf;
    .locals 2
    .annotation build Ldef/cia;
    .end annotation

    .line 233
    iget-object v0, p0, Ldef/chs;->ecu:Ldef/cjf;

    if-nez v0, :cond_0

    .line 234
    new-instance v0, Ldef/cjf;

    invoke-static {}, Lrx/schedulers/Schedulers;->io()Lrx/Scheduler;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/cjf;-><init>(Ldef/chs;Lrx/Scheduler;)V

    iput-object v0, p0, Ldef/chs;->ecu:Ldef/cjf;

    .line 236
    :cond_0
    iget-object v0, p0, Ldef/chs;->ecu:Ldef/cjf;

    return-object v0
.end method

.method public aY(Ljava/lang/Class;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "K:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 120
    invoke-virtual {p0, p1}, Ldef/chs;->ba(Ljava/lang/Class;)Ldef/chq;

    move-result-object p1

    .line 121
    invoke-virtual {p1}, Ldef/chq;->aXu()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public aZ(Ljava/lang/Class;)Ldef/ciz;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ldef/ciz<",
            "TT;>;"
        }
    .end annotation

    .line 134
    invoke-virtual {p0, p1}, Ldef/chs;->ba(Ljava/lang/Class;)Ldef/chq;

    move-result-object p1

    .line 135
    invoke-virtual {p1}, Ldef/chq;->aXx()Ldef/ciz;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TV;>;)TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 164
    iget-object v0, p0, Ldef/chs;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->beginTransaction()V

    .line 166
    :try_start_0
    invoke-interface {p1}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object p1

    .line 167
    iget-object v0, p0, Ldef/chs;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 170
    iget-object v0, p0, Ldef/chs;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->endTransaction()V

    return-object p1

    :catchall_0
    move-exception p1

    iget-object v0, p0, Ldef/chs;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->endTransaction()V

    throw p1
.end method

.method public ba(Ljava/lang/Class;)Ldef/chq;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Ldef/chq<",
            "**>;"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Ldef/chs;->ecs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/chq;

    if-eqz v0, :cond_0

    return-object v0

    .line 141
    :cond_0
    new-instance v0, Ldef/cht;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No DAO registered for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public c(Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TV;>;)TV;"
        }
    .end annotation

    .line 179
    iget-object v0, p0, Ldef/chs;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->beginTransaction()V

    .line 183
    :try_start_0
    invoke-interface {p1}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 187
    :try_start_1
    iget-object v0, p0, Ldef/chs;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->setTransactionSuccessful()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 190
    iget-object v0, p0, Ldef/chs;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->endTransaction()V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 185
    :try_start_2
    new-instance v0, Ldef/cht;

    const-string v1, "Callable failed"

    invoke-direct {v0, v1, p1}, Ldef/cht;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 190
    :goto_0
    iget-object v0, p0, Ldef/chs;->ech:Ldef/cid;

    invoke-interface {v0}, Ldef/cid;->endTransaction()V

    throw p1
.end method

.method public dU(Ljava/lang/Object;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)J"
        }
    .end annotation

    .line 71
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/chs;->ba(Ljava/lang/Class;)Ldef/chq;

    move-result-object v0

    .line 72
    invoke-virtual {v0, p1}, Ldef/chq;->dU(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method public dW(Ljava/lang/Object;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)J"
        }
    .end annotation

    .line 78
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/chs;->ba(Ljava/lang/Class;)Ldef/chq;

    move-result-object v0

    .line 79
    invoke-virtual {v0, p1}, Ldef/chq;->dW(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method public dY(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)V"
        }
    .end annotation

    .line 99
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/chs;->ba(Ljava/lang/Class;)Ldef/chq;

    move-result-object v0

    .line 100
    invoke-virtual {v0, p1}, Ldef/chq;->dY(Ljava/lang/Object;)V

    return-void
.end method

.method public ea(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)V"
        }
    .end annotation

    .line 85
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/chs;->ba(Ljava/lang/Class;)Ldef/chq;

    move-result-object v0

    .line 86
    invoke-virtual {v0, p1}, Ldef/chq;->ea(Ljava/lang/Object;)V

    return-void
.end method

.method public eb(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)V"
        }
    .end annotation

    .line 92
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/chs;->ba(Ljava/lang/Class;)Ldef/chq;

    move-result-object v0

    .line 93
    invoke-virtual {v0, p1}, Ldef/chq;->eb(Ljava/lang/Object;)V

    return-void
.end method

.method public q(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "K:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;TK;)TT;"
        }
    .end annotation

    .line 113
    invoke-virtual {p0, p1}, Ldef/chs;->ba(Ljava/lang/Class;)Ldef/chq;

    move-result-object p1

    .line 114
    invoke-virtual {p1, p2}, Ldef/chq;->y(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
