.class Ldef/bsc;
.super Ljava/lang/Object;
.source "SetOperatorGenerator.java"

# interfaces
.implements Ldef/bru;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bru<",
        "Lio/requery/query/element/o;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/bsa;Lio/requery/query/element/o;)V
    .locals 5

    .line 31
    invoke-interface {p2}, Lio/requery/query/element/o;->aIV()Lio/requery/query/element/k;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 32
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v0

    .line 33
    sget-object v1, Ldef/bsc$1;->dKC:[I

    invoke-interface {p2}, Lio/requery/query/element/o;->aIU()Lio/requery/query/element/SetOperator;

    move-result-object v2

    invoke-virtual {v2}, Lio/requery/query/element/SetOperator;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 44
    :pswitch_0
    new-array v1, v3, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->EXCEPT:Lio/requery/sql/Keyword;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 41
    :pswitch_1
    new-array v1, v3, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->INTERSECT:Lio/requery/sql/Keyword;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    :pswitch_2
    const/4 v1, 0x2

    .line 38
    new-array v1, v1, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->UNION:Lio/requery/sql/Keyword;

    aput-object v4, v1, v2

    sget-object v2, Lio/requery/sql/Keyword;->ALL:Lio/requery/sql/Keyword;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 35
    :pswitch_3
    new-array v1, v3, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->UNION:Lio/requery/sql/Keyword;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 47
    :goto_0
    invoke-interface {p2}, Lio/requery/query/element/o;->aIV()Lio/requery/query/element/k;

    move-result-object p2

    invoke-interface {p1, p2}, Ldef/bsa;->a(Lio/requery/query/element/m;)V

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 27
    check-cast p2, Lio/requery/query/element/o;

    invoke-virtual {p0, p1, p2}, Ldef/bsc;->a(Ldef/bsa;Lio/requery/query/element/o;)V

    return-void
.end method
