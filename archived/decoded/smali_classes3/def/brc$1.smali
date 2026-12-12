.class Ldef/brc$1;
.super Lio/reactivex/Flowable;
.source "ReactiveResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brc;->aJj()Lio/reactivex/Flowable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/reactivex/Flowable<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic dHi:Ldef/brc;


# direct methods
.method constructor <init>(Ldef/brc;)V
    .locals 0

    .line 53
    iput-object p1, p0, Ldef/brc$1;->dHi:Ldef/brc;

    invoke-direct {p0}, Lio/reactivex/Flowable;-><init>()V

    return-void
.end method


# virtual methods
.method protected subscribeActual(Ldef/ckg;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ckg<",
            "-TE;>;)V"
        }
    .end annotation

    .line 56
    new-instance v0, Ldef/bqz;

    iget-object v1, p0, Ldef/brc$1;->dHi:Ldef/brc;

    invoke-direct {v0, v1, p1}, Ldef/bqz;-><init>(Lio/requery/query/aj;Ldef/ckg;)V

    invoke-interface {p1, v0}, Ldef/ckg;->onSubscribe(Ldef/ckh;)V

    return-void
.end method
