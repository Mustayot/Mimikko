.class Lio/requery/sql/ah;
.super Lio/requery/sql/as;
.source "InsertReturningOperation.java"

# interfaces
.implements Lio/requery/query/element/l;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/as;",
        "Lio/requery/query/element/l<",
        "Lio/requery/query/aj<",
        "Lio/requery/query/au;",
        ">;>;"
    }
.end annotation


# instance fields
.field private final dGK:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lio/requery/sql/bb;Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/bb;",
            "Ljava/util/Set<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;)V"
        }
    .end annotation

    .line 51
    new-instance v0, Lio/requery/sql/ah$1;

    invoke-direct {v0, p2}, Lio/requery/sql/ah$1;-><init>(Ljava/util/Set;)V

    invoke-direct {p0, p1, v0}, Lio/requery/sql/as;-><init>(Lio/requery/sql/bb;Lio/requery/sql/ad;)V

    .line 68
    iput-object p2, p0, Lio/requery/sql/ah;->dGK:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public synthetic a(Lio/requery/query/element/k;)Ljava/lang/Object;
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/requery/sql/ah;->d(Lio/requery/query/element/k;)Lio/requery/query/aj;

    move-result-object p1

    return-object p1
.end method

.method public d(Lio/requery/query/element/k;)Lio/requery/query/aj;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/element/k<",
            "Lio/requery/query/aj<",
            "Lio/requery/query/au;",
            ">;>;)",
            "Lio/requery/query/aj<",
            "Lio/requery/query/au;",
            ">;"
        }
    .end annotation

    .line 73
    new-instance v0, Ldef/brt;

    iget-object v1, p0, Lio/requery/sql/ah;->dJE:Lio/requery/sql/bb;

    invoke-direct {v0, v1, p1}, Ldef/brt;-><init>(Lio/requery/sql/bb;Lio/requery/query/element/k;)V

    .line 74
    invoke-virtual {v0}, Ldef/brt;->aKZ()Ljava/lang/String;

    move-result-object v1

    .line 75
    invoke-virtual {v0}, Ldef/brt;->aKY()Lio/requery/sql/f;

    move-result-object v0

    .line 78
    invoke-virtual {p1}, Lio/requery/query/element/k;->aIW()Ljava/util/Set;

    move-result-object v2

    .line 79
    new-instance v3, Lio/requery/sql/l;

    iget-object v4, p0, Lio/requery/sql/ah;->dJE:Lio/requery/sql/bb;

    .line 80
    invoke-interface {v4}, Lio/requery/sql/bb;->aJU()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v3, v4}, Lio/requery/sql/l;-><init>(Ljava/util/Set;)V

    const/4 v4, 0x0

    .line 82
    :try_start_0
    iget-object v5, p0, Lio/requery/sql/ah;->dJE:Lio/requery/sql/bb;

    invoke-interface {v5}, Lio/requery/sql/bb;->getConnection()Ljava/sql/Connection;

    move-result-object v9

    .line 83
    iget-object v5, p0, Lio/requery/sql/ah;->dJE:Lio/requery/sql/bb;

    invoke-interface {v5}, Lio/requery/sql/bb;->aKi()Lio/requery/sql/bj;

    move-result-object v5

    .line 84
    invoke-virtual {p1}, Lio/requery/query/element/k;->aIM()Lio/requery/query/element/InsertType;

    move-result-object v6

    sget-object v7, Lio/requery/query/element/InsertType;->SELECT:Lio/requery/query/element/InsertType;

    if-ne v6, v7, :cond_0

    const/4 v6, 0x2

    .line 85
    invoke-interface {v9, v1, v6}, Ljava/sql/Connection;->prepareStatement(Ljava/lang/String;I)Ljava/sql/PreparedStatement;

    move-result-object v6

    :goto_0
    move-object v4, v6

    goto :goto_1

    .line 87
    :cond_0
    invoke-virtual {p0, v1, v9}, Lio/requery/sql/ah;->a(Ljava/lang/String;Ljava/sql/Connection;)Ljava/sql/PreparedStatement;

    move-result-object v6

    goto :goto_0

    .line 89
    :goto_1
    invoke-virtual {p0, v4, v0}, Lio/requery/sql/ah;->a(Ljava/sql/PreparedStatement;Lio/requery/sql/f;)V

    .line 91
    invoke-interface {v5, v4, v1, v0}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V

    .line 92
    invoke-interface {v3, v2}, Lio/requery/an;->beforeCommit(Ljava/util/Set;)V

    .line 94
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->executeUpdate()I

    move-result v0

    .line 96
    invoke-interface {v5, v4, v0}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;I)V

    .line 97
    invoke-interface {v3, v2}, Lio/requery/an;->afterCommit(Ljava/util/Set;)V

    .line 99
    iget-object v2, p0, Lio/requery/sql/ah;->dGK:Ljava/util/Set;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lio/requery/sql/ah;->dGK:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {p1}, Lio/requery/query/element/k;->aIM()Lio/requery/query/element/InsertType;

    move-result-object p1

    sget-object v2, Lio/requery/query/element/InsertType;->SELECT:Lio/requery/query/element/InsertType;

    if-ne p1, v2, :cond_1

    goto :goto_2

    .line 105
    :cond_1
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->getGeneratedKeys()Ljava/sql/ResultSet;

    move-result-object v10

    .line 106
    new-instance p1, Lio/requery/sql/ab;

    iget-object v7, p0, Lio/requery/sql/ah;->dJE:Lio/requery/sql/bb;

    iget-object v8, p0, Lio/requery/sql/ah;->dGK:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    move-object v6, p1

    invoke-direct/range {v6 .. v11}, Lio/requery/sql/ab;-><init>(Lio/requery/sql/bb;Ljava/util/Set;Ljava/sql/Connection;Ljava/sql/ResultSet;Ljava/lang/Integer;)V

    return-object p1

    .line 100
    :cond_2
    :goto_2
    invoke-interface {v9}, Ljava/sql/Connection;->close()V

    .line 101
    new-instance p1, Lio/requery/query/ac;

    const/4 v2, 0x1

    invoke-direct {p1, v2}, Lio/requery/query/ac;-><init>(I)V

    const/4 v2, 0x0

    const-string v3, "count"

    .line 102
    invoke-static {v3}, Lio/requery/query/ad;->mx(Ljava/lang/String;)Lio/requery/query/ad;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v2, v3, v0}, Lio/requery/query/ac;->set(ILio/requery/query/l;Ljava/lang/Object;)V

    .line 103
    new-instance v0, Lio/requery/sql/i;

    invoke-direct {v0, p1}, Lio/requery/sql/i;-><init>(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 109
    invoke-static {v4, p1, v1}, Lio/requery/sql/bi;->closing(Ljava/sql/Statement;Ljava/lang/Throwable;Ljava/lang/String;)Lio/requery/sql/bi;

    move-result-object p1

    throw p1
.end method
