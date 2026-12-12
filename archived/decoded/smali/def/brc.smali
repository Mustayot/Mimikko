.class public Ldef/brc;
.super Lio/requery/query/ak;
.source "ReactiveResult.java"

# interfaces
.implements Lio/requery/am;
.implements Lio/requery/query/element/m;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/query/ak<",
        "TE;>;",
        "Lio/requery/am;",
        "Lio/requery/query/element/m;"
    }
.end annotation


# direct methods
.method constructor <init>(Lio/requery/query/aj;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/aj<",
            "TE;>;)V"
        }
    .end annotation

    .line 42
    invoke-direct {p0, p1}, Lio/requery/query/ak;-><init>(Lio/requery/query/aj;)V

    return-void
.end method


# virtual methods
.method public a(Ldef/btu;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/btu<",
            "Lio/requery/an;",
            ">;)V"
        }
    .end annotation

    .line 103
    iget-object v0, p0, Ldef/brc;->dGi:Lio/requery/query/aj;

    check-cast v0, Lio/requery/am;

    invoke-interface {v0, p1}, Lio/requery/am;->a(Ldef/btu;)V

    return-void
.end method

.method public aIz()Lio/requery/query/element/k;
    .locals 1

    .line 108
    iget-object v0, p0, Ldef/brc;->dGi:Lio/requery/query/aj;

    check-cast v0, Lio/requery/query/element/m;

    invoke-interface {v0}, Lio/requery/query/element/m;->aIz()Lio/requery/query/element/k;

    move-result-object v0

    return-object v0
.end method

.method public aJj()Lio/reactivex/Flowable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Flowable<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 53
    new-instance v0, Ldef/brc$1;

    invoke-direct {v0, p0}, Ldef/brc$1;-><init>(Ldef/brc;)V

    return-object v0
.end method

.method public aJk()Lio/reactivex/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Maybe<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 69
    new-instance v0, Ldef/brc$2;

    invoke-direct {v0, p0}, Ldef/brc$2;-><init>(Ldef/brc;)V

    invoke-static {v0}, Lio/reactivex/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Maybe;

    move-result-object v0

    return-object v0
.end method

.method public aJl()Lio/reactivex/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 85
    invoke-virtual {p0}, Ldef/brc;->aJj()Lio/reactivex/Flowable;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Flowable;->toObservable()Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public aJm()Lio/reactivex/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ldef/brc<",
            "TE;>;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 98
    invoke-static {p0}, Ldef/bre;->a(Ldef/brc;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method
