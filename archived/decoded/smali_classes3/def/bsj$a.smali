.class Ldef/bsj$a;
.super Ljava/lang/Object;
.source "H2.java"

# interfaces
.implements Ldef/bru;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bru<",
        "Ljava/util/Map<",
        "Lio/requery/query/l<",
        "*>;",
        "Ljava/lang/Object;",
        ">;>;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/bsj$1;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Ldef/bsj$a;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 64
    check-cast p2, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Ldef/bsj$a;->a(Ldef/bsa;Ljava/util/Map;)V

    return-void
.end method

.method public a(Ldef/bsa;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bsa;",
            "Ljava/util/Map<",
            "Lio/requery/query/l<",
            "*>;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 68
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v0

    .line 69
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    invoke-interface {v1}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v1

    .line 70
    invoke-interface {v1}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v2

    .line 71
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 72
    invoke-interface {v1}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v2

    :cond_0
    const/4 v1, 0x1

    .line 74
    new-array v3, v1, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->MERGE:Lio/requery/sql/Keyword;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    new-array v3, v1, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->INTO:Lio/requery/sql/Keyword;

    aput-object v4, v3, v5

    invoke-virtual {v0, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    .line 75
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v0, v3}, Lio/requery/sql/av;->I(Ljava/lang/Iterable;)Lio/requery/sql/av;

    move-result-object v0

    .line 76
    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object v0

    .line 77
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v0, v3}, Lio/requery/sql/av;->J(Ljava/lang/Iterable;)Lio/requery/sql/av;

    move-result-object v0

    .line 78
    invoke-virtual {v0}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object v0

    invoke-virtual {v0}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object v0

    new-array v3, v1, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->KEY:Lio/requery/sql/Keyword;

    aput-object v4, v3, v5

    .line 79
    invoke-virtual {v0, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    .line 80
    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object v0

    .line 81
    invoke-virtual {v0, v2}, Lio/requery/sql/av;->K(Ljava/lang/Iterable;)Lio/requery/sql/av;

    move-result-object v0

    .line 82
    invoke-virtual {v0}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object v0

    invoke-virtual {v0}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object v0

    new-array v2, v1, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->SELECT:Lio/requery/sql/Keyword;

    aput-object v3, v2, v5

    .line 83
    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    .line 84
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    new-instance v3, Ldef/bsj$a$1;

    invoke-direct {v3, p0, p1, p2}, Ldef/bsj$a$1;-><init>(Ldef/bsj$a;Ldef/bsa;Ljava/util/Map;)V

    invoke-virtual {v0, v2, v3}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    .line 90
    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    new-array p2, v1, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->FROM:Lio/requery/sql/Keyword;

    aput-object v0, p2, v5

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    const-string p2, "DUAL"

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    return-void
.end method
