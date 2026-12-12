.class public abstract Lio/requery/query/e;
.super Ljava/lang/Object;
.source "BaseScalar.java"

# interfaces
.implements Lio/requery/query/an;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/query/an<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private dFR:Z

.field private final executor:Ljava/util/concurrent/Executor;

.field private value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Ljava/util/concurrent/Executor;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lio/requery/query/e;->executor:Ljava/util/concurrent/Executor;

    return-void
.end method


# virtual methods
.method public a(Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            ")",
            "Ljava/util/concurrent/CompletableFuture<",
            "TE;>;"
        }
    .end annotation

    .line 70
    new-instance v0, Lio/requery/query/e$1;

    invoke-direct {v0, p0}, Lio/requery/query/e$1;-><init>(Lio/requery/query/e;)V

    if-nez p1, :cond_0

    .line 78
    invoke-static {v0}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    goto :goto_0

    .line 79
    :cond_0
    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method protected abstract aHK()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation
.end method

.method public aHL()Ldef/btu;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/btu<",
            "TE;>;"
        }
    .end annotation

    .line 84
    new-instance v0, Lio/requery/query/e$2;

    invoke-direct {v0, p0}, Lio/requery/query/e$2;-><init>(Lio/requery/query/e;)V

    return-object v0
.end method

.method public b(Ldef/btr;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/btr<",
            "-TE;>;)V"
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Lio/requery/query/e;->value()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ldef/btr;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 55
    invoke-virtual {p0}, Lio/requery/query/e;->value()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public toCompletableFuture()Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CompletableFuture<",
            "TE;>;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lio/requery/query/e;->executor:Ljava/util/concurrent/Executor;

    invoke-virtual {p0, v0}, Lio/requery/query/e;->a(Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized value()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    monitor-enter p0

    .line 46
    :try_start_0
    iget-boolean v0, p0, Lio/requery/query/e;->dFR:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 47
    iput-boolean v0, p0, Lio/requery/query/e;->dFR:Z

    .line 48
    invoke-virtual {p0}, Lio/requery/query/e;->aHK()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lio/requery/query/e;->value:Ljava/lang/Object;

    .line 50
    :cond_0
    iget-object v0, p0, Lio/requery/query/e;->value:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 45
    monitor-exit p0

    throw v0
.end method
