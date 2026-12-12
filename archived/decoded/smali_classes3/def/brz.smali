.class public Ldef/brz;
.super Ljava/lang/Object;
.source "OrderByGenerator.java"

# interfaces
.implements Ldef/bru;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bru<",
        "Lio/requery/query/element/j;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/bsa;Lio/requery/query/element/j;)V
    .locals 9

    .line 40
    invoke-interface {p2}, Lio/requery/query/element/j;->aIK()Ljava/util/Set;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 41
    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_4

    .line 42
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v0

    const/4 v1, 0x2

    .line 43
    new-array v1, v1, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->ORDER:Lio/requery/sql/Keyword;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lio/requery/sql/Keyword;->BY:Lio/requery/sql/Keyword;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 45
    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v1

    .line 46
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v2, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/query/l;

    .line 47
    invoke-interface {v5}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v6

    sget-object v7, Lio/requery/query/ExpressionType;->ORDERING:Lio/requery/query/ExpressionType;

    if-ne v6, v7, :cond_1

    .line 48
    check-cast v5, Lio/requery/query/OrderingExpression;

    .line 49
    invoke-interface {v5}, Lio/requery/query/OrderingExpression;->aHa()Lio/requery/query/l;

    move-result-object v6

    invoke-interface {p1, v6}, Ldef/bsa;->P(Lio/requery/query/l;)V

    .line 50
    new-array v6, v4, [Lio/requery/sql/Keyword;

    invoke-interface {v5}, Lio/requery/query/OrderingExpression;->aIk()Lio/requery/query/Order;

    move-result-object v7

    sget-object v8, Lio/requery/query/Order;->ASC:Lio/requery/query/Order;

    if-ne v7, v8, :cond_0

    sget-object v7, Lio/requery/sql/Keyword;->ASC:Lio/requery/sql/Keyword;

    goto :goto_1

    :cond_0
    sget-object v7, Lio/requery/sql/Keyword;->DESC:Lio/requery/sql/Keyword;

    :goto_1
    aput-object v7, v6, v3

    invoke-virtual {v0, v6}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 51
    invoke-interface {v5}, Lio/requery/query/OrderingExpression;->aIl()Lio/requery/query/OrderingExpression$NullOrder;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 52
    new-array v6, v4, [Lio/requery/sql/Keyword;

    sget-object v7, Lio/requery/sql/Keyword;->NULLS:Lio/requery/sql/Keyword;

    aput-object v7, v6, v3

    invoke-virtual {v0, v6}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 53
    sget-object v6, Ldef/brz$1;->dKA:[I

    invoke-interface {v5}, Lio/requery/query/OrderingExpression;->aIl()Lio/requery/query/OrderingExpression$NullOrder;

    move-result-object v5

    invoke-virtual {v5}, Lio/requery/query/OrderingExpression$NullOrder;->ordinal()I

    move-result v5

    aget v5, v6, v5

    packed-switch v5, :pswitch_data_0

    goto :goto_2

    .line 58
    :pswitch_0
    new-array v5, v4, [Lio/requery/sql/Keyword;

    sget-object v6, Lio/requery/sql/Keyword;->LAST:Lio/requery/sql/Keyword;

    aput-object v6, v5, v3

    invoke-virtual {v0, v5}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_2

    .line 55
    :pswitch_1
    new-array v5, v4, [Lio/requery/sql/Keyword;

    sget-object v6, Lio/requery/sql/Keyword;->FIRST:Lio/requery/sql/Keyword;

    aput-object v6, v5, v3

    invoke-virtual {v0, v5}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_2

    .line 63
    :cond_1
    invoke-interface {p1, v5}, Ldef/bsa;->P(Lio/requery/query/l;)V

    :cond_2
    :goto_2
    add-int/lit8 v5, v1, -0x1

    if-ge v2, v5, :cond_3

    const-string v5, ","

    .line 66
    invoke-virtual {v0, v5}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 36
    check-cast p2, Lio/requery/query/element/j;

    invoke-virtual {p0, p1, p2}, Ldef/brz;->a(Ldef/bsa;Lio/requery/query/element/j;)V

    return-void
.end method
