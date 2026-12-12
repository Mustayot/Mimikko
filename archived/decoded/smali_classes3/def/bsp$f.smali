.class Ldef/bsp$f;
.super Ljava/lang/Object;
.source "PostgresSQL.java"

# interfaces
.implements Ldef/bru;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "f"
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

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/bsp$1;)V
    .locals 0

    .line 201
    invoke-direct {p0}, Ldef/bsp$f;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 201
    check-cast p2, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Ldef/bsp$f;->a(Ldef/bsa;Ljava/util/Map;)V

    return-void
.end method

.method public a(Ldef/bsa;Ljava/util/Map;)V
    .locals 7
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

    .line 205
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v0

    .line 206
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    invoke-interface {v1}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v1

    const/4 v2, 0x2

    .line 209
    new-array v3, v2, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->INSERT:Lio/requery/sql/Keyword;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Lio/requery/sql/Keyword;->INTO:Lio/requery/sql/Keyword;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    .line 210
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v0, v3}, Lio/requery/sql/av;->I(Ljava/lang/Iterable;)Lio/requery/sql/av;

    move-result-object v0

    .line 211
    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object v0

    .line 212
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v0, v3}, Lio/requery/sql/av;->J(Ljava/lang/Iterable;)Lio/requery/sql/av;

    move-result-object v0

    .line 213
    invoke-virtual {v0}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object v0

    invoke-virtual {v0}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object v0

    new-array v3, v6, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->VALUES:Lio/requery/sql/Keyword;

    aput-object v4, v3, v5

    .line 214
    invoke-virtual {v0, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    .line 215
    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object v0

    .line 216
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    new-instance v4, Ldef/bsp$f$2;

    invoke-direct {v4, p0, p1, p2}, Ldef/bsp$f$2;-><init>(Ldef/bsp$f;Ldef/bsa;Ljava/util/Map;)V

    invoke-virtual {v0, v3, v4}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    .line 223
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    new-array v0, v2, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->ON:Lio/requery/sql/Keyword;

    aput-object v3, v0, v5

    sget-object v3, Lio/requery/sql/Keyword;->CONFLICT:Lio/requery/sql/Keyword;

    aput-object v3, v0, v6

    .line 224
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    .line 225
    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object p1

    .line 226
    invoke-interface {v1}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->K(Ljava/lang/Iterable;)Lio/requery/sql/av;

    move-result-object p1

    .line 227
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    const/4 v0, 0x3

    new-array v0, v0, [Lio/requery/sql/Keyword;

    sget-object v1, Lio/requery/sql/Keyword;->DO:Lio/requery/sql/Keyword;

    aput-object v1, v0, v5

    sget-object v1, Lio/requery/sql/Keyword;->UPDATE:Lio/requery/sql/Keyword;

    aput-object v1, v0, v6

    sget-object v1, Lio/requery/sql/Keyword;->SET:Lio/requery/sql/Keyword;

    aput-object v1, v0, v2

    .line 228
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    .line 229
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    new-instance v0, Ldef/bsp$f$1;

    invoke-direct {v0, p0}, Ldef/bsp$f$1;-><init>(Ldef/bsp$f;)V

    invoke-virtual {p1, p2, v0}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    return-void
.end method
