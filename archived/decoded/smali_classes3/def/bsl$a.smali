.class Ldef/bsl$a;
.super Ljava/lang/Object;
.source "MySQL.java"

# interfaces
.implements Ldef/bru;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsl;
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

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/bsl$1;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Ldef/bsl$a;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 80
    check-cast p2, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Ldef/bsl$a;->a(Ldef/bsa;Ljava/util/Map;)V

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

    .line 85
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v0

    const/4 v1, 0x2

    .line 89
    new-array v2, v1, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->INSERT:Lio/requery/sql/Keyword;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lio/requery/sql/Keyword;->INTO:Lio/requery/sql/Keyword;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    .line 90
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v0, v2}, Lio/requery/sql/av;->I(Ljava/lang/Iterable;)Lio/requery/sql/av;

    move-result-object v0

    .line 91
    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object v0

    .line 92
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v0, v2}, Lio/requery/sql/av;->J(Ljava/lang/Iterable;)Lio/requery/sql/av;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object v0

    invoke-virtual {v0}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object v0

    new-array v2, v5, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->VALUES:Lio/requery/sql/Keyword;

    aput-object v3, v2, v4

    .line 94
    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object v0

    .line 96
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    new-instance v3, Ldef/bsl$a$2;

    invoke-direct {v3, p0, p1, p2}, Ldef/bsl$a$2;-><init>(Ldef/bsl$a;Ldef/bsa;Ljava/util/Map;)V

    invoke-virtual {v0, v2, v3}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    .line 103
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    const/4 v0, 0x4

    new-array v0, v0, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->ON:Lio/requery/sql/Keyword;

    aput-object v2, v0, v4

    sget-object v2, Lio/requery/sql/Keyword;->DUPLICATE:Lio/requery/sql/Keyword;

    aput-object v2, v0, v5

    sget-object v2, Lio/requery/sql/Keyword;->KEY:Lio/requery/sql/Keyword;

    aput-object v2, v0, v1

    sget-object v1, Lio/requery/sql/Keyword;->UPDATE:Lio/requery/sql/Keyword;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 104
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    .line 105
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    new-instance v0, Ldef/bsl$a$1;

    invoke-direct {v0, p0}, Ldef/bsl$a$1;-><init>(Ldef/bsl$a;)V

    invoke-virtual {p1, p2, v0}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    return-void
.end method
