.class public abstract Ldef/brq;
.super Ljava/lang/Object;
.source "SingleEntityStore.java"

# interfaces
.implements Ldef/brm;
.implements Lio/requery/g;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/brm<",
        "TT;>;",
        "Lio/requery/g<",
        "TT;",
        "Lrx/Single<",
        "*>;>;"
    }
.end annotation

.annotation runtime Ljavax/annotation/ParametersAreNonnullByDefault;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract C(Ljava/lang/Iterable;)Lrx/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract D(Ljava/lang/Iterable;)Lrx/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract E(Ljava/lang/Iterable;)Lrx/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract F(Ljava/lang/Iterable;)Lrx/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public synthetic a(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1, p2}, Ldef/brq;->j(Ljava/lang/Object;[Lio/requery/meta/a;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1, p2}, Ldef/brq;->f(Ljava/lang/Iterable;Ljava/lang/Class;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1, p2}, Ldef/brq;->f(Ljava/lang/Iterable;[Lio/requery/meta/a;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1, p2}, Ldef/brq;->f(Ljava/lang/Object;Ljava/lang/Class;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1, p2}, Ldef/brq;->k(Ljava/lang/Object;[Lio/requery/meta/a;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bo(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1}, Ldef/brq;->cF(Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bp(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1}, Ldef/brq;->cG(Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bq(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1}, Ldef/brq;->cH(Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic br(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1}, Ldef/brq;->cI(Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bs(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1}, Ldef/brq;->cJ(Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bu(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1}, Ldef/brq;->cK(Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public abstract cF(Ljava/lang/Object;)Lrx/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract cG(Ljava/lang/Object;)Lrx/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract cH(Ljava/lang/Object;)Lrx/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract cI(Ljava/lang/Object;)Lrx/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract cJ(Ljava/lang/Object;)Lrx/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract cK(Ljava/lang/Object;)Lrx/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lrx/Single<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public synthetic d(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1, p2}, Ldef/brq;->l(Ljava/lang/Class;Ljava/lang/Object;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public abstract e(Ldef/bts;)Lrx/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract f(Ljava/lang/Iterable;Ljava/lang/Class;)Lrx/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public varargs abstract f(Ljava/lang/Iterable;[Lio/requery/meta/a;)Lrx/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract f(Ljava/lang/Object;Ljava/lang/Class;)Lrx/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public synthetic i(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1}, Ldef/brq;->C(Ljava/lang/Iterable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic j(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1}, Ldef/brq;->D(Ljava/lang/Iterable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public varargs abstract j(Ljava/lang/Object;[Lio/requery/meta/a;)Lrx/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public synthetic k(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1}, Ldef/brq;->E(Ljava/lang/Iterable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public varargs abstract k(Ljava/lang/Object;[Lio/requery/meta/a;)Lrx/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public synthetic l(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 41
    invoke-virtual {p0, p1}, Ldef/brq;->F(Ljava/lang/Iterable;)Lrx/Single;

    move-result-object p1

    return-object p1
.end method

.method public abstract l(Ljava/lang/Class;Ljava/lang/Object;)Lrx/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method
