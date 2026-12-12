.class public Ldef/brd;
.super Lio/requery/query/ao;
.source "ReactiveScalar.java"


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

    .line 32
    invoke-direct {p0, p1}, Lio/requery/query/ao;-><init>(Lio/requery/query/an;)V

    return-void
.end method


# virtual methods
.method public aJn()Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 42
    invoke-static {p0}, Lio/reactivex/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/Single;

    move-result-object v0

    return-object v0
.end method
