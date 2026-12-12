.class Ldef/brw;
.super Ljava/lang/Object;
.source "InsertGenerator.java"

# interfaces
.implements Ldef/bru;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bru<",
        "Lio/requery/query/element/k<",
        "*>;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/bsa;Lio/requery/query/element/k;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bsa;",
            "Lio/requery/query/element/k<",
            "*>;)V"
        }
    .end annotation

    .line 36
    invoke-virtual {p2}, Lio/requery/query/element/k;->aIQ()Ljava/util/Map;

    move-result-object v0

    .line 37
    invoke-virtual {p2}, Lio/requery/query/element/k;->aIM()Lio/requery/query/element/InsertType;

    move-result-object v1

    .line 38
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v2

    const/4 v3, 0x2

    .line 39
    new-array v4, v3, [Lio/requery/sql/Keyword;

    sget-object v5, Lio/requery/sql/Keyword;->INSERT:Lio/requery/sql/Keyword;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    sget-object v5, Lio/requery/sql/Keyword;->INTO:Lio/requery/sql/Keyword;

    const/4 v7, 0x1

    aput-object v5, v4, v7

    invoke-virtual {v2, v4}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 40
    invoke-interface {p1}, Ldef/bsa;->aLa()V

    .line 42
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 43
    sget-object p1, Lio/requery/query/element/InsertType;->VALUES:Lio/requery/query/element/InsertType;

    if-ne v1, p1, :cond_2

    .line 44
    new-array p1, v3, [Lio/requery/sql/Keyword;

    sget-object p2, Lio/requery/sql/Keyword;->DEFAULT:Lio/requery/sql/Keyword;

    aput-object p2, p1, v6

    sget-object p2, Lio/requery/sql/Keyword;->VALUES:Lio/requery/sql/Keyword;

    aput-object p2, p1, v7

    invoke-virtual {v2, p1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 47
    :cond_0
    invoke-virtual {v2}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object v3

    .line 48
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    new-instance v5, Ldef/brw$1;

    invoke-direct {v5, p0}, Ldef/brw$1;-><init>(Ldef/brw;)V

    invoke-virtual {v3, v4, v5}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object v3

    .line 67
    invoke-virtual {v3}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object v3

    .line 68
    invoke-virtual {v3}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 70
    sget-object v3, Lio/requery/query/element/InsertType;->VALUES:Lio/requery/query/element/InsertType;

    if-ne v1, v3, :cond_1

    .line 71
    new-array p2, v7, [Lio/requery/sql/Keyword;

    sget-object v1, Lio/requery/sql/Keyword;->VALUES:Lio/requery/sql/Keyword;

    aput-object v1, p2, v6

    invoke-virtual {v2, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p2

    .line 72
    invoke-virtual {p2}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object p2

    .line 73
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Ldef/brw$2;

    invoke-direct {v1, p0, p1}, Ldef/brw$2;-><init>(Ldef/brw;Ldef/bsa;)V

    invoke-virtual {p2, v0, v1}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    .line 80
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    goto :goto_0

    .line 82
    :cond_1
    invoke-virtual {p2}, Lio/requery/query/element/k;->aIN()Lio/requery/query/element/k;

    move-result-object p2

    invoke-interface {p1, p2}, Ldef/bsa;->a(Lio/requery/query/element/m;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 32
    check-cast p2, Lio/requery/query/element/k;

    invoke-virtual {p0, p1, p2}, Ldef/brw;->a(Ldef/bsa;Lio/requery/query/element/k;)V

    return-void
.end method
