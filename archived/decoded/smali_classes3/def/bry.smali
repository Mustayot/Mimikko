.class public Ldef/bry;
.super Ldef/brx;
.source "OffsetFetchGenerator.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ldef/brx;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/bsa;Lio/requery/query/element/h;)V
    .locals 2

    .line 34
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object p1

    .line 35
    invoke-interface {p2}, Lio/requery/query/element/h;->aII()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 36
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lez v1, :cond_0

    .line 37
    invoke-interface {p2}, Lio/requery/query/element/h;->aIJ()Ljava/lang/Integer;

    move-result-object p2

    .line 38
    invoke-virtual {p0, p1, v0, p2}, Ldef/bry;->a(Lio/requery/sql/av;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 30
    check-cast p2, Lio/requery/query/element/h;

    invoke-virtual {p0, p1, p2}, Ldef/bry;->a(Ldef/bsa;Lio/requery/query/element/h;)V

    return-void
.end method

.method protected a(Lio/requery/sql/av;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 5

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p3, :cond_2

    .line 44
    new-array v3, v2, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->OFFSET:Lio/requery/sql/Keyword;

    aput-object v4, v3, v1

    invoke-virtual {p1, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    .line 45
    invoke-virtual {p1, p3}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    new-array v3, v2, [Lio/requery/sql/Keyword;

    .line 46
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    if-le p3, v2, :cond_0

    sget-object p3, Lio/requery/sql/Keyword;->ROWS:Lio/requery/sql/Keyword;

    goto :goto_0

    :cond_0
    sget-object p3, Lio/requery/sql/Keyword;->ROW:Lio/requery/sql/Keyword;

    :goto_0
    aput-object p3, v3, v1

    invoke-virtual {p1, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    new-array p3, v0, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->FETCH:Lio/requery/sql/Keyword;

    aput-object v0, p3, v1

    sget-object v0, Lio/requery/sql/Keyword;->NEXT:Lio/requery/sql/Keyword;

    aput-object v0, p3, v2

    .line 47
    invoke-virtual {p1, p3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    .line 48
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    new-array p3, v2, [Lio/requery/sql/Keyword;

    .line 49
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-le p2, v2, :cond_1

    sget-object p2, Lio/requery/sql/Keyword;->ROWS:Lio/requery/sql/Keyword;

    goto :goto_1

    :cond_1
    sget-object p2, Lio/requery/sql/Keyword;->ROW:Lio/requery/sql/Keyword;

    :goto_1
    aput-object p2, p3, v1

    invoke-virtual {p1, p3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    new-array p2, v2, [Lio/requery/sql/Keyword;

    sget-object p3, Lio/requery/sql/Keyword;->ONLY:Lio/requery/sql/Keyword;

    aput-object p3, p2, v1

    .line 50
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_3

    :cond_2
    if-eqz p2, :cond_4

    .line 52
    new-array p3, v0, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->FETCH:Lio/requery/sql/Keyword;

    aput-object v0, p3, v1

    sget-object v0, Lio/requery/sql/Keyword;->FIRST:Lio/requery/sql/Keyword;

    aput-object v0, p3, v2

    invoke-virtual {p1, p3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    .line 53
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    new-array p3, v2, [Lio/requery/sql/Keyword;

    .line 54
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-le p2, v2, :cond_3

    sget-object p2, Lio/requery/sql/Keyword;->ROWS:Lio/requery/sql/Keyword;

    goto :goto_2

    :cond_3
    sget-object p2, Lio/requery/sql/Keyword;->ROW:Lio/requery/sql/Keyword;

    :goto_2
    aput-object p2, p3, v1

    invoke-virtual {p1, p3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    new-array p2, v2, [Lio/requery/sql/Keyword;

    sget-object p3, Lio/requery/sql/Keyword;->ONLY:Lio/requery/sql/Keyword;

    aput-object p3, p2, v1

    .line 55
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    :cond_4
    :goto_3
    return-void
.end method
