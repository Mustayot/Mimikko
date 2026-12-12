.class public Ldef/brn;
.super Lio/requery/query/ak;
.source "RxResult.java"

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

    .line 38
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

    .line 67
    iget-object v0, p0, Ldef/brn;->dGi:Lio/requery/query/aj;

    check-cast v0, Lio/requery/am;

    invoke-interface {v0, p1}, Lio/requery/am;->a(Ldef/btu;)V

    return-void
.end method

.method public aIz()Lio/requery/query/element/k;
    .locals 1

    .line 72
    iget-object v0, p0, Ldef/brn;->dGi:Lio/requery/query/aj;

    check-cast v0, Lio/requery/query/element/m;

    invoke-interface {v0}, Lio/requery/query/element/m;->aIz()Lio/requery/query/element/k;

    move-result-object v0

    return-object v0
.end method

.method public aJt()Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lrx/Observable<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 49
    new-instance v0, Ldef/brl;

    invoke-direct {v0, p0}, Ldef/brl;-><init>(Lio/requery/query/aj;)V

    invoke-static {v0}, Lrx/Observable;->create(Lrx/Observable$OnSubscribe;)Lrx/Observable;

    move-result-object v0

    return-object v0
.end method

.method public aJu()Lrx/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lrx/Observable<",
            "Ldef/brn<",
            "TE;>;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 62
    invoke-static {p0}, Ldef/brp;->a(Ldef/brn;)Lrx/Observable;

    move-result-object v0

    return-object v0
.end method
