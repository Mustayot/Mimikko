.class Lio/requery/sql/ax$a;
.super Lio/requery/query/d;
.source "RawTupleQuery.java"

# interfaces
.implements Lio/requery/sql/ay;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/requery/sql/ax;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/query/d<",
        "Lio/requery/query/au;",
        ">;",
        "Lio/requery/sql/ay<",
        "Lio/requery/query/au;",
        ">;"
    }
.end annotation


# instance fields
.field private dHa:[Lio/requery/query/l;

.field private final dJI:Ljava/sql/PreparedStatement;

.field final synthetic dJS:Lio/requery/sql/ax;


# direct methods
.method private constructor <init>(Lio/requery/sql/ax;Ljava/sql/PreparedStatement;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lio/requery/sql/ax$a;->dJS:Lio/requery/sql/ax;

    invoke-direct {p0}, Lio/requery/query/d;-><init>()V

    .line 117
    iput-object p2, p0, Lio/requery/sql/ax$a;->dJI:Ljava/sql/PreparedStatement;

    return-void
.end method

.method synthetic constructor <init>(Lio/requery/sql/ax;Ljava/sql/PreparedStatement;Lio/requery/sql/ax$1;)V
    .locals 0

    .line 111
    invoke-direct {p0, p1, p2}, Lio/requery/sql/ax$a;-><init>(Lio/requery/sql/ax;Ljava/sql/PreparedStatement;)V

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

    .line 111
    invoke-virtual {p0, p1, p2}, Lio/requery/sql/ax$a;->b(Ljava/sql/ResultSet;Ljava/util/Set;)Lio/requery/query/au;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/sql/ResultSet;Ljava/util/Set;)Lio/requery/query/au;
    .locals 5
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

    .line 123
    iget-object p2, p0, Lio/requery/sql/ax$a;->dJS:Lio/requery/sql/ax;

    iget-object p2, p2, Lio/requery/sql/ax;->dJE:Lio/requery/sql/bb;

    invoke-interface {p2}, Lio/requery/sql/bb;->aJJ()Lio/requery/sql/ak;

    move-result-object p2

    .line 124
    new-instance v0, Lio/requery/query/ac;

    iget-object v1, p0, Lio/requery/sql/ax$a;->dHa:[Lio/requery/query/l;

    array-length v1, v1

    invoke-direct {v0, v1}, Lio/requery/query/ac;-><init>(I)V

    const/4 v1, 0x0

    .line 125
    :goto_0
    invoke-virtual {v0}, Lio/requery/query/ac;->count()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 126
    iget-object v2, p0, Lio/requery/sql/ax$a;->dHa:[Lio/requery/query/l;

    aget-object v2, v2, v1

    add-int/lit8 v3, v1, 0x1

    invoke-interface {p2, v2, p1, v3}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/ResultSet;I)Ljava/lang/Object;

    move-result-object v2

    .line 127
    iget-object v4, p0, Lio/requery/sql/ax$a;->dHa:[Lio/requery/query/l;

    aget-object v4, v4, v1

    invoke-virtual {v0, v1, v4, v2}, Lio/requery/query/ac;->set(ILio/requery/query/l;Ljava/lang/Object;)V

    move v1, v3

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public cl(II)Lio/requery/util/d;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lio/requery/util/d<",
            "Lio/requery/query/au;",
            ">;"
        }
    .end annotation

    .line 136
    :try_start_0
    iget-object p1, p0, Lio/requery/sql/ax$a;->dJS:Lio/requery/sql/ax;

    iget-object p1, p1, Lio/requery/sql/ax;->dJE:Lio/requery/sql/bb;

    invoke-interface {p1}, Lio/requery/sql/bb;->aKi()Lio/requery/sql/bj;

    move-result-object p1

    .line 137
    iget-object p2, p0, Lio/requery/sql/ax$a;->dJI:Ljava/sql/PreparedStatement;

    iget-object v0, p0, Lio/requery/sql/ax$a;->dJS:Lio/requery/sql/ax;

    invoke-static {v0}, Lio/requery/sql/ax;->a(Lio/requery/sql/ax;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lio/requery/sql/ax$a;->dJS:Lio/requery/sql/ax;

    invoke-static {v1}, Lio/requery/sql/ax;->b(Lio/requery/sql/ax;)Lio/requery/sql/f;

    move-result-object v1

    invoke-interface {p1, p2, v0, v1}, Lio/requery/sql/bj;->b(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V

    .line 138
    iget-object p2, p0, Lio/requery/sql/ax$a;->dJI:Ljava/sql/PreparedStatement;

    invoke-interface {p2}, Ljava/sql/PreparedStatement;->executeQuery()Ljava/sql/ResultSet;

    move-result-object v2

    .line 139
    iget-object p2, p0, Lio/requery/sql/ax$a;->dJI:Ljava/sql/PreparedStatement;

    invoke-interface {p1, p2}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;)V

    .line 141
    invoke-interface {v2}, Ljava/sql/ResultSet;->getMetaData()Ljava/sql/ResultSetMetaData;

    move-result-object p1

    .line 142
    invoke-interface {p1}, Ljava/sql/ResultSetMetaData;->getColumnCount()I

    move-result p2

    .line 143
    new-array v0, p2, [Lio/requery/query/l;

    iput-object v0, p0, Lio/requery/sql/ax$a;->dHa:[Lio/requery/query/l;

    .line 144
    iget-object v0, p0, Lio/requery/sql/ax$a;->dJS:Lio/requery/sql/ax;

    iget-object v0, v0, Lio/requery/sql/ax;->dJE:Lio/requery/sql/bb;

    invoke-interface {v0}, Lio/requery/sql/bb;->aJJ()Lio/requery/sql/ak;

    move-result-object v6

    .line 146
    new-instance v7, Lio/requery/sql/az;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v0, v7

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lio/requery/sql/az;-><init>(Lio/requery/sql/ay;Ljava/sql/ResultSet;Ljava/util/Set;ZZ)V

    .line 148
    invoke-interface {v7}, Lio/requery/util/d;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_1

    add-int/lit8 v1, v0, 0x1

    .line 150
    invoke-interface {p1, v1}, Ljava/sql/ResultSetMetaData;->getColumnName(I)Ljava/lang/String;

    move-result-object v2

    .line 151
    invoke-interface {p1, v1}, Ljava/sql/ResultSetMetaData;->getColumnType(I)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    const/4 v3, 0x4

    .line 155
    :cond_0
    invoke-interface {v6, v3}, Lio/requery/sql/ak;->qN(I)Ljava/lang/Class;

    move-result-object v3

    .line 156
    iget-object v4, p0, Lio/requery/sql/ax$a;->dHa:[Lio/requery/query/l;

    invoke-static {v2, v3}, Lio/requery/query/ad;->l(Ljava/lang/String;Ljava/lang/Class;)Lio/requery/query/ad;

    move-result-object v2

    aput-object v2, v4, v0
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    goto :goto_0

    :cond_1
    return-object v7

    :catch_0
    move-exception p1

    .line 161
    new-instance p2, Lio/requery/w;

    invoke-direct {p2, p1}, Lio/requery/w;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method
