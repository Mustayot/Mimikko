.class Ldef/brr;
.super Ldef/brq;
.source "SingleEntityStoreFromBlocking.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/brq<",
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

    .line 57
    invoke-direct {p0}, Ldef/brq;-><init>()V

    .line 58
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/a;

    iput-object p1, p0, Ldef/brr;->dEa:Lio/requery/a;

    return-void
.end method

.method static synthetic a(Ldef/brr;)Lio/requery/a;
    .locals 0

    .line 53
    iget-object p0, p0, Ldef/brr;->dEa:Lio/requery/a;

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
            "Ldef/brn<",
            "TE;>;>;"
        }
    .end annotation

    .line 319
    check-cast p0, Lio/requery/query/element/k;

    .line 320
    new-instance v0, Ldef/brr$10;

    invoke-direct {v0}, Ldef/brr$10;-><init>()V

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
            "Ldef/bro<",
            "TE;>;>;"
        }
    .end annotation

    .line 330
    check-cast p0, Lio/requery/query/element/k;

    .line 331
    new-instance v0, Ldef/brr$11;

    invoke-direct {v0}, Ldef/brr$11;-><init>()V

    invoke-virtual {p0, v0}, Lio/requery/query/element/k;->c(Ldef/bts;)Lio/requery/query/element/k;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public C(Ljava/lang/Iterable;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lrx/Single<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 73
    new-instance v0, Ldef/brr$12;

    invoke-direct {v0, p0, p1}, Ldef/brr$12;-><init>(Ldef/brr;Ljava/lang/Iterable;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public D(Ljava/lang/Iterable;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lrx/Single<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 124
    new-instance v0, Ldef/brr$17;

    invoke-direct {v0, p0, p1}, Ldef/brr$17;-><init>(Ldef/brr;Ljava/lang/Iterable;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public E(Ljava/lang/Iterable;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lrx/Single<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 144
    new-instance v0, Ldef/brr$19;

    invoke-direct {v0, p0, p1}, Ldef/brr$19;-><init>(Ldef/brr;Ljava/lang/Iterable;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public F(Ljava/lang/Iterable;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lrx/Single<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 206
    new-instance v0, Ldef/brr$7;

    invoke-direct {v0, p0, p1}, Ldef/brr$7;-><init>(Ldef/brr;Ljava/lang/Iterable;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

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
            "Ldef/brn<",
            "TE;>;>;"
        }
    .end annotation

    .line 259
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2}, Lio/requery/a;->a(Ljava/lang/Class;Ljava/util/Set;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brr;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brn<",
            "TE;>;>;"
        }
    .end annotation

    .line 253
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2}, Lio/requery/a;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brr;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/bro<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 289
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->a([Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brr;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brn<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 232
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->a([Lio/requery/query/l;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brr;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public synthetic a(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1, p2}, Ldef/brr;->j(Ljava/lang/Object;[Lio/requery/meta/a;)Lrx/Single;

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

    .line 304
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    return-object v0
.end method

.method public aFU()Lio/requery/query/aw;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/aw<",
            "Ldef/bro<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 242
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v0}, Lio/requery/a;->aFU()Lio/requery/query/aw;

    move-result-object v0

    invoke-static {v0}, Ldef/brr;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

    move-result-object v0

    return-object v0
.end method

.method public aFV()Lio/requery/query/h;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/h<",
            "Ldef/bro<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 247
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v0}, Lio/requery/a;->aFV()Lio/requery/query/h;

    move-result-object v0

    invoke-static {v0}, Ldef/brr;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brn<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 264
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->ah(Ljava/lang/Class;)Lio/requery/query/t;

    move-result-object p1

    invoke-static {p1}, Ldef/brr;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/bro<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 274
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->ai(Ljava/lang/Class;)Lio/requery/query/aw;

    move-result-object p1

    invoke-static {p1}, Ldef/brr;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/bro<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 279
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->aj(Ljava/lang/Class;)Lio/requery/query/h;

    move-result-object p1

    invoke-static {p1}, Ldef/brr;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/bro<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 284
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->ak(Ljava/lang/Class;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brr;->m(Lio/requery/query/al;)Lio/requery/query/element/k;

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
            "Ldef/brn<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 269
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v0, p1, p2}, Lio/requery/a;->b(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/s;

    move-result-object p1

    invoke-static {p1}, Ldef/brr;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1, p2}, Ldef/brr;->f(Ljava/lang/Iterable;Ljava/lang/Class;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1, p2}, Ldef/brr;->f(Ljava/lang/Iterable;[Lio/requery/meta/a;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1, p2}, Ldef/brr;->f(Ljava/lang/Object;Ljava/lang/Class;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1, p2}, Ldef/brr;->k(Ljava/lang/Object;[Lio/requery/meta/a;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bo(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1}, Ldef/brr;->cF(Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bp(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1}, Ldef/brr;->cG(Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bq(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1}, Ldef/brr;->cH(Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic br(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1}, Ldef/brr;->cI(Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bs(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1}, Ldef/brr;->cJ(Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bu(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1}, Ldef/brr;->cK(Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public cF(Ljava/lang/Object;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .line 63
    new-instance v0, Ldef/brr$1;

    invoke-direct {v0, p0, p1}, Ldef/brr$1;-><init>(Ldef/brr;Ljava/lang/Object;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public cG(Ljava/lang/Object;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .line 104
    new-instance v0, Ldef/brr$15;

    invoke-direct {v0, p0, p1}, Ldef/brr$15;-><init>(Ldef/brr;Ljava/lang/Object;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public cH(Ljava/lang/Object;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .line 134
    new-instance v0, Ldef/brr$18;

    invoke-direct {v0, p0, p1}, Ldef/brr$18;-><init>(Ldef/brr;Ljava/lang/Object;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public cI(Ljava/lang/Object;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .line 154
    new-instance v0, Ldef/brr$2;

    invoke-direct {v0, p0, p1}, Ldef/brr$2;-><init>(Ldef/brr;Ljava/lang/Object;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public cJ(Ljava/lang/Object;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .line 185
    new-instance v0, Ldef/brr$5;

    invoke-direct {v0, p0, p1}, Ldef/brr$5;-><init>(Ldef/brr;Ljava/lang/Object;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public cK(Ljava/lang/Object;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lrx/Single<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 195
    new-instance v0, Ldef/brr$6;

    invoke-direct {v0, p0, p1}, Ldef/brr$6;-><init>(Ldef/brr;Ljava/lang/Object;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 1

    .line 227
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v0}, Lio/requery/a;->close()V

    return-void
.end method

.method public synthetic d(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;
    .locals 0

    .line 52
    invoke-virtual {p0, p1, p2, p3}, Ldef/brr;->g(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ldef/brn;

    move-result-object p1

    return-object p1
.end method

.method public synthetic d(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1, p2}, Ldef/brr;->l(Ljava/lang/Class;Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public e(Ldef/bts;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bts<",
            "Lio/requery/a<",
            "TT;>;TR;>;)",
            "Lrx/Single<",
            "TR;>;"
        }
    .end annotation

    .line 309
    new-instance v0, Ldef/brr$9;

    invoke-direct {v0, p0, p1}, Ldef/brr$9;-><init>(Ldef/brr;Ldef/bts;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public f(Ljava/lang/Iterable;Ljava/lang/Class;)Lrx/Single;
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
            "Lrx/Single<",
            "Ljava/lang/Iterable<",
            "TK;>;>;"
        }
    .end annotation

    .line 94
    new-instance v0, Ldef/brr$14;

    invoke-direct {v0, p0, p1, p2}, Ldef/brr$14;-><init>(Ldef/brr;Ljava/lang/Iterable;Ljava/lang/Class;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public varargs f(Ljava/lang/Iterable;[Lio/requery/meta/a;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lrx/Single<",
            "Ljava/lang/Iterable<",
            "TE;>;>;"
        }
    .end annotation

    .line 175
    new-instance v0, Ldef/brr$4;

    invoke-direct {v0, p0, p1, p2}, Ldef/brr$4;-><init>(Ldef/brr;Ljava/lang/Iterable;[Lio/requery/meta/a;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public f(Ljava/lang/Object;Ljava/lang/Class;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "E:TT;>(TE;",
            "Ljava/lang/Class<",
            "TK;>;)",
            "Lrx/Single<",
            "TK;>;"
        }
    .end annotation

    .line 83
    new-instance v0, Ldef/brr$13;

    invoke-direct {v0, p0, p1, p2}, Ldef/brr$13;-><init>(Ldef/brr;Ljava/lang/Object;Ljava/lang/Class;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public varargs g(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ldef/brn;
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
            "Ldef/brn<",
            "TE;>;"
        }
    .end annotation

    .line 299
    new-instance v0, Ldef/brn;

    iget-object v1, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v1, p1, p2, p3}, Lio/requery/a;->d(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;

    move-result-object p1

    invoke-direct {v0, p1}, Ldef/brn;-><init>(Lio/requery/query/aj;)V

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
            "Ldef/brn<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 237
    iget-object v0, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v0, p1}, Lio/requery/a;->g(Ljava/util/Set;)Lio/requery/query/aq;

    move-result-object p1

    invoke-static {p1}, Ldef/brr;->l(Lio/requery/query/al;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public synthetic i(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1}, Ldef/brr;->C(Ljava/lang/Iterable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic j(Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;
    .locals 0

    .line 52
    invoke-virtual {p0, p1, p2}, Ldef/brr;->m(Ljava/lang/String;[Ljava/lang/Object;)Ldef/brn;

    move-result-object p1

    return-object p1
.end method

.method public synthetic j(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1}, Ldef/brr;->D(Ljava/lang/Iterable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public varargs j(Ljava/lang/Object;[Lio/requery/meta/a;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .line 114
    new-instance v0, Ldef/brr$16;

    invoke-direct {v0, p0, p1, p2}, Ldef/brr$16;-><init>(Ldef/brr;Ljava/lang/Object;[Lio/requery/meta/a;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic k(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1}, Ldef/brr;->E(Ljava/lang/Iterable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public varargs k(Ljava/lang/Object;[Lio/requery/meta/a;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .line 164
    new-instance v0, Ldef/brr$3;

    invoke-direct {v0, p0, p1, p2}, Ldef/brr$3;-><init>(Ldef/brr;Ljava/lang/Object;[Lio/requery/meta/a;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic l(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 52
    invoke-virtual {p0, p1}, Ldef/brr;->F(Ljava/lang/Iterable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public l(Ljava/lang/Class;Ljava/lang/Object;)Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;K:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;TK;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .line 217
    new-instance v0, Ldef/brr$8;

    invoke-direct {v0, p0, p1, p2}, Ldef/brr$8;-><init>(Ldef/brr;Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-static {v0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public varargs m(Ljava/lang/String;[Ljava/lang/Object;)Ldef/brn;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Ldef/brn<",
            "Lio/requery/query/au;",
            ">;"
        }
    .end annotation

    .line 294
    new-instance v0, Ldef/brn;

    iget-object v1, p0, Ldef/brr;->dEa:Lio/requery/a;

    invoke-interface {v1, p1, p2}, Lio/requery/a;->j(Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;

    move-result-object p1

    invoke-direct {v0, p1}, Ldef/brn;-><init>(Lio/requery/query/aj;)V

    return-object v0
.end method
