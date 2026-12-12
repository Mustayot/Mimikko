.class public abstract Ldef/bra;
.super Ljava/lang/Object;
.source "ReactiveEntityStore.java"

# interfaces
.implements Ldef/brb;
.implements Lio/requery/g;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/brb<",
        "TT;>;",
        "Lio/requery/g<",
        "TT;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Ljavax/annotation/ParametersAreNonnullByDefault;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic a(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1, p2}, Ldef/bra;->f(Ljava/lang/Object;[Lio/requery/meta/a;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1, p2}, Ldef/bra;->d(Ljava/lang/Iterable;Ljava/lang/Class;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1, p2}, Ldef/bra;->d(Ljava/lang/Iterable;[Lio/requery/meta/a;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1, p2}, Ldef/bra;->d(Ljava/lang/Object;Ljava/lang/Class;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1, p2}, Ldef/bra;->g(Ljava/lang/Object;[Lio/requery/meta/a;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bo(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1}, Ldef/bra;->cr(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bp(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1}, Ldef/bra;->cs(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bq(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1}, Ldef/bra;->ct(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic br(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1}, Ldef/bra;->cu(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bs(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1}, Ldef/bra;->cv(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bu(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1}, Ldef/bra;->cw(Ljava/lang/Object;)Lio/reactivex/Completable;

    move-result-object p1

    return-object p1
.end method

.method public abstract cr(Ljava/lang/Object;)Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract cs(Ljava/lang/Object;)Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract ct(Ljava/lang/Object;)Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract cu(Ljava/lang/Object;)Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract cv(Ljava/lang/Object;)Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract cw(Ljava/lang/Object;)Lio/reactivex/Completable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Lio/reactivex/Completable;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract d(Ldef/bts;)Lio/reactivex/Single;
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
.end method

.method public abstract d(Ljava/lang/Iterable;Ljava/lang/Class;)Lio/reactivex/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public varargs abstract d(Ljava/lang/Iterable;[Lio/requery/meta/a;)Lio/reactivex/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract d(Ljava/lang/Object;Ljava/lang/Class;)Lio/reactivex/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public synthetic d(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1, p2}, Ldef/bra;->j(Ljava/lang/Class;Ljava/lang/Object;)Lio/reactivex/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public varargs abstract f(Ljava/lang/Object;[Lio/requery/meta/a;)Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public varargs abstract g(Ljava/lang/Object;[Lio/requery/meta/a;)Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public synthetic i(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1}, Ldef/bra;->u(Ljava/lang/Iterable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public abstract j(Ljava/lang/Class;Ljava/lang/Object;)Lio/reactivex/Maybe;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public synthetic j(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1}, Ldef/bra;->v(Ljava/lang/Iterable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic k(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1}, Ldef/bra;->w(Ljava/lang/Iterable;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public synthetic l(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 38
    invoke-virtual {p0, p1}, Ldef/bra;->x(Ljava/lang/Iterable;)Lio/reactivex/Completable;

    move-result-object p1

    return-object p1
.end method

.method public abstract u(Ljava/lang/Iterable;)Lio/reactivex/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract v(Ljava/lang/Iterable;)Lio/reactivex/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract w(Ljava/lang/Iterable;)Lio/reactivex/Single;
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

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method

.method public abstract x(Ljava/lang/Iterable;)Lio/reactivex/Completable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Lio/reactivex/Completable;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation
.end method
