.class Ldef/brw$1;
.super Ljava/lang/Object;
.source "InsertGenerator.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brw;->a(Ldef/bsa;Lio/requery/query/element/k;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/sql/av$a<",
        "Ljava/util/Map$Entry<",
        "Lio/requery/query/l<",
        "*>;",
        "Ljava/lang/Object;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dKz:Ldef/brw;


# direct methods
.method constructor <init>(Ldef/brw;)V
    .locals 0

    .line 49
    iput-object p1, p0, Ldef/brw$1;->dKz:Ldef/brw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 49
    check-cast p2, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1, p2}, Ldef/brw$1;->a(Lio/requery/sql/av;Ljava/util/Map$Entry;)V

    return-void
.end method

.method public a(Lio/requery/sql/av;Ljava/util/Map$Entry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/av;",
            "Ljava/util/Map$Entry<",
            "Lio/requery/query/l<",
            "*>;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 52
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/l;

    .line 53
    sget-object v0, Ldef/brw$3;->dJM:[I

    invoke-interface {p2}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v1

    invoke-virtual {v1}, Lio/requery/query/ExpressionType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 62
    invoke-interface {p2}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_0

    .line 55
    :cond_0
    check-cast p2, Lio/requery/meta/a;

    .line 56
    invoke-interface {p2}, Lio/requery/meta/a;->aGQ()Z

    move-result v0

    if-nez v0, :cond_1

    .line 59
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    :goto_0
    return-void

    .line 57
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method
