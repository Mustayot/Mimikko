.class Lio/requery/sql/bf;
.super Lio/requery/query/d;
.source "SelectResult.java"

# interfaces
.implements Lio/requery/am;
.implements Lio/requery/query/element/m;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/query/d<",
        "TE;>;",
        "Lio/requery/am;",
        "Lio/requery/query/element/m;"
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

.field private final dGQ:Ljava/lang/Integer;

.field private final dGt:Lio/requery/query/element/k;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/element/k<",
            "*>;"
        }
    .end annotation
.end field

.field private final dJE:Lio/requery/sql/bb;

.field private dJU:Z

.field private final dJh:Lio/requery/sql/ay;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/sql/ay<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final dKa:I

.field private final dKb:I

.field private sql:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/requery/sql/bb;Lio/requery/query/element/k;Lio/requery/sql/ay;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/bb;",
            "Lio/requery/query/element/k<",
            "*>;",
            "Lio/requery/sql/ay<",
            "TE;>;)V"
        }
    .end annotation

    .line 56
    invoke-virtual {p2}, Lio/requery/query/element/k;->aII()Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/requery/query/d;-><init>(Ljava/lang/Integer;)V

    .line 57
    iput-object p2, p0, Lio/requery/sql/bf;->dGt:Lio/requery/query/element/k;

    .line 58
    iput-object p1, p0, Lio/requery/sql/bf;->dJE:Lio/requery/sql/bb;

    .line 59
    iput-object p3, p0, Lio/requery/sql/bf;->dJh:Lio/requery/sql/ay;

    .line 60
    invoke-virtual {p2}, Lio/requery/query/element/k;->aIO()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lio/requery/sql/bf;->dGK:Ljava/util/Set;

    .line 61
    invoke-virtual {p2}, Lio/requery/query/element/k;->aII()Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lio/requery/sql/bf;->dGQ:Ljava/lang/Integer;

    const/4 p1, 0x1

    .line 62
    iput-boolean p1, p0, Lio/requery/sql/bf;->dJU:Z

    const/16 p1, 0x3eb

    .line 63
    iput p1, p0, Lio/requery/sql/bf;->dKa:I

    const/16 p1, 0x3ef

    .line 64
    iput p1, p0, Lio/requery/sql/bf;->dKb:I

    return-void
.end method

.method private cn(II)Lio/requery/sql/f;
    .locals 1

    .line 81
    iget-object v0, p0, Lio/requery/sql/bf;->dGQ:Ljava/lang/Integer;

    if-nez v0, :cond_0

    if-lez p2, :cond_0

    const v0, 0x7fffffff

    if-eq p2, v0, :cond_0

    .line 82
    iget-object v0, p0, Lio/requery/sql/bf;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p2}, Lio/requery/query/element/k;->qG(I)Lio/requery/query/ag;

    move-result-object p2

    invoke-interface {p2, p1}, Lio/requery/query/ag;->qH(I)Lio/requery/query/al;

    .line 84
    :cond_0
    new-instance p1, Ldef/brt;

    iget-object p2, p0, Lio/requery/sql/bf;->dJE:Lio/requery/sql/bb;

    iget-object v0, p0, Lio/requery/sql/bf;->dGt:Lio/requery/query/element/k;

    invoke-direct {p1, p2, v0}, Ldef/brt;-><init>(Lio/requery/sql/bb;Lio/requery/query/element/k;)V

    .line 85
    invoke-virtual {p1}, Ldef/brt;->aKZ()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lio/requery/sql/bf;->sql:Ljava/lang/String;

    .line 86
    invoke-virtual {p1}, Ldef/brt;->aKY()Lio/requery/sql/f;

    move-result-object p1

    return-object p1
.end method

.method private gr(Z)Ljava/sql/Statement;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lio/requery/sql/bf;->dJE:Lio/requery/sql/bb;

    invoke-interface {v0}, Lio/requery/sql/bb;->getConnection()Ljava/sql/Connection;

    move-result-object v0

    .line 69
    instance-of v1, v0, Lio/requery/sql/bq;

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lio/requery/sql/bf;->dJU:Z

    if-nez p1, :cond_1

    .line 72
    iget p1, p0, Lio/requery/sql/bf;->dKa:I

    iget v1, p0, Lio/requery/sql/bf;->dKb:I

    invoke-interface {v0, p1, v1}, Ljava/sql/Connection;->createStatement(II)Ljava/sql/Statement;

    move-result-object p1

    goto :goto_1

    .line 74
    :cond_1
    iget-object p1, p0, Lio/requery/sql/bf;->sql:Ljava/lang/String;

    iget v1, p0, Lio/requery/sql/bf;->dKa:I

    iget v2, p0, Lio/requery/sql/bf;->dKb:I

    invoke-interface {v0, p1, v1, v2}, Ljava/sql/Connection;->prepareStatement(Ljava/lang/String;II)Ljava/sql/PreparedStatement;

    move-result-object p1

    :goto_1
    return-object p1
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

    if-eqz p1, :cond_0

    .line 138
    iget-object v0, p0, Lio/requery/sql/bf;->dJE:Lio/requery/sql/bb;

    invoke-interface {v0}, Lio/requery/sql/bb;->aJU()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public aIz()Lio/requery/query/element/k;
    .locals 1

    .line 144
    iget-object v0, p0, Lio/requery/sql/bf;->dGt:Lio/requery/query/element/k;

    return-object v0
