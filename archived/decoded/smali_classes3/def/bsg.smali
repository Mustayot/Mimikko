.class Ldef/bsg;
.super Ljava/lang/Object;
.source "WhereGenerator.java"

# interfaces
.implements Ldef/bru;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bru<",
        "Lio/requery/query/element/q;",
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
.method public a(Ldef/bsa;Lio/requery/query/element/q;)V
    .locals 5

    .line 34
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v0

    .line 35
    invoke-interface {p2}, Lio/requery/query/element/q;->aIS()Lio/requery/query/element/b;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 37
    new-array p2, v3, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->WHERE:Lio/requery/sql/Keyword;

    aput-object v4, p2, v2

    invoke-virtual {v0, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 38
    invoke-virtual {v1}, Lio/requery/query/element/b;->aIw()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 39
    new-array p2, v3, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->NOT:Lio/requery/sql/Keyword;

    aput-object v4, p2, v2

    invoke-virtual {v0, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 41
    :cond_0
    new-array p2, v3, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->EXISTS:Lio/requery/sql/Keyword;

    aput-object v3, p2, v2

    invoke-virtual {v0, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 42
    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 43
    invoke-virtual {v1}, Lio/requery/query/element/b;->aIv()Lio/requery/query/al;

    move-result-object p2

    .line 44
    check-cast p2, Lio/requery/query/element/m;

    invoke-interface {p1, p2}, Ldef/bsa;->a(Lio/requery/query/element/m;)V

    .line 45
    invoke-virtual {v0}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_1

    .line 46
    :cond_1
    invoke-interface {p2}, Lio/requery/query/element/q;->aIR()Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-interface {p2}, Lio/requery/query/element/q;->aIR()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 47
    new-array v1, v3, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->WHERE:Lio/requery/sql/Keyword;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 48
    invoke-interface {p2}, Lio/requery/query/element/q;->aIR()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/element/p;

    .line 49
    invoke-interface {p1, v0}, Ldef/bsa;->a(Lio/requery/query/element/i;)V

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 30
    check-cast p2, Lio/requery/query/element/q;

    invoke-virtual {p0, p1, p2}, Ldef/bsg;->a(Ldef/bsa;Lio/requery/query/element/q;)V

    return-void
.end method
