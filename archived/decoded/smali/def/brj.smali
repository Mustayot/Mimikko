.class public Ldef/brj;
.super Lio/requery/query/ak;
.source "ReactorResult.java"

# interfaces
.implements Lio/requery/query/element/m;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/query/ak<",
        "TE;>;",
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
.method public aIz()Lio/requery/query/element/k;
    .locals 1

    .line 58
    iget-object v0, p0, Ldef/brj;->dGi:Lio/requery/query/aj;

    check-cast v0, Lio/requery/query/element/m;

    invoke-interface {v0}, Lio/requery/query/element/m;->aIz()Lio/requery/query/element/k;

    move-result-object v0

    return-object v0
.end method

.method public aJr()Lreactor/core/publisher/Flux;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lreactor/core/publisher/Flux<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 48
    new-instance v0, Ldef/brj$1;

    invoke-direct {v0, p0}, Ldef/brj$1;-><init>(Ldef/brj;)V

    invoke-static {v0}, Lreactor/core/publisher/Flux;->from(Lorg/reactivestreams/Publisher;)Lreactor/core/publisher/Flux;

    move-result-object v0

    return-object v0
.end method
