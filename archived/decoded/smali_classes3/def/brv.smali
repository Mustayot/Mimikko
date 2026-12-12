.class Ldef/brv;
.super Ljava/lang/Object;
.source "GroupByGenerator.java"

# interfaces
.implements Ldef/bru;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bru<",
        "Lio/requery/query/element/d;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/bsa;Lio/requery/query/element/d;)V
    .locals 6

    .line 34
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v0

    .line 35
    invoke-interface {p2}, Lio/requery/query/element/d;->aIx()Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 36
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v2

    if-lez v2, :cond_0

    const/4 v2, 0x2

    .line 37
    new-array v2, v2, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->GROUP:Lio/requery/sql/Keyword;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lio/requery/sql/Keyword;->BY:Lio/requery/sql/Keyword;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 38
    new-instance v2, Ldef/brv$1;

    invoke-direct {v2, p0, p1}, Ldef/brv$1;-><init>(Ldef/brv;Ldef/bsa;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    .line 44
    invoke-interface {p2}, Lio/requery/query/element/d;->aIy()Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 45
    new-array v1, v5, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->HAVING:Lio/requery/sql/Keyword;

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 46
    invoke-interface {p2}, Lio/requery/query/element/d;->aIy()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/element/e;

    .line 47
    invoke-interface {p1, v0}, Ldef/bsa;->a(Lio/requery/query/element/i;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 30
    check-cast p2, Lio/requery/query/element/d;

    invoke-virtual {p0, p1, p2}, Ldef/brv;->a(Ldef/bsa;Lio/requery/query/element/d;)V

    return-void
.end method
