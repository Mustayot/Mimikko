.class public Ldef/bsf;
.super Ljava/lang/Object;
.source "UpsertMergeGenerator.java"

# interfaces
.implements Ldef/bru;


# annotations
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


# instance fields
.field protected final dFL:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "val"

    .line 40
    iput-object v0, p0, Ldef/bsf;->dFL:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 38
    check-cast p2, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Ldef/bsf;->a(Ldef/bsa;Ljava/util/Map;)V

    return-void
.end method

.method public a(Ldef/bsa;Ljava/util/Map;)V
    .locals 9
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

    .line 44
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v0

    .line 47
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/query/l;

    .line 48
    invoke-interface {v2}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v3

    sget-object v4, Lio/requery/query/ExpressionType;->ATTRIBUTE:Lio/requery/query/ExpressionType;

    if-ne v3, v4, :cond_0

    .line 49
    check-cast v2, Lio/requery/meta/a;

    .line 50
    invoke-interface {v2}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_7

    const/4 v2, 0x1

    .line 57
    new-array v3, v2, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->MERGE:Lio/requery/sql/Keyword;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v3

    new-array v4, v2, [Lio/requery/sql/Keyword;

    sget-object v6, Lio/requery/sql/Keyword;->INTO:Lio/requery/sql/Keyword;

    aput-object v6, v4, v5

    invoke-virtual {v3, v4}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v3

    .line 58
    invoke-interface {v1}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object v3

    new-array v4, v2, [Lio/requery/sql/Keyword;

    sget-object v6, Lio/requery/sql/Keyword;->USING:Lio/requery/sql/Keyword;

    aput-object v6, v4, v5

    .line 59
    invoke-virtual {v3, v4}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 60
    invoke-virtual {p0, p1, p2}, Ldef/bsf;->b(Ldef/bsa;Ljava/util/Map;)V

    .line 61
    new-array p1, v2, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->ON:Lio/requery/sql/Keyword;

    aput-object v3, p1, v5

    invoke-virtual {v0, p1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    .line 62
    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 64
    invoke-interface {v1}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object p1

    .line 65
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 66
    invoke-interface {v1}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object p1

    .line 68
    :cond_2
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v3, 0x0

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/meta/a;

    if-lez v3, :cond_3

    .line 70
    new-array v6, v2, [Lio/requery/sql/Keyword;

    sget-object v7, Lio/requery/sql/Keyword;->AND:Lio/requery/sql/Keyword;

    aput-object v7, v6, v5

    invoke-virtual {v0, v6}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 72
    :cond_3
    invoke-interface {v1}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6, v4}, Lio/requery/sql/av;->a(Ljava/lang/String;Lio/requery/meta/a;)Lio/requery/sql/av;

    const-string v6, " = "

    .line 73
    invoke-virtual {v0, v6}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    const-string v6, "val"

    .line 74
    invoke-virtual {v0, v6, v4}, Lio/requery/sql/av;->a(Ljava/lang/String;Lio/requery/meta/a;)Lio/requery/sql/av;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 77
    :cond_4
    invoke-virtual {v0}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 79
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 80
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/query/l;

    .line 81
    invoke-interface {v3}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v4

    sget-object v6, Lio/requery/query/ExpressionType;->ATTRIBUTE:Lio/requery/query/ExpressionType;

    if-ne v4, v6, :cond_5

    .line 82
    check-cast v3, Lio/requery/meta/a;

    .line 83
    invoke-interface {v3}, Lio/requery/meta/a;->aGS()Z

    move-result v4

    if-nez v4, :cond_5

    .line 84
    invoke-virtual {p1, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_6
    const/4 v1, 0x5

    .line 88
    new-array v3, v1, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->WHEN:Lio/requery/sql/Keyword;

    aput-object v4, v3, v5

    sget-object v4, Lio/requery/sql/Keyword;->MATCHED:Lio/requery/sql/Keyword;

    aput-object v4, v3, v2

    sget-object v4, Lio/requery/sql/Keyword;->THEN:Lio/requery/sql/Keyword;

    const/4 v6, 0x2

    aput-object v4, v3, v6

    sget-object v4, Lio/requery/sql/Keyword;->UPDATE:Lio/requery/sql/Keyword;

    const/4 v7, 0x3

    aput-object v4, v3, v7

    sget-object v4, Lio/requery/sql/Keyword;->SET:Lio/requery/sql/Keyword;

    const/4 v8, 0x4

    aput-object v4, v3, v8

    invoke-virtual {v0, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v3

    new-instance v4, Ldef/bsf$1;

    invoke-direct {v4, p0}, Ldef/bsf$1;-><init>(Ldef/bsf;)V

    .line 89
    invoke-virtual {v3, p1, v4}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    .line 95
    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 97
    new-array p1, v1, [Lio/requery/sql/Keyword;

    sget-object v1, Lio/requery/sql/Keyword;->WHEN:Lio/requery/sql/Keyword;

    aput-object v1, p1, v5

    sget-object v1, Lio/requery/sql/Keyword;->NOT:Lio/requery/sql/Keyword;

    aput-object v1, p1, v2

    sget-object v1, Lio/requery/sql/Keyword;->MATCHED:Lio/requery/sql/Keyword;

    aput-object v1, p1, v6

    sget-object v1, Lio/requery/sql/Keyword;->THEN:Lio/requery/sql/Keyword;

    aput-object v1, p1, v7

    sget-object v1, Lio/requery/sql/Keyword;->INSERT:Lio/requery/sql/Keyword;

    aput-object v1, p1, v8

    invoke-virtual {v0, p1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    .line 98
    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object p1

    .line 99
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->J(Ljava/lang/Iterable;)Lio/requery/sql/av;

    move-result-object p1

    .line 100
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    new-array v0, v2, [Lio/requery/sql/Keyword;

    sget-object v1, Lio/requery/sql/Keyword;->VALUES:Lio/requery/sql/Keyword;

    aput-object v1, v0, v5

    .line 101
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    .line 102
    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object p1

    .line 103
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    new-instance v0, Ldef/bsf$2;

    invoke-direct {v0, p0}, Ldef/bsf$2;-><init>(Ldef/bsf;)V

    invoke-virtual {p1, p2, v0}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    .line 109
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    return-void

    .line 55
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method protected b(Ldef/bsa;Ljava/util/Map;)V
    .locals 5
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

    .line 113
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v0

    .line 114
    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->VALUES:Lio/requery/sql/Keyword;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 115
    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object v0

    .line 116
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    new-instance v3, Ldef/bsf$3;

    invoke-direct {v3, p0, p1, p2}, Ldef/bsf$3;-><init>(Ldef/bsf;Ldef/bsa;Ljava/util/Map;)V

    invoke-virtual {v0, v2, v3}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    .line 122
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    .line 123
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    new-array v0, v1, [Lio/requery/sql/Keyword;

    sget-object v1, Lio/requery/sql/Keyword;->AS:Lio/requery/sql/Keyword;

    aput-object v1, v0, v4

    .line 124
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    const-string v0, "val"

    .line 125
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    .line 126
    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object p1

    .line 127
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->J(Ljava/lang/Iterable;)Lio/requery/sql/av;

    move-result-object p1

    .line 128
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    return-void
.end method
