.class Ldef/brw$2;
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
.field final synthetic dKx:Ldef/bsa;

.field final synthetic dKz:Ldef/brw;


# direct methods
.method constructor <init>(Ldef/brw;Ldef/bsa;)V
    .locals 0

    .line 74
    iput-object p1, p0, Ldef/brw$2;->dKz:Ldef/brw;

    iput-object p2, p0, Ldef/brw$2;->dKx:Ldef/bsa;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 74
    check-cast p2, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1, p2}, Ldef/brw$2;->a(Lio/requery/sql/av;Ljava/util/Map$Entry;)V

    return-void
.end method

.method public a(Lio/requery/sql/av;Ljava/util/Map$Entry;)V
    .locals 1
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

    .line 77
    iget-object p1, p0, Ldef/brw$2;->dKx:Ldef/bsa;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/l;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Ldef/bsa;->d(Lio/requery/query/l;Ljava/lang/Object;)V

    return-void
.end method
