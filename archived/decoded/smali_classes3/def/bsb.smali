.class Ldef/bsb;
.super Ljava/lang/Object;
.source "SelectGenerator.java"

# interfaces
.implements Ldef/bru;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bru<",
        "Lio/requery/query/element/n;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/bsa;Lio/requery/query/element/n;)V
    .locals 5

    .line 33
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v0

    const/4 v1, 0x1

    .line 34
    new-array v2, v1, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->SELECT:Lio/requery/sql/Keyword;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 35
    invoke-interface {p2}, Lio/requery/query/element/n;->aIP()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 36
    new-array v2, v1, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->DISTINCT:Lio/requery/sql/Keyword;

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 38
    :cond_0
    invoke-interface {p2}, Lio/requery/query/element/n;->aIO()Ljava/util/Set;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 39
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 42
    :cond_1
    new-instance v2, Ldef/bsb$1;

    invoke-direct {v2, p0, p1}, Ldef/bsb$1;-><init>(Ldef/bsb;Ldef/bsa;)V

    invoke-virtual {v0, p2, v2}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    goto :goto_1

    :cond_2
    :goto_0
    const-string p2, "*"

    .line 40
    invoke-virtual {v0, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 50
    :goto_1
    new-array p2, v1, [Lio/requery/sql/Keyword;

    sget-object v1, Lio/requery/sql/Keyword;->FROM:Lio/requery/sql/Keyword;

    aput-object v1, p2, v4

    invoke-virtual {v0, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 51
    invoke-interface {p1}, Ldef/bsa;->aLa()V

    return-void
.end method

.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 29
    check-cast p2, Lio/requery/query/element/n;

    invoke-virtual {p0, p1, p2}, Ldef/bsb;->a(Ldef/bsa;Lio/requery/query/element/n;)V

    return-void
.end method
