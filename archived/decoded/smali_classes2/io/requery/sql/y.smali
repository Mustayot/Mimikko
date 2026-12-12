.class abstract Lio/requery/sql/y;
.super Lio/requery/sql/br;
.source "EntityUpdateOperation.java"


# direct methods
.method constructor <init>(Lio/requery/sql/bb;Lio/requery/sql/ad;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Lio/requery/sql/br;-><init>(Lio/requery/sql/bb;Lio/requery/sql/ad;)V

    return-void
.end method


# virtual methods
.method public abstract a(Ljava/sql/PreparedStatement;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation
.end method

.method public synthetic a(Lio/requery/query/element/k;)Ljava/lang/Object;
    .locals 0

    .line 32
    invoke-virtual {p0, p1}, Lio/requery/sql/y;->c(Lio/requery/query/element/k;)Lio/requery/query/an;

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

    .line 40
    new-instance v0, Lio/requery/sql/y$1;

    iget-object v1, p0, Lio/requery/sql/y;->dJE:Lio/requery/sql/bb;

    invoke-interface {v1}, Lio/requery/sql/bb;->aJW()Ljava/util/concurrent/Executor;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lio/requery/sql/y$1;-><init>(Lio/requery/sql/y;Ljava/util/concurrent/Executor;Lio/requery/query/element/k;)V

    return-object v0
.end method
