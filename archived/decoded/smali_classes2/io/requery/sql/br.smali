.class Lio/requery/sql/br;
.super Lio/requery/sql/as;
.source "UpdateOperation.java"

# interfaces
.implements Lio/requery/query/element/l;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/as;",
        "Lio/requery/query/element/l<",
        "Lio/requery/query/an<",
        "Ljava/lang/Integer;",
        ">;>;"
    }
.end annotation


# direct methods
.method constructor <init>(Lio/requery/sql/bb;)V
    .locals 1

    const/4 v0, 0x0

    .line 39
    invoke-direct {p0, p1, v0}, Lio/requery/sql/as;-><init>(Lio/requery/sql/bb;Lio/requery/sql/ad;)V

    return-void
.end method

.method constructor <init>(Lio/requery/sql/bb;Lio/requery/sql/ad;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Lio/requery/sql/as;-><init>(Lio/requery/sql/bb;Lio/requery/sql/ad;)V

    return-void
.end method


# virtual methods
.method public synthetic a(Lio/requery/query/element/k;)Ljava/lang/Object;
    .locals 0

    .line 36
    invoke-virtual {p0, p1}, Lio/requery/sql/br;->c(Lio/requery/query/element/k;)Lio/requery/query/an;

    move-result-object p1

    return-object p1
.end method

.method public c(Lio/requery/query/element/k;)Lio/requery/query/an;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/element/k<",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;)",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 48
    new-instance v0, Lio/requery/sql/br$1;

    iget-object v1, p0, Lio/requery/sql/br;->dJE:Lio/requery/sql/bb;

    invoke-interface {v1}, Lio/requery/sql/bb;->aJW()Ljava/util/concurrent/Executor;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lio/requery/sql/br$1;-><init>(Lio/requery/sql/br;Ljava/util/concurrent/Executor;Lio/requery/query/element/k;)V

    return-object v0
.end method
