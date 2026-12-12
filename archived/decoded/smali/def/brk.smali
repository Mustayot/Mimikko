.class public Ldef/brk;
.super Lio/requery/query/ao;
.source "ReactorScalar.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/query/ao<",
        "TE;>;"
    }
.end annotation


# direct methods
.method constructor <init>(Lio/requery/query/an;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/an<",
            "TE;>;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1}, Lio/requery/query/ao;-><init>(Lio/requery/query/an;)V

    return-void
.end method


# virtual methods
.method public aJs()Lreactor/core/publisher/Mono;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lreactor/core/publisher/Mono<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 43
    invoke-static {p0}, Lreactor/core/publisher/Mono;->fromCallable(Ljava/util/concurrent/Callable;)Lreactor/core/publisher/Mono;

    move-result-object v0

    return-object v0
.end method
