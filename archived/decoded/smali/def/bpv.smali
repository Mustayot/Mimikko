.class public Ldef/bpv;
.super Ljava/lang/Object;
.source "CompletableEntityStore.java"

# interfaces
.implements Ldef/bpw;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/bpw<",
        "TT;>;"
    }
.end annotation

.annotation runtime Ljavax/annotation/ParametersAreNonnullByDefault;
.end annotation


# instance fields
.field private final dCZ:Z

.field private final dEa:Lio/requery/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/a<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final executor:Ljava/util/concurrent/Executor;


# direct methods
.method public constructor <init>(Lio/requery/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/a<",
            "TT;>;)V"
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/a;

    iput-object p1, p0, Ldef/bpv;->dEa:Lio/requery/a;

    .line 60
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    const/4 p1, 0x1

    .line 61
    iput-boolean p1, p0, Ldef/bpv;->dCZ:Z

    return-void
.end method

.method public constructor <init>(Lio/requery/a;Ljava/util/concurrent/Executor;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/a<",
            "TT;>;",
            "Ljava/util/concurrent/Executor;",
            ")V"
        }
    .end annotation

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/a;

    iput-object p1, p0, Ldef/bpv;->dEa:Lio/requery/a;

    .line 66
    invoke-static {p2}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/Executor;

    iput-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    const/4 p1, 0x0

    .line 67
    iput-boolean p1, p0, Ldef/bpv;->dCZ:Z

    return-void
.end method

.method static synthetic a(Ldef/bpv;)Lio/requery/a;
    .locals 0

    .line 52
    iget-object p0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    return-object p0
.end method


# virtual methods
.method public a(Ljava/lang/Class;Ljava/util/Set;)Lio/requery/query/aq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/util/Set<",
            "+",
            "Lio/requery/meta/n<",
            "TE;*>;>;)",
            "Lio/requery/query/aq<",
            "+",
            "Lio/requery/query/aj<",
            "TE;>;>;"
        }
    .end annotation

    .line 275
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2}, Lio/requery/a;->a(Ljava/lang/Class;Ljava/util/Set;)Lio/requery/query/aq;

    move-result-object p1

    return-object p1
.end method

.method public varargs a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;[",
            "Lio/requery/meta/n<",
            "**>;)",
            "Lio/requery/query/aq<",
            "+",
            "Lio/requery/query/aj<",
            "TE;>;>;"
        }
    .end annotation

    .line 269
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2}, Lio/requery/a;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p1

    return-object p1
.end method

