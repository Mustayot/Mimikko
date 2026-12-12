.class public Lio/requery/query/ao;
.super Ljava/lang/Object;
.source "ScalarDelegate.java"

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
.field private final dGk:Lio/requery/query/an;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/an<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lio/requery/query/an;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/an<",
            "TE;>;)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lio/requery/query/ao;->dGk:Lio/requery/query/an;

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

    .line 55
    iget-object v0, p0, Lio/requery/query/ao;->dGk:Lio/requery/query/an;

    invoke-interface {v0, p1}, Lio/requery/query/an;->a(Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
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

    .line 60
    iget-object v0, p0, Lio/requery/query/ao;->dGk:Lio/requery/query/an;

    invoke-interface {v0}, Lio/requery/query/an;->aHL()Ldef/btu;

    move-result-object v0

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

    .line 45
    iget-object v0, p0, Lio/requery/query/ao;->dGk:Lio/requery/query/an;

    invoke-interface {v0, p1}, Lio/requery/query/an;->b(Ldef/btr;)V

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

    .line 40
    iget-object v0, p0, Lio/requery/query/ao;->dGk:Lio/requery/query/an;

    invoke-interface {v0}, Lio/requery/query/an;->call()Ljava/lang/Object;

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

    .line 50
    iget-object v0, p0, Lio/requery/query/ao;->dGk:Lio/requery/query/an;

    invoke-interface {v0}, Lio/requery/query/an;->toCompletableFuture()Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    return-object v0
.end method

.method public value()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lio/requery/query/ao;->dGk:Lio/requery/query/an;

    invoke-interface {v0}, Lio/requery/query/an;->value()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
