.class public Ldef/brx;
.super Ljava/lang/Object;
.source "LimitGenerator.java"

# interfaces
.implements Ldef/bru;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bru<",
        "Lio/requery/query/element/h;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/bsa;Lio/requery/query/element/h;)V
    .locals 5

    .line 29
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object p1

    .line 30
    invoke-interface {p2}, Lio/requery/query/element/h;->aII()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 31
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lez v1, :cond_0

    .line 32
    invoke-interface {p2}, Lio/requery/query/element/h;->aIJ()Ljava/lang/Integer;

    move-result-object p2

    const/4 v1, 0x1

    .line 33
    new-array v2, v1, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->LIMIT:Lio/requery/sql/Keyword;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {p1, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v2

    invoke-virtual {v2, v0}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    if-eqz p2, :cond_0

    .line 35
    new-array v0, v1, [Lio/requery/sql/Keyword;

    sget-object v1, Lio/requery/sql/Keyword;->OFFSET:Lio/requery/sql/Keyword;

    aput-object v1, v0, v4

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    :cond_0
    return-void
.end method

.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 25
    check-cast p2, Lio/requery/query/element/h;

    invoke-virtual {p0, p1, p2}, Ldef/brx;->a(Ldef/bsa;Lio/requery/query/element/h;)V

    return-void
.end method
