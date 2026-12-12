.class public Ldef/brh;
.super Ljava/lang/Object;
.source "ReactorEntityStore.java"

# interfaces
.implements Ldef/bri;
.implements Lio/requery/g;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/bri<",
        "TT;>;",
        "Lio/requery/g<",
        "TT;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Ljavax/annotation/ParametersAreNonnullByDefault;
.end annotation


# instance fields
.field private final dEa:Lio/requery/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/a<",
            "TT;>;"
        }
    .end annotation
.end field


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

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/a;

    iput-object p1, p0, Ldef/brh;->dEa:Lio/requery/a;

    return-void
.end method

.method static synthetic a(Ldef/brh;)Lio/requery/a;
    .locals 0

    .line 48
    iget-object p0, p0, Ldef/brh;->dEa:Lio/requery/a;

    return-object p0
.end method

.method private static l(Lio/requery/query/al;)Lio/requery/query/element/k;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/al<",
            "+",
            "Lio/requery/query/aj<",
            "TE;>;>;)",
            "Lio/requery/query/element/k<",
            "Ldef/brj<",
            "TE;>;>;"
        }
    .end annotation

    .line 300
    check-cast p0, Lio/requery/query/element/k;

    .line 301
    new-instance v0, Ldef/brh$9;

    invoke-direct {v0}, Ldef/brh$9;-><init>()V

    invoke-virtual {p0, v0}, Lio/requery/query/element/k;->c(Ldef/bts;)Lio/requery/query/element/k;

    move-result-object p0

    return-object p0
.end method

