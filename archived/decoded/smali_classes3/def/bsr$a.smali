.class public Ldef/bsr$a;
.super Ljava/lang/Object;
.source "SQLite.java"

# interfaces
.implements Ldef/bru;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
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
.method protected constructor <init>()V
    .locals 0

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 124
    check-cast p2, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Ldef/bsr$a;->a(Ldef/bsa;Ljava/util/Map;)V

    return-void
.end method

.method public a(Ldef/bsa;Ljava/util/Map;)V
    .locals 8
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

    .line 128
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v0

    .line 132
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    invoke-interface {v1}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v1

    const/4 v2, 0x4

    .line 133
    new-array v2, v2, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->INSERT:Lio/requery/sql/Keyword;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lio/requery/sql/Keyword;->OR:Lio/requery/sql/Keyword;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    sget-object v3, Lio/requery/sql/Keyword;->REPLACE:Lio/requery/sql/Keyword;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    sget-object v3, Lio/requery/sql/Keyword;->INTO:Lio/requery/sql/Keyword;

    const/4 v7, 0x3

    aput-object v3, v2, v7

    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v2

    .line 134
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/requery/sql/av;->I(Ljava/lang/Iterable;)Lio/requery/sql/av;

    move-result-object v2

    .line 135
    invoke-virtual {v2}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object v2

    .line 136
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    new-instance v7, Ldef/bsr$a$1;

    invoke-direct {v7, p0}, Ldef/bsr$a$1;-><init>(Ldef/bsr$a;)V

    invoke-virtual {v2, v3, v7}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object v2

    .line 149
    invoke-virtual {v2}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object v2

    invoke-virtual {v2}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 152
    new-array v2, v5, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->SELECT:Lio/requery/sql/Keyword;

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    .line 153
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    new-instance v3, Ldef/bsr$a$3;

    invoke-direct {v3, p0}, Ldef/bsr$a$3;-><init>(Ldef/bsr$a;)V

    invoke-virtual {v0, v2, v3}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object v0

    new-array v2, v5, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->FROM:Lio/requery/sql/Keyword;

    aput-object v3, v2, v4

    .line 158
    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    .line 159
    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object v0

    new-array v2, v5, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->SELECT:Lio/requery/sql/Keyword;

    aput-object v3, v2, v4

    .line 160
    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    .line 161
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    new-instance v3, Ldef/bsr$a$2;

    invoke-direct {v3, p0, p1, p2}, Ldef/bsr$a$2;-><init>(Ldef/bsr$a;Ldef/bsa;Ljava/util/Map;)V

    invoke-virtual {v0, v2, v3}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    .line 168
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    new-array v0, v5, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->AS:Lio/requery/sql/Keyword;

    aput-object v2, v0, v4

    .line 169
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    const-string v0, "next"

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    new-array v0, v6, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->LEFT:Lio/requery/sql/Keyword;

    aput-object v2, v0, v4

    sget-object v2, Lio/requery/sql/Keyword;->JOIN:Lio/requery/sql/Keyword;

    aput-object v2, v0, v5

    .line 170
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    .line 171
    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object p1

    new-array v0, v5, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->SELECT:Lio/requery/sql/Keyword;

    aput-object v2, v0, v4

    .line 172
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    .line 173
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->J(Ljava/lang/Iterable;)Lio/requery/sql/av;

    move-result-object p1

    new-array p2, v5, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->FROM:Lio/requery/sql/Keyword;

    aput-object v0, p2, v4

    .line 174
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    .line 175
    invoke-interface {v1}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    .line 176
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    new-array p2, v5, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->AS:Lio/requery/sql/Keyword;

    aput-object v0, p2, v4

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    const-string p2, "prev"

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    new-array p2, v5, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->ON:Lio/requery/sql/Keyword;

    aput-object v0, p2, v4

    .line 177
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    const-string p2, "prev"

    .line 178
    invoke-interface {v1}, Lio/requery/meta/r;->aHf()Lio/requery/meta/a;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lio/requery/sql/av;->a(Ljava/lang/String;Lio/requery/meta/a;)Lio/requery/sql/av;

    move-result-object p1

    const-string p2, " = "

    .line 179
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    const-string p2, "next"

    .line 180
    invoke-interface {v1}, Lio/requery/meta/r;->aHf()Lio/requery/meta/a;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lio/requery/sql/av;->a(Ljava/lang/String;Lio/requery/meta/a;)Lio/requery/sql/av;

    return-void
.end method
