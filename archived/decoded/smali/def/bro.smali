.class public Ldef/bro;
.super Lio/requery/query/ao;
.source "RxScalar.java"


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
.method public aJv()Lrx/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lrx/Single<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckReturnValue;
    .end annotation

    .line 43
    invoke-static {p0}, Lrx/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lrx/Single;

    move-result-object v0

    return-object v0
.end method