.method private static m(Lio/requery/query/al;)Lio/requery/query/element/k;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/al<",
            "+",
            "Lio/requery/query/an<",
            "TE;>;>;)",
            "Lio/requery/query/element/k<",
            "Ldef/brk<",
            "TE;>;>;"
        }
    .end annotation

    .line 311
    check-cast p0, Lio/requery/query/element/k;

    .line 312
    new-instance v0, Ldef/brh$10;

    invoke-direct {v0}, Ldef/brh$10;-><init>()V

    invoke-virtual {p0, v0}, Lio/requery/query/element/k;->c(Ldef/bts;)Lio/requery/query/element/k;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public A(Ljava/lang/Iterable;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lreactor/core/publisher/Mono<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 138
    new-instance v0, Ldef/brh$18;

    invoke-direct {v0, p0, p1}, Ldef/brh$18;-><init>(Ldef/brh;Ljava/lang/Iterable;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public B(Ljava/lang/Iterable;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lreactor/core/publisher/Mono<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 198
    new-instance v0, Ldef/brh$7;

    invoke-direct {v0, p0, p1}, Ldef/brh$7;-><init>(Ldef/brh;Ljava/lang/Iterable;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromRunnable(Ljava/lang/Runnable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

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
            "Ldef/brj<",
            "TE;>;>;"
        }
    .end annotation

    .line 250
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2}, Lio/requery/a;->a(Ljava/lang/Class;Ljava/util/Set;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brh;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brj<",
            "TE;>;>;"
        }
    .end annotation

    .line 244
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2}, Lio/requery/a;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brh;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brk<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 280
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->a([Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brh;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brj<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 223
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->a([Lio/requery/query/l;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brh;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public synthetic a(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1, p2}, Ldef/brh;->h(Ljava/lang/Object;[Lio/requery/meta/a;)Lreactor/core/publisher/Mono;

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

    .line 295
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    return-object v0
.end method

.method public aFU()Lio/requery/query/aw;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/aw<",
            "Ldef/brk<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 233
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v0}, Lio/requery/a;->aFU()Lio/requery/query/aw;

    move-result-object v0

    invoke-static {v0}, Ldef/brh;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

    move-result-object v0

    return-object v0
.end method

.method public aFV()Lio/requery/query/h;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/h<",
            "Ldef/brk<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 238
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v0}, Lio/requery/a;->aFV()Lio/requery/query/h;

    move-result-object v0

    invoke-static {v0}, Ldef/brh;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brj<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 255
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->ah(Ljava/lang/Class;)Lio/requery/query/t;

    move-result-object p1

    invoke-static {p1}, Ldef/brh;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brk<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 265
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->ai(Ljava/lang/Class;)Lio/requery/query/aw;

    move-result-object p1

    invoke-static {p1}, Ldef/brh;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brk<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 270
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->aj(Ljava/lang/Class;)Lio/requery/query/h;

    move-result-object p1

    invoke-static {p1}, Ldef/brh;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brk<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 275
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->ak(Ljava/lang/Class;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brh;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brj<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 260
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2}, Lio/requery/a;->b(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/s;

    move-result-object p1

    invoke-static {p1}, Ldef/brh;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1, p2}, Ldef/brh;->e(Ljava/lang/Iterable;Ljava/lang/Class;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1, p2}, Ldef/brh;->e(Ljava/lang/Iterable;[Lio/requery/meta/a;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1, p2}, Ldef/brh;->e(Ljava/lang/Object;Ljava/lang/Class;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1, p2}, Ldef/brh;->i(Ljava/lang/Object;[Lio/requery/meta/a;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bo(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Ldef/brh;->cx(Ljava/lang/Object;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bp(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Ldef/brh;->cy(Ljava/lang/Object;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bq(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Ldef/brh;->cz(Ljava/lang/Object;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public synthetic br(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Ldef/brh;->cA(Ljava/lang/Object;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bs(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Ldef/brh;->cB(Ljava/lang/Object;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bu(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Ldef/brh;->cC(Ljava/lang/Object;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public cA(Ljava/lang/Object;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lreactor/core/publisher/Mono<",
            "TE;>;"
        }
    .end annotation

    .line 148
    new-instance v0, Ldef/brh$2;

    invoke-direct {v0, p0, p1}, Ldef/brh$2;-><init>(Ldef/brh;Ljava/lang/Object;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public cB(Ljava/lang/Object;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lreactor/core/publisher/Mono<",
            "TE;>;"
        }
    .end annotation

    .line 178
    new-instance v0, Ldef/brh$5;

    invoke-direct {v0, p0, p1}, Ldef/brh$5;-><init>(Ldef/brh;Ljava/lang/Object;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public cC(Ljava/lang/Object;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lreactor/core/publisher/Mono<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 188
    new-instance v0, Ldef/brh$6;

    invoke-direct {v0, p0, p1}, Ldef/brh$6;-><init>(Ldef/brh;Ljava/lang/Object;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromRunnable(Ljava/lang/Runnable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 1

    .line 218
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v0}, Lio/requery/a;->close()V

    return-void
.end method

.method public cx(Ljava/lang/Object;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lreactor/core/publisher/Mono<",
            "TE;>;"
        }
    .end annotation

    .line 58
    new-instance v0, Ldef/brh$1;

    invoke-direct {v0, p0, p1}, Ldef/brh$1;-><init>(Ldef/brh;Ljava/lang/Object;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public cy(Ljava/lang/Object;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lreactor/core/publisher/Mono<",
            "TE;>;"
        }
    .end annotation

    .line 98
    new-instance v0, Ldef/brh$14;

    invoke-direct {v0, p0, p1}, Ldef/brh$14;-><init>(Ldef/brh;Ljava/lang/Object;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public cz(Ljava/lang/Object;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lreactor/core/publisher/Mono<",
            "TE;>;"
        }
    .end annotation

    .line 128
    new-instance v0, Ldef/brh$17;

    invoke-direct {v0, p0, p1}, Ldef/brh$17;-><init>(Ldef/brh;Ljava/lang/Object;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public synthetic d(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;
    .locals 0

    .line 47
    invoke-virtual {p0, p1, p2, p3}, Ldef/brh;->f(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ldef/brj;

    move-result-object p1

    return-object p1
.end method

.method public synthetic d(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1, p2}, Ldef/brh;->k(Ljava/lang/Class;Ljava/lang/Object;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public e(Ljava/lang/Iterable;Ljava/lang/Class;)Lreactor/core/publisher/Mono;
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
            "Lreactor/core/publisher/Mono<",
            "Ljava/lang/Iterable<",
            "TK;>;>;"
        }
    .end annotation

    .line 88
    new-instance v0, Ldef/brh$13;

    invoke-direct {v0, p0, p1, p2}, Ldef/brh$13;-><init>(Ldef/brh;Ljava/lang/Iterable;Ljava/lang/Class;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public varargs e(Ljava/lang/Iterable;[Lio/requery/meta/a;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lreactor/core/publisher/Mono<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 168
    new-instance v0, Ldef/brh$4;

    invoke-direct {v0, p0, p1, p2}, Ldef/brh$4;-><init>(Ldef/brh;Ljava/lang/Iterable;[Lio/requery/meta/a;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public e(Ljava/lang/Object;Ljava/lang/Class;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "E:TT;>(TE;",
            "Ljava/lang/Class<",
            "TK;>;)",
            "Lreactor/core/publisher/Mono<",
            "TK;>;"
        }
    .end annotation

    .line 78
    new-instance v0, Ldef/brh$12;

    invoke-direct {v0, p0, p1, p2}, Ldef/brh$12;-><init>(Ldef/brh;Ljava/lang/Object;Ljava/lang/Class;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public varargs f(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ldef/brj;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Ldef/brj<",
            "TE;>;"
        }
    .end annotation

    .line 290
    new-instance v0, Ldef/brj;

    iget-object v1, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v1, p1, p2, p3}, Lio/requery/a;->d(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;

    move-result-object p1

    invoke-direct {v0, p1}, Ldef/brj;-><init>(Lio/requery/query/aj;)V

    return-object v0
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
            "Ldef/brj<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 228
    iget-object v0, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->g(Ljava/util/Set;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brh;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public varargs h(Ljava/lang/Object;[Lio/requery/meta/a;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lreactor/core/publisher/Mono<",
            "TE;>;"
        }
    .end annotation

    .line 108
    new-instance v0, Ldef/brh$15;

    invoke-direct {v0, p0, p1, p2}, Ldef/brh$15;-><init>(Ldef/brh;Ljava/lang/Object;[Lio/requery/meta/a;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public synthetic i(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Ldef/brh;->y(Ljava/lang/Iterable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public varargs i(Ljava/lang/Object;[Lio/requery/meta/a;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lreactor/core/publisher/Mono<",
            "TE;>;"
        }
    .end annotation

    .line 158
    new-instance v0, Ldef/brh$3;

    invoke-direct {v0, p0, p1, p2}, Ldef/brh$3;-><init>(Ldef/brh;Ljava/lang/Object;[Lio/requery/meta/a;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public synthetic j(Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;
    .locals 0

    .line 47
    invoke-virtual {p0, p1, p2}, Ldef/brh;->l(Ljava/lang/String;[Ljava/lang/Object;)Ldef/brj;

    move-result-object p1

    return-object p1
.end method

.method public synthetic j(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Ldef/brh;->z(Ljava/lang/Iterable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public synthetic k(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Ldef/brh;->A(Ljava/lang/Iterable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public k(Ljava/lang/Class;Ljava/lang/Object;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;K:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;TK;)",
            "Lreactor/core/publisher/Mono<",
            "TE;>;"
        }
    .end annotation

    .line 208
    new-instance v0, Ldef/brh$8;

    invoke-direct {v0, p0, p1, p2}, Ldef/brh$8;-><init>(Ldef/brh;Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public varargs l(Ljava/lang/String;[Ljava/lang/Object;)Ldef/brj;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Ldef/brj<",
            "Lio/requery/query/au;",
            ">;"
        }
    .end annotation

    .line 285
    new-instance v0, Ldef/brj;

    iget-object v1, p0, Ldef/brh;->dEa:Lio/requery/a;

    invoke-interface {v1, p1, p2}, Lio/requery/a;->j(Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;

    move-result-object p1

    invoke-direct {v0, p1}, Ldef/brj;-><init>(Lio/requery/query/aj;)V

    return-object v0
.end method

.method public synthetic l(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Ldef/brh;->B(Ljava/lang/Iterable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public y(Ljava/lang/Iterable;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lreactor/core/publisher/Mono<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 68
    new-instance v0, Ldef/brh$11;

    invoke-direct {v0, p0, p1}, Ldef/brh$11;-><init>(Ldef/brh;Ljava/lang/Iterable;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method

.method public z(Ljava/lang/Iterable;)Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lreactor/core/publisher/Mono<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 118
    new-instance v0, Ldef/brh$16;

    invoke-direct {v0, p0, p1}, Ldef/brh$16;-><init>(Ldef/brh;Ljava/lang/Iterable;)V

    invoke-static {v0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object p1

    return-object p1
.end method
