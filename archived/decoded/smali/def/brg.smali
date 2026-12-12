.class Ldef/brg;
.super Ldef/bra;
.source "WrappedEntityStore.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/bra<",
        "TT;>;"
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
.method constructor <init>(Lio/requery/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/a<",
            "TT;>;)V"
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Ldef/bra;-><init>()V

    .line 59
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/a;

    iput-object p1, p0, Ldef/brg;->dEa:Lio/requery/a;

    return-void
.end method

.method static synthetic a(Ldef/brg;)Lio/requery/a;
    .locals 0

    .line 54
    iget-object p0, p0, Ldef/brg;->dEa:Lio/requery/a;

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
            "Ldef/brc<",
            "TE;>;>;"
        }
    .end annotation

    .line 322
    check-cast p0, Lio/requery/query/element/k;

    .line 323
    new-instance v0, Ldef/brg$10;

    invoke-direct {v0}, Ldef/brg$10;-><init>()V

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
            "Ldef/brd<",
            "TE;>;>;"
        }
    .end annotation

    .line 333
    check-cast p0, Lio/requery/query/element/k;

    .line 334
    new-instance v0, Ldef/brg$11;

    invoke-direct {v0}, Ldef/brg$11;-><init>()V

    invoke-virtual {p0, v0}, Lio/requery/query/element/k;->c(Ldef/bts;)Lio/requery/query/element/k;

    move-result-object p0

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
            "Ldef/brc<",
            "TE;>;>;"
        }
    .end annotation

    .line 261
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2}, Lio/requery/a;->a(Ljava/lang/Class;Ljava/util/Set;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brg;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brc<",
            "TE;>;>;"
        }
    .end annotation

    .line 255
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2}, Lio/requery/a;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brg;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brd<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 291
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->a([Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brg;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brc<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 234
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->a([Lio/requery/query/l;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brg;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public synthetic a(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1, p2}, Ldef/brg;->f(Ljava/lang/Object;[Lio/requery/meta/a;)Lio/reactivex/Single;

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

    .line 306
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    return-object v0
.end method

.method public aFU()Lio/requery/query/aw;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/aw<",
            "Ldef/brd<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 244
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v0}, Lio/requery/a;->aFU()Lio/requery/query/aw;

    move-result-object v0

    invoke-static {v0}, Ldef/brg;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

    move-result-object v0

    return-object v0
.end method

.method public aFV()Lio/requery/query/h;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/h<",
            "Ldef/brd<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 249
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v0}, Lio/requery/a;->aFV()Lio/requery/query/h;

    move-result-object v0

    invoke-static {v0}, Ldef/brg;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brc<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 266
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->ah(Ljava/lang/Class;)Lio/requery/query/t;

    move-result-object p1

    invoke-static {p1}, Ldef/brg;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brd<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 276
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->ai(Ljava/lang/Class;)Lio/requery/query/aw;

    move-result-object p1

    invoke-static {p1}, Ldef/brg;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brd<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 281
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->aj(Ljava/lang/Class;)Lio/requery/query/h;

    move-result-object p1

    invoke-static {p1}, Ldef/brg;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brd<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 286
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->ak(Ljava/lang/Class;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brg;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brc<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 271
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2}, Lio/requery/a;->b(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/s;

    move-result-object p1

    invoke-static {p1}, Ldef/brg;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1, p2}, Ldef/brg;->d(Ljava/lang/Iterable;Ljava/lang/Class;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1, p2}, Ldef/brg;->d(Ljava/lang/Iterable;[Lio/requery/meta/a;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1, p2}, Ldef/brg;->d(Ljava/lang/Object;Ljava/lang/Class;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1, p2}, Ldef/brg;->g(Ljava/lang/Object;[Lio/requery/meta/a;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bo(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1}, Ldef/brg;->cr(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bp(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1}, Ldef/brg;->cs(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bq(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1}, Ldef/brg;->ct(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic br(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1}, Ldef/brg;->cu(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bs(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1}, Ldef/brg;->cv(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bu(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1}, Ldef/brg;->cw(Ljava/lang/Object;)Lio/reactivex/Completable;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 1

    .line 229
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v0}, Lio/requery/a;->close()V

    return-void
.end method

.method public cr(Ljava/lang/Object;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .line 64
    new-instance v0, Ldef/brg$1;

    invoke-direct {v0, p0, p1}, Ldef/brg$1;-><init>(Ldef/brg;Ljava/lang/Object;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public cs(Ljava/lang/Object;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .line 105
    new-instance v0, Ldef/brg$15;

    invoke-direct {v0, p0, p1}, Ldef/brg$15;-><init>(Ldef/brg;Ljava/lang/Object;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public ct(Ljava/lang/Object;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .line 135
    new-instance v0, Ldef/brg$18;

    invoke-direct {v0, p0, p1}, Ldef/brg$18;-><init>(Ldef/brg;Ljava/lang/Object;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public cu(Ljava/lang/Object;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .line 155
    new-instance v0, Ldef/brg$2;

    invoke-direct {v0, p0, p1}, Ldef/brg$2;-><init>(Ldef/brg;Ljava/lang/Object;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public cv(Ljava/lang/Object;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .line 187
    new-instance v0, Ldef/brg$5;

    invoke-direct {v0, p0, p1}, Ldef/brg$5;-><init>(Ldef/brg;Ljava/lang/Object;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public cw(Ljava/lang/Object;)Lio/reactivex/Completable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lio/reactivex/Completable;"
        }
    .end annotation

    .line 197
    new-instance v0, Ldef/brg$6;

    invoke-direct {v0, p0, p1}, Ldef/brg$6;-><init>(Ldef/brg;Ljava/lang/Object;)V

    invoke-static {v0}, Lio/reactivex/Completable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Completable;

    move-result-object p1

    return-object p1
.end method

.method public d(Ldef/bts;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bts<",
            "Lio/requery/a<",
            "TT;>;TR;>;)",
            "Lio/reactivex/Single<",
            "TR;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 312
    new-instance v0, Ldef/brg$9;

    invoke-direct {v0, p0, p1}, Ldef/brg$9;-><init>(Ldef/brg;Ldef/bts;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public d(Ljava/lang/Iterable;Ljava/lang/Class;)Lio/reactivex/Single;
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
            "Lio/reactivex/Single<",
            "Ljava/lang/Iterable<",
            "TK;>;>;"
        }
    .end annotation

    .line 95
    new-instance v0, Ldef/brg$14;

    invoke-direct {v0, p0, p1, p2}, Ldef/brg$14;-><init>(Ldef/brg;Ljava/lang/Iterable;Ljava/lang/Class;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public varargs d(Ljava/lang/Iterable;[Lio/requery/meta/a;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lio/reactivex/Single<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 177
    new-instance v0, Ldef/brg$4;

    invoke-direct {v0, p0, p1, p2}, Ldef/brg$4;-><init>(Ldef/brg;Ljava/lang/Iterable;[Lio/requery/meta/a;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public d(Ljava/lang/Object;Ljava/lang/Class;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "E:TT;>(TE;",
            "Ljava/lang/Class<",
            "TK;>;)",
            "Lio/reactivex/Single<",
            "TK;>;"
        }
    .end annotation

    .line 84
    new-instance v0, Ldef/brg$13;

    invoke-direct {v0, p0, p1, p2}, Ldef/brg$13;-><init>(Ldef/brg;Ljava/lang/Object;Ljava/lang/Class;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic d(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;
    .locals 0

    .line 53
    invoke-virtual {p0, p1, p2, p3}, Ldef/brg;->e(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ldef/brc;

    move-result-object p1

    return-object p1
.end method

.method public synthetic d(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1, p2}, Ldef/brg;->j(Ljava/lang/Class;Ljava/lang/Object;)Lio/reactivex/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public varargs e(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ldef/brc;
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
            "Ldef/brc<",
            "TE;>;"
        }
    .end annotation

    .line 301
    new-instance v0, Ldef/brc;

    iget-object v1, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v1, p1, p2, p3}, Lio/requery/a;->d(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;

    move-result-object p1

    invoke-direct {v0, p1}, Ldef/brc;-><init>(Lio/requery/query/aj;)V

    return-object v0
.end method

.method public varargs f(Ljava/lang/Object;[Lio/requery/meta/a;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .line 115
    new-instance v0, Ldef/brg$16;

    invoke-direct {v0, p0, p1, p2}, Ldef/brg$16;-><init>(Ldef/brg;Ljava/lang/Object;[Lio/requery/meta/a;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public varargs g(Ljava/lang/Object;[Lio/requery/meta/a;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .line 166
    new-instance v0, Ldef/brg$3;

    invoke-direct {v0, p0, p1, p2}, Ldef/brg$3;-><init>(Ldef/brg;Ljava/lang/Object;[Lio/requery/meta/a;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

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
            "Ldef/brc<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 239
    iget-object v0, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->g(Ljava/util/Set;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brg;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public synthetic i(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1}, Ldef/brg;->u(Ljava/lang/Iterable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public j(Ljava/lang/Class;Ljava/lang/Object;)Lio/reactivex/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;K:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;TK;)",
            "Lio/reactivex/Maybe<",
            "TE;>;"
        }
    .end annotation

    .line 219
    new-instance v0, Ldef/brg$8;

    invoke-direct {v0, p0, p1, p2}, Ldef/brg$8;-><init>(Ldef/brg;Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-static {v0}, Lio/reactivex/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public synthetic j(Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;
    .locals 0

    .line 53
    invoke-virtual {p0, p1, p2}, Ldef/brg;->k(Ljava/lang/String;[Ljava/lang/Object;)Ldef/brc;

    move-result-object p1

    return-object p1
.end method

.method public synthetic j(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1}, Ldef/brg;->v(Ljava/lang/Iterable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public varargs k(Ljava/lang/String;[Ljava/lang/Object;)Ldef/brc;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Ldef/brc<",
            "Lio/requery/query/au;",
            ">;"
        }
    .end annotation

    .line 296
    new-instance v0, Ldef/brc;

    iget-object v1, p0, Ldef/brg;->dEa:Lio/requery/a;

    invoke-interface {v1, p1, p2}, Lio/requery/a;->j(Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;

    move-result-object p1

    invoke-direct {v0, p1}, Ldef/brc;-><init>(Lio/requery/query/aj;)V

    return-object v0
.end method

.method public synthetic k(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1}, Ldef/brg;->w(Ljava/lang/Iterable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic l(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-virtual {p0, p1}, Ldef/brg;->x(Ljava/lang/Iterable;)Lio/reactivex/Completable;

    move-result-object p1

    return-object p1
.end method

.method public u(Ljava/lang/Iterable;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lio/reactivex/Single<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 74
    new-instance v0, Ldef/brg$12;

    invoke-direct {v0, p0, p1}, Ldef/brg$12;-><init>(Ldef/brg;Ljava/lang/Iterable;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public v(Ljava/lang/Iterable;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lio/reactivex/Single<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 125
    new-instance v0, Ldef/brg$17;

    invoke-direct {v0, p0, p1}, Ldef/brg$17;-><init>(Ldef/brg;Ljava/lang/Iterable;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public w(Ljava/lang/Iterable;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lio/reactivex/Single<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 145
    new-instance v0, Ldef/brg$19;

    invoke-direct {v0, p0, p1}, Ldef/brg$19;-><init>(Ldef/brg;Ljava/lang/Iterable;)V

    invoke-static {v0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public x(Ljava/lang/Iterable;)Lio/reactivex/Completable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lio/reactivex/Completable;"
        }
    .end annotation

    .line 208
    new-instance v0, Ldef/brg$7;

    invoke-direct {v0, p0, p1}, Ldef/brg$7;-><init>(Ldef/brg;Ljava/lang/Iterable;)V

    invoke-static {v0}, Lio/reactivex/Completable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Completable;

    move-result-object p1

    return-object p1
.end method