.end method

.method public cl(II)Lio/requery/util/d;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lio/requery/util/d<",
            "TE;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 94
    :try_start_0
    invoke-direct {p0, p1, p2}, Lio/requery/sql/bf;->cn(II)Lio/requery/sql/f;

    move-result-object p1

    .line 95
    invoke-virtual {p1}, Lio/requery/sql/f;->isEmpty()Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    invoke-direct {p0, p2}, Lio/requery/sql/bf;->gr(Z)Ljava/sql/Statement;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 96
    :try_start_1
    iget-object v0, p0, Lio/requery/sql/bf;->dGQ:Ljava/lang/Integer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/requery/sql/bf;->dGQ:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_0
    invoke-interface {p2, v0}, Ljava/sql/Statement;->setFetchSize(I)V

    .line 98
    iget-object v0, p0, Lio/requery/sql/bf;->dJE:Lio/requery/sql/bb;

    invoke-interface {v0}, Lio/requery/sql/bb;->aKi()Lio/requery/sql/bj;

    move-result-object v0

    .line 99
    iget-object v2, p0, Lio/requery/sql/bf;->sql:Ljava/lang/String;

    invoke-interface {v0, p2, v2, p1}, Lio/requery/sql/bj;->b(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V

    .line 102
    invoke-virtual {p1}, Lio/requery/sql/f;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 103
    iget-object p1, p0, Lio/requery/sql/bf;->sql:Ljava/lang/String;

    invoke-interface {p2, p1}, Ljava/sql/Statement;->executeQuery(Ljava/lang/String;)Ljava/sql/ResultSet;

    move-result-object p1

    :goto_1
    move-object v3, p1

    goto :goto_3

    .line 105
    :cond_1
    move-object v2, p2

    check-cast v2, Ljava/sql/PreparedStatement;

    .line 106
    iget-object v3, p0, Lio/requery/sql/bf;->dJE:Lio/requery/sql/bb;

    invoke-interface {v3}, Lio/requery/sql/bb;->aJJ()Lio/requery/sql/ak;

    move-result-object v3

    .line 107
    :goto_2
    invoke-virtual {p1}, Lio/requery/sql/f;->count()I

    move-result v4

    if-ge v1, v4, :cond_4

    .line 108
    invoke-virtual {p1, v1}, Lio/requery/sql/f;->qK(I)Lio/requery/query/l;

    move-result-object v4

    .line 109
    invoke-virtual {p1, v1}, Lio/requery/sql/f;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    .line 110
    instance-of v6, v4, Lio/requery/meta/a;

    if-eqz v6, :cond_3

    .line 112
    move-object v6, v4

    check-cast v6, Lio/requery/meta/a;

    .line 113
    invoke-interface {v6}, Lio/requery/meta/a;->aGO()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 114
    invoke-interface {v6}, Lio/requery/meta/a;->aGP()Z

    move-result v7

    if-nez v7, :cond_2

    invoke-interface {v6}, Lio/requery/meta/a;->aGS()Z

    move-result v7

    if-eqz v7, :cond_3

    :cond_2
    if-eqz v5, :cond_3

    .line 117
    invoke-interface {v4}, Lio/requery/query/l;->aGr()Ljava/lang/Class;

    move-result-object v7

    .line 118
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 119
    invoke-static {v5, v6}, Lio/requery/sql/a;->a(Ljava/lang/Object;Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v5

    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 123
    invoke-interface {v3, v4, v2, v1, v5}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/PreparedStatement;ILjava/lang/Object;)V

    goto :goto_2

    .line 125
    :cond_4
    invoke-interface {v2}, Ljava/sql/PreparedStatement;->executeQuery()Ljava/sql/ResultSet;

    move-result-object p1

    goto :goto_1

    .line 127
    :goto_3
    invoke-interface {v0, p2}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;)V

    .line 129
    new-instance p1, Lio/requery/sql/az;

    iget-object v2, p0, Lio/requery/sql/bf;->dJh:Lio/requery/sql/ay;

    iget-object v4, p0, Lio/requery/sql/bf;->dGK:Ljava/util/Set;

    const/4 v5, 0x1

    iget-boolean v6, p0, Lio/requery/sql/bf;->dJU:Z

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lio/requery/sql/az;-><init>(Lio/requery/sql/ay;Ljava/sql/ResultSet;Ljava/util/Set;ZZ)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    goto :goto_4

    :catch_1
    move-exception p1

    move-object p2, v0

    .line 131
    :goto_4
    iget-object v0, p0, Lio/requery/sql/bf;->sql:Ljava/lang/String;

    invoke-static {p2, p1, v0}, Lio/requery/sql/bi;->closing(Ljava/sql/Statement;Ljava/lang/Throwable;Ljava/lang/String;)Lio/requery/sql/bi;

    move-result-object p1

    throw p1
.end method
