.class Lio/requery/sql/bp;
.super Ljava/lang/Object;
.source "TupleResultReader.java"

# interfaces
.implements Lio/requery/sql/ay;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/sql/ay<",
        "Lio/requery/query/au;",
        ">;"
    }
.end annotation


# instance fields
.field private final dJE:Lio/requery/sql/bb;


# direct methods
.method constructor <init>(Lio/requery/sql/bb;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/sql/bb;

    iput-object p1, p0, Lio/requery/sql/bp;->dJE:Lio/requery/sql/bb;

    return-void
.end method


# virtual methods
.method public synthetic a(Ljava/sql/ResultSet;Ljava/util/Set;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 28
    invoke-virtual {p0, p1, p2}, Lio/requery/sql/bp;->b(Ljava/sql/ResultSet;Ljava/util/Set;)Lio/requery/query/au;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/sql/ResultSet;Ljava/util/Set;)Lio/requery/query/au;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/sql/ResultSet;",
            "Ljava/util/Set<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;)",
            "Lio/requery/query/au;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 39
    new-instance v0, Lio/requery/query/ac;

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v1

    invoke-direct {v0, v1}, Lio/requery/query/ac;-><init>(I)V

    .line 41
    iget-object v1, p0, Lio/requery/sql/bp;->dJE:Lio/requery/sql/bb;

    invoke-interface {v1}, Lio/requery/sql/bb;->aJJ()Lio/requery/sql/ak;

    move-result-object v1

    .line 42
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v2, 0x1

    const/4 v3, 0x1

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/query/l;

    .line 43
    invoke-interface {v1, v4, p1, v3}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/ResultSet;I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v6, v3, -0x1

    .line 44
    invoke-virtual {v0, v6, v4, v5}, Lio/requery/query/ac;->set(ILio/requery/query/l;Ljava/lang/Object;)V

    add-int/2addr v3, v2

    goto :goto_0

    :cond_0
    return-object v0
.end method