.method public varargs a([Lio/requery/meta/n;)Lio/requery/query/aq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/requery/meta/n<",
            "**>;)",
            "Lio/requery/query/aq<",
            "+",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 305
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->a([Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p1

    return-object p1
.end method

.method public varargs a([Lio/requery/query/l;)Lio/requery/query/aq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/requery/query/l<",
            "*>;)",
            "Lio/requery/query/aq<",
            "+",
            "Lio/requery/query/aj<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 248
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->a([Lio/requery/query/l;)Lio/requery/query/aq;

    move-result-object p1

    return-object p1
.end method

.method public synthetic a(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1, p2}, Ldef/bpv;->c(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/util/concurrent/CompletionStage;

    move-result-object p1

    return-object p1
.end method

.method public aFJ()Lio/requery/a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/a<",
            "TT;>;"
        }
    .end annotation

    .line 320
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    return-object v0
.end method

.method public aFU()Lio/requery/query/aw;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/aw<",
            "+",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 258
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0}, Lio/requery/a;->aFU()Lio/requery/query/aw;

    move-result-object v0

    return-object v0
.end method

.method public aFV()Lio/requery/query/h;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/h<",
            "+",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 263
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0}, Lio/requery/a;->aFV()Lio/requery/query/h;

    move-result-object v0

    return-object v0
.end method

.method public ah(Ljava/lang/Class;)Lio/requery/query/t;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Lio/requery/query/t<",
            "+",
            "Lio/requery/query/aj<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 280
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->ah(Ljava/lang/Class;)Lio/requery/query/t;

    move-result-object p1

    return-object p1
.end method

.method public ai(Ljava/lang/Class;)Lio/requery/query/aw;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Lio/requery/query/aw<",
            "+",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 290
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->ai(Ljava/lang/Class;)Lio/requery/query/aw;

    move-result-object p1

    return-object p1
.end method

.method public aj(Ljava/lang/Class;)Lio/requery/query/h;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Lio/requery/query/h<",
            "+",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 295
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->aj(Ljava/lang/Class;)Lio/requery/query/h;

    move-result-object p1

    return-object p1
.end method

.method public ak(Ljava/lang/Class;)Lio/requery/query/aq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Lio/requery/query/aq<",
            "+",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 300
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->ak(Ljava/lang/Class;)Lio/requery/query/aq;

    move-result-object p1

    return-object p1
.end method

.method public varargs b(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/s;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;[",
            "Lio/requery/meta/n<",
            "**>;)",
            "Lio/requery/query/s<",
            "+",
            "Lio/requery/query/aj<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 285
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2}, Lio/requery/a;->b(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/s;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1, p2}, Ldef/bpv;->c(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/util/concurrent/CompletionStage;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1, p2}, Ldef/bpv;->c(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/util/concurrent/CompletionStage;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1, p2}, Ldef/bpv;->c(Ljava/lang/Object;Ljava/lang/Class;)Ljava/util/concurrent/CompletionStage;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1, p2}, Ldef/bpv;->d(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public bD(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Ljava/util/concurrent/CompletableFuture<",
            "TE;>;"
        }
    .end annotation

    .line 72
    new-instance v0, Ldef/bpv$1;

    invoke-direct {v0, p0, p1}, Ldef/bpv$1;-><init>(Ldef/bpv;Ljava/lang/Object;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public bE(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Ljava/util/concurrent/CompletableFuture<",
            "TE;>;"
        }
    .end annotation

    .line 113
    new-instance v0, Ldef/bpv$12;

    invoke-direct {v0, p0, p1}, Ldef/bpv$12;-><init>(Ldef/bpv;Ljava/lang/Object;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public bF(Ljava/lang/Object;)Ljava/util/concurrent/CompletionStage;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Ljava/util/concurrent/CompletionStage<",
            "TE;>;"
        }
    .end annotation

    .line 144
    new-instance v0, Ldef/bpv$15;

    invoke-direct {v0, p0, p1}, Ldef/bpv$15;-><init>(Ldef/bpv;Ljava/lang/Object;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public bG(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Ljava/util/concurrent/CompletableFuture<",
            "TE;>;"
        }
    .end annotation

    .line 164
    new-instance v0, Ldef/bpv$2;

    invoke-direct {v0, p0, p1}, Ldef/bpv$2;-><init>(Ldef/bpv;Ljava/lang/Object;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public bH(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Ljava/util/concurrent/CompletableFuture<",
            "TE;>;"
        }
    .end annotation

    .line 196
    new-instance v0, Ldef/bpv$5;

    invoke-direct {v0, p0, p1}, Ldef/bpv$5;-><init>(Ldef/bpv;Ljava/lang/Object;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public bI(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 206
    new-instance v0, Ldef/bpv$6;

    invoke-direct {v0, p0, p1}, Ldef/bpv$6;-><init>(Ldef/bpv;Ljava/lang/Object;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->runAsync(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bJ(Ljava/lang/Object;)Ljava/util/concurrent/CompletionStage;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->bI(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bK(Ljava/lang/Object;)Ljava/util/concurrent/CompletionStage;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->bH(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bL(Ljava/lang/Object;)Ljava/util/concurrent/CompletionStage;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->bG(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bM(Ljava/lang/Object;)Ljava/util/concurrent/CompletionStage;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->bE(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bN(Ljava/lang/Object;)Ljava/util/concurrent/CompletionStage;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->bD(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bo(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->bD(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bp(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->bE(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bq(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->bF(Ljava/lang/Object;)Ljava/util/concurrent/CompletionStage;

    move-result-object p1

    return-object p1
.end method

.method public synthetic br(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->bG(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bs(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->bH(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bu(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->bI(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/util/concurrent/CompletionStage;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;",
            "Ljava/lang/Class<",
            "TK;>;)",
            "Ljava/util/concurrent/CompletionStage<",
            "Ljava/lang/Iterable<",
            "TK;>;>;"
        }
    .end annotation

    .line 103
    new-instance v0, Ldef/bpv$11;

    invoke-direct {v0, p0, p1, p2}, Ldef/bpv$11;-><init>(Ldef/bpv;Ljava/lang/Iterable;Ljava/lang/Class;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public varargs c(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/util/concurrent/CompletionStage;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Ljava/util/concurrent/CompletionStage<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 186
    new-instance v0, Ldef/bpv$4;

    invoke-direct {v0, p0, p1, p2}, Ldef/bpv$4;-><init>(Ldef/bpv;Ljava/lang/Iterable;[Lio/requery/meta/a;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/Object;Ljava/lang/Class;)Ljava/util/concurrent/CompletionStage;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "E:TT;>(TE;",
            "Ljava/lang/Class<",
            "TK;>;)",
            "Ljava/util/concurrent/CompletionStage<",
            "TK;>;"
        }
    .end annotation

    .line 92
    new-instance v0, Ldef/bpv$10;

    invoke-direct {v0, p0, p1, p2}, Ldef/bpv$10;-><init>(Ldef/bpv;Ljava/lang/Object;Ljava/lang/Class;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public varargs c(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/util/concurrent/CompletionStage;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Ljava/util/concurrent/CompletionStage<",
            "TE;>;"
        }
    .end annotation

    .line 124
    new-instance v0, Ldef/bpv$13;

    invoke-direct {v0, p0, p1, p2}, Ldef/bpv$13;-><init>(Ldef/bpv;Ljava/lang/Object;[Lio/requery/meta/a;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 2

    .line 237
    :try_start_0
    iget-boolean v0, p0, Ldef/bpv;->dCZ:Z

    if-eqz v0, :cond_0

    .line 238
    iget-object v0, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    check-cast v0, Ljava/util/concurrent/ExecutorService;

    .line 239
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 242
    :cond_0
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0}, Lio/requery/a;->close()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v1}, Lio/requery/a;->close()V

    throw v0
.end method

.method public varargs d(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lio/requery/query/aj<",
            "TE;>;"
        }
    .end annotation

    .line 315
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2, p3}, Lio/requery/a;->d(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;

    move-result-object p1

    return-object p1
.end method

.method public synthetic d(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1, p2}, Ldef/bpv;->h(Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public varargs d(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Ljava/util/concurrent/CompletableFuture<",
            "TE;>;"
        }
    .end annotation

    .line 175
    new-instance v0, Ldef/bpv$3;

    invoke-direct {v0, p0, p1, p2}, Ldef/bpv$3;-><init>(Ldef/bpv;Ljava/lang/Object;[Lio/requery/meta/a;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic e(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/util/concurrent/CompletionStage;
    .locals 0

    .line 51
    invoke-virtual {p0, p1, p2}, Ldef/bpv;->d(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public g(Ljava/util/Set;)Lio/requery/query/aq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;)",
            "Lio/requery/query/aq<",
            "+",
            "Lio/requery/query/aj<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 253
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->g(Ljava/util/Set;)Lio/requery/query/aq;

    move-result-object p1

    return-object p1
.end method

.method public h(Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;K:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;TK;)",
            "Ljava/util/concurrent/CompletableFuture<",
            "TE;>;"
        }
    .end annotation

    .line 226
    new-instance v0, Ldef/bpv$8;

    invoke-direct {v0, p0, p1, p2}, Ldef/bpv$8;-><init>(Ldef/bpv;Ljava/lang/Class;Ljava/lang/Object;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic i(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->m(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic i(Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/concurrent/CompletionStage;
    .locals 0

    .line 51
    invoke-virtual {p0, p1, p2}, Ldef/bpv;->h(Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public varargs j(Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lio/requery/query/aj<",
            "Lio/requery/query/au;",
            ">;"
        }
    .end annotation

    .line 310
    iget-object v0, p0, Ldef/bpv;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2}, Lio/requery/a;->j(Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;

    move-result-object p1

    return-object p1
.end method

.method public synthetic j(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->n(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic k(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->o(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic l(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->p(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public m(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 82
    new-instance v0, Ldef/bpv$9;

    invoke-direct {v0, p0, p1}, Ldef/bpv$9;-><init>(Ldef/bpv;Ljava/lang/Iterable;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public n(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 134
    new-instance v0, Ldef/bpv$14;

    invoke-direct {v0, p0, p1}, Ldef/bpv$14;-><init>(Ldef/bpv;Ljava/lang/Iterable;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public o(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 154
    new-instance v0, Ldef/bpv$16;

    invoke-direct {v0, p0, p1}, Ldef/bpv$16;-><init>(Ldef/bpv;Ljava/lang/Iterable;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public p(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 216
    new-instance v0, Ldef/bpv$7;

    invoke-direct {v0, p0, p1}, Ldef/bpv$7;-><init>(Ldef/bpv;Ljava/lang/Iterable;)V

    iget-object p1, p0, Ldef/bpv;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v0, p1}, Ljava/util/concurrent/CompletableFuture;->runAsync(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic q(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletionStage;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->p(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic r(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletionStage;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->o(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic s(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletionStage;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->n(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method

.method public synthetic t(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletionStage;
    .locals 0

    .line 51
    invoke-virtual {p0, p1}, Ldef/bpv;->m(Ljava/lang/Iterable;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    return-object p1
.end method
