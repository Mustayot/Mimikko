.class public Ldef/brt;
.super Ljava/lang/Object;
.source "DefaultOutput.java"

# interfaces
.implements Ldef/bsa;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/brt$a;
    }
.end annotation


# instance fields
.field private final dGt:Lio/requery/query/element/k;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/element/k<",
            "*>;"
        }
    .end annotation
.end field

.field private final dIv:Ldef/bsd;

.field private final dJE:Lio/requery/sql/bb;

.field private final dKj:Ldef/brt$a;

.field private final dKk:Z

.field private final dKl:Lio/requery/sql/f;

.field private final dKm:Lio/requery/sql/av;

.field private dKn:Ldef/brt$a;

.field private dKo:Z


# direct methods
.method public constructor <init>(Lio/requery/sql/bb;Lio/requery/query/element/k;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/bb;",
            "Lio/requery/query/element/k<",
            "*>;)V"
        }
    .end annotation

    .line 68
    new-instance v3, Lio/requery/sql/av;

    .line 69
    invoke-interface {p1}, Lio/requery/sql/bb;->aKg()Lio/requery/sql/av$b;

    move-result-object v0

    invoke-direct {v3, v0}, Lio/requery/sql/av;-><init>(Lio/requery/sql/av$b;)V

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 68
    invoke-direct/range {v0 .. v5}, Ldef/brt;-><init>(Lio/requery/sql/bb;Lio/requery/query/element/k;Lio/requery/sql/av;Ldef/brt$a;Z)V

    return-void
.end method

.method public constructor <init>(Lio/requery/sql/bb;Lio/requery/query/element/k;Lio/requery/sql/av;Ldef/brt$a;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/bb;",
            "Lio/requery/query/element/k<",
            "*>;",
            "Lio/requery/sql/av;",
            "Ldef/brt$a;",
            "Z)V"
        }
    .end annotation

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput-object p1, p0, Ldef/brt;->dJE:Lio/requery/sql/bb;

    .line 75
    iput-object p2, p0, Ldef/brt;->dGt:Lio/requery/query/element/k;

    .line 76
    iput-object p3, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    .line 77
    iput-object p4, p0, Ldef/brt;->dKj:Ldef/brt$a;

    .line 78
    iput-boolean p5, p0, Ldef/brt;->dKk:Z

    .line 79
    invoke-interface {p1}, Lio/requery/sql/bb;->aKh()Ldef/bsd;

    move-result-object p1

    iput-object p1, p0, Ldef/brt;->dIv:Ldef/bsd;

    if-eqz p5, :cond_0

    .line 80
    new-instance p1, Lio/requery/sql/f;

    invoke-direct {p1}, Lio/requery/sql/f;-><init>()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Ldef/brt;->dKl:Lio/requery/sql/f;

    return-void
.end method

.method private M(Lio/requery/query/l;)V
    .locals 2

    .line 131
    invoke-interface {p1}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v0

    sget-object v1, Lio/requery/query/ExpressionType;->QUERY:Lio/requery/query/ExpressionType;

    if-ne v0, v1, :cond_1

    .line 132
    check-cast p1, Lio/requery/query/element/m;

    .line 133
    invoke-interface {p1}, Lio/requery/query/element/m;->aIz()Lio/requery/query/element/k;

    move-result-object v0

    invoke-virtual {v0}, Lio/requery/query/element/k;->aHH()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 138
    iget-object v1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {v1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 139
    invoke-virtual {p0, p1}, Ldef/brt;->a(Lio/requery/query/element/m;)V

    .line 140
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 141
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_0

    .line 135
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "query in \'from\' expression must have an alias"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 143
    :cond_1
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-interface {p1}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    :goto_0
    return-void
.end method

.method private static N(Lio/requery/query/l;)Lio/requery/query/l;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "*>;)",
            "Lio/requery/query/l<",
            "*>;"
        }
    .end annotation

    .line 148
    invoke-interface {p0}, Lio/requery/query/l;->aHa()Lio/requery/query/l;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 149
    invoke-interface {p0}, Lio/requery/query/l;->aHa()Lio/requery/query/l;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p0
.end method

.method private O(Lio/requery/query/l;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 156
    instance-of v0, p1, Lio/requery/query/a;

    if-eqz v0, :cond_0

    .line 157
    check-cast p1, Lio/requery/query/a;

    .line 158
    invoke-interface {p1}, Lio/requery/query/a;->aHH()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private R(Lio/requery/query/l;)V
    .locals 2

    .line 201
    sget-object v0, Ldef/brt$4;->dJM:[I

    invoke-interface {p1}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v1

    invoke-virtual {v1}, Lio/requery/query/ExpressionType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    .line 207
    instance-of v0, p1, Lio/requery/query/am;

    if-eqz v0, :cond_0

    .line 208
    check-cast p1, Lio/requery/query/am;

    .line 209
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 210
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/query/am;->aIn()Ljava/util/Collection;

    move-result-object p1

    new-instance v1, Ldef/brt$2;

    invoke-direct {v1, p0}, Ldef/brt$2;-><init>(Ldef/brt;)V

    invoke-virtual {v0, p1, v1}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    .line 216
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_0

    .line 218
    :cond_0
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-interface {p1}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_0

    .line 203
    :cond_1
    check-cast p1, Lio/requery/meta/a;

    .line 204
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {v0, p1}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    :goto_0
    return-void
.end method

.method static synthetic S(Lio/requery/query/l;)Lio/requery/query/l;
    .locals 0

    .line 55
    invoke-static {p0}, Ldef/brt;->N(Lio/requery/query/l;)Lio/requery/query/l;

    move-result-object p0

    return-object p0
.end method

.method private a(Ldef/bqk;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bqk<",
            "*>;)V"
        }
    .end annotation

    .line 265
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    const/4 v1, 0x1

    new-array v2, v1, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->CASE:Lio/requery/sql/Keyword;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 266
    invoke-virtual {p1}, Ldef/bqk;->aJa()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/bqk$a;

    .line 267
    iget-object v3, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v5, v1, [Lio/requery/sql/Keyword;

    sget-object v6, Lio/requery/sql/Keyword;->WHEN:Lio/requery/sql/Keyword;

    aput-object v6, v5, v4

    invoke-virtual {v3, v5}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 268
    invoke-virtual {v2}, Ldef/bqk$a;->aJb()Lio/requery/query/f;

    move-result-object v3

    invoke-direct {p0, v3, v4}, Ldef/brt;->a(Lio/requery/query/f;I)V

    .line 269
    iget-object v3, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v5, v1, [Lio/requery/sql/Keyword;

    sget-object v6, Lio/requery/sql/Keyword;->THEN:Lio/requery/sql/Keyword;

    aput-object v6, v5, v4

    invoke-virtual {v3, v5}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 271
    invoke-virtual {v2}, Ldef/bqk$a;->aJc()Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/lang/CharSequence;

    if-nez v3, :cond_1

    .line 272
    invoke-virtual {v2}, Ldef/bqk$a;->aJc()Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/lang/Number;

    if-eqz v3, :cond_0

    goto :goto_1

    .line 275
    :cond_0
    invoke-virtual {v2}, Ldef/bqk$a;->aJc()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Ldef/brt;->d(Lio/requery/query/l;Ljava/lang/Object;)V

    goto :goto_0

    .line 273
    :cond_1
    :goto_1
    invoke-virtual {v2}, Ldef/bqk$a;->aJc()Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, p1, v2, v4}, Ldef/brt;->a(Lio/requery/query/l;Ljava/lang/Object;Z)V

    goto :goto_0

    .line 278
    :cond_2
    invoke-virtual {p1}, Ldef/bqk;->aIZ()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 279
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v2, v1, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->ELSE:Lio/requery/sql/Keyword;

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 280
    invoke-virtual {p1}, Ldef/bqk;->aIZ()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Ldef/brt;->d(Lio/requery/query/l;Ljava/lang/Object;)V

    .line 282
    :cond_3
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v0, v1, [Lio/requery/sql/Keyword;

    sget-object v1, Lio/requery/sql/Keyword;->END:Lio/requery/sql/Keyword;

    aput-object v1, v0, v4

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    return-void
.end method

.method static synthetic a(Ldef/brt;Lio/requery/query/l;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Ldef/brt;->M(Lio/requery/query/l;)V

    return-void
.end method

.method private a(Lio/requery/query/f;I)V
    .locals 4

    .line 319
    invoke-interface {p1}, Lio/requery/query/f;->aHM()Ljava/lang/Object;

    move-result-object v0

    .line 320
    instance-of v1, v0, Lio/requery/query/l;

    if-eqz v1, :cond_6

    .line 321
    invoke-interface {p1}, Lio/requery/query/f;->aHM()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/l;

    .line 322
    invoke-virtual {p0, v0}, Ldef/brt;->P(Lio/requery/query/l;)V

    .line 323
    invoke-interface {p1}, Lio/requery/query/f;->aHO()Ljava/lang/Object;

    move-result-object v1

    .line 324
    invoke-interface {p1}, Lio/requery/query/f;->aHN()Lio/requery/query/Operator;

    move-result-object v2

    invoke-virtual {p0, v2}, Ldef/brt;->a(Lio/requery/query/Operator;)V

    .line 326
    instance-of v2, v1, Ljava/util/Collection;

    if-eqz v2, :cond_1

    .line 327
    invoke-interface {p1}, Lio/requery/query/f;->aHN()Lio/requery/query/Operator;

    move-result-object v2

    sget-object v3, Lio/requery/query/Operator;->IN:Lio/requery/query/Operator;

    if-eq v2, v3, :cond_0

    .line 328
    invoke-interface {p1}, Lio/requery/query/f;->aHN()Lio/requery/query/Operator;

    move-result-object v2

    sget-object v3, Lio/requery/query/Operator;->NOT_IN:Lio/requery/query/Operator;

    if-ne v2, v3, :cond_1

    .line 329
    :cond_0
    check-cast v1, Ljava/util/Collection;

    .line 330
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 331
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-instance p2, Ldef/brt$3;

    invoke-direct {p2, p0, v0}, Ldef/brt$3;-><init>(Ldef/brt;Lio/requery/query/l;)V

    invoke-virtual {p1, v1, p2}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    .line 337
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    goto/16 :goto_1

    .line 338
    :cond_1
    instance-of v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    .line 339
    check-cast v1, [Ljava/lang/Object;

    .line 340
    invoke-interface {p1}, Lio/requery/query/f;->aHN()Lio/requery/query/Operator;

    move-result-object p1

    sget-object p2, Lio/requery/query/Operator;->BETWEEN:Lio/requery/query/Operator;

    const/4 v2, 0x0

    if-ne p1, p2, :cond_2

    .line 341
    aget-object p1, v1, v2

    .line 342
    aget-object p2, v1, v3

    .line 343
    invoke-virtual {p0, v0, p1}, Ldef/brt;->d(Lio/requery/query/l;Ljava/lang/Object;)V

    .line 344
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v1, v3, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->AND:Lio/requery/sql/Keyword;

    aput-object v3, v1, v2

    invoke-virtual {p1, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 345
    invoke-virtual {p0, v0, p2}, Ldef/brt;->d(Lio/requery/query/l;Ljava/lang/Object;)V

    goto/16 :goto_1

    .line 347
    :cond_2
    array-length p1, v1

    :goto_0
    if-ge v2, p1, :cond_a

    aget-object p2, v1, v2

    .line 348
    invoke-virtual {p0, v0, p2}, Ldef/brt;->d(Lio/requery/query/l;Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 351
    :cond_3
    instance-of p1, v1, Lio/requery/query/element/m;

    if-eqz p1, :cond_4

    .line 352
    check-cast v1, Lio/requery/query/element/m;

    .line 353
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 354
    invoke-virtual {p0, v1}, Ldef/brt;->a(Lio/requery/query/element/m;)V

    .line 355
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_1

    .line 356
    :cond_4
    instance-of p1, v1, Lio/requery/query/f;

    if-eqz p1, :cond_5

    .line 357
    check-cast v1, Lio/requery/query/f;

    add-int/2addr p2, v3

    invoke-direct {p0, v1, p2}, Ldef/brt;->a(Lio/requery/query/f;I)V

    goto :goto_1

    :cond_5
    if-eqz v1, :cond_a

    .line 359
    invoke-virtual {p0, v0, v1}, Ldef/brt;->d(Lio/requery/query/l;Ljava/lang/Object;)V

    goto :goto_1

    .line 361
    :cond_6
    instance-of v1, v0, Lio/requery/query/f;

    if-eqz v1, :cond_c

    .line 363
    invoke-interface {p1}, Lio/requery/query/f;->aHO()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lio/requery/query/af;

    if-eqz v1, :cond_8

    .line 364
    invoke-interface {p1}, Lio/requery/query/f;->aHN()Lio/requery/query/Operator;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/brt;->a(Lio/requery/query/Operator;)V

    if-lez p2, :cond_7

    .line 366
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 368
    :cond_7
    check-cast v0, Lio/requery/query/f;

    add-int/lit8 p1, p2, 0x1

    invoke-direct {p0, v0, p1}, Ldef/brt;->a(Lio/requery/query/f;I)V

    if-lez p2, :cond_a

    .line 370
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_1

    :cond_8
    if-lez p2, :cond_9

    .line 374
    iget-object v1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {v1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 376
    :cond_9
    check-cast v0, Lio/requery/query/f;

    add-int/lit8 v1, p2, 0x1

    invoke-direct {p0, v0, v1}, Ldef/brt;->a(Lio/requery/query/f;I)V

    .line 377
    invoke-interface {p1}, Lio/requery/query/f;->aHN()Lio/requery/query/Operator;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/brt;->a(Lio/requery/query/Operator;)V

    .line 378
    invoke-interface {p1}, Lio/requery/query/f;->aHO()Ljava/lang/Object;

    move-result-object p1

    .line 379
    instance-of v0, p1, Lio/requery/query/f;

    if-eqz v0, :cond_b

    .line 380
    check-cast p1, Lio/requery/query/f;

    invoke-direct {p0, p1, v1}, Ldef/brt;->a(Lio/requery/query/f;I)V

    if-lez p2, :cond_a

    .line 385
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    :cond_a
    :goto_1
    return-void

    .line 382
    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 389
    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unknown start expression type "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a(Lio/requery/query/l;Ljava/lang/Object;Z)V
    .locals 2

    .line 399
    instance-of v0, p2, Lio/requery/meta/n;

    if-eqz v0, :cond_0

    .line 400
    check-cast p2, Lio/requery/query/l;

    invoke-virtual {p0, p2}, Ldef/brt;->P(Lio/requery/query/l;)V

    goto/16 :goto_0

    .line 401
    :cond_0
    instance-of v0, p2, Ldef/btu;

    if-eqz v0, :cond_1

    move-object v0, p2

    check-cast v0, Ldef/btu;

    invoke-interface {v0}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lio/requery/meta/n;

    if-eqz v1, :cond_1

    .line 402
    invoke-interface {v0}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/l;

    invoke-virtual {p0, p1}, Ldef/brt;->P(Lio/requery/query/l;)V

    goto :goto_0

    .line 403
    :cond_1
    instance-of v0, p2, Lio/requery/query/ad;

    if-eqz v0, :cond_2

    .line 404
    check-cast p2, Lio/requery/query/ad;

    .line 405
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p2}, Lio/requery/query/ad;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    goto :goto_0

    .line 406
    :cond_2
    instance-of v0, p2, Ldef/bqo;

    if-eqz v0, :cond_3

    .line 407
    check-cast p2, Ldef/bqo;

    invoke-direct {p0, p2}, Ldef/brt;->b(Ldef/bqo;)V

    goto :goto_0

    .line 408
    :cond_3
    instance-of v0, p2, Ljava/util/Collection;

    if-eqz v0, :cond_4

    .line 409
    invoke-interface {p1}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v0

    sget-object v1, Lio/requery/query/ExpressionType;->ROW:Lio/requery/query/ExpressionType;

    if-ne v0, v1, :cond_4

    .line 410
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 411
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    check-cast p2, Ljava/util/Collection;

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->L(Ljava/lang/Iterable;)Lio/requery/sql/av;

    .line 412
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    goto :goto_0

    :cond_4
    if-eqz p3, :cond_6

    .line 415
    iget-object p3, p0, Ldef/brt;->dKl:Lio/requery/sql/f;

    if-eqz p3, :cond_5

    .line 416
    iget-object p3, p0, Ldef/brt;->dKl:Lio/requery/sql/f;

    invoke-virtual {p3, p1, p2}, Lio/requery/sql/f;->c(Lio/requery/query/l;Ljava/lang/Object;)V

    .line 418
    :cond_5
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    const-string p2, "?"

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_0

    .line 420
    :cond_6
    instance-of p1, p2, Ljava/lang/CharSequence;

    if-eqz p1, :cond_7

    .line 421
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->mD(Ljava/lang/String;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_0

    .line 423
    :cond_7
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    :goto_0
    return-void
.end method

.method static synthetic a(Ldef/brt;)Z
    .locals 0

    .line 55
    iget-boolean p0, p0, Ldef/brt;->dKo:Z

    return p0
.end method

.method private aLb()V
    .locals 2

    .line 123
    iget-object v0, p0, Ldef/brt;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aIT()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/brt;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aIT()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 124
    iget-object v0, p0, Ldef/brt;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aIT()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/element/g;

    .line 125
    invoke-direct {p0, v1}, Ldef/brt;->b(Lio/requery/query/element/g;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic b(Ldef/brt;)Ldef/brt$a;
    .locals 0

    .line 55
    iget-object p0, p0, Ldef/brt;->dKn:Ldef/brt$a;

    return-object p0
.end method

.method private b(Ldef/bqo;)V
    .locals 8

    .line 225
    instance-of v0, p1, Ldef/bqk;

    if-eqz v0, :cond_0

    .line 226
    check-cast p1, Ldef/bqk;

    invoke-direct {p0, p1}, Ldef/brt;->a(Ldef/bqk;)V

    goto/16 :goto_2

    .line 228
    :cond_0
    iget-object v0, p0, Ldef/brt;->dJE:Lio/requery/sql/bb;

    invoke-interface {v0}, Lio/requery/sql/bb;->aJJ()Lio/requery/sql/ak;

    move-result-object v0

    invoke-interface {v0, p1}, Lio/requery/sql/ak;->a(Ldef/bqo;)Ldef/bqo$b;

    move-result-object v0

    .line 229
    iget-object v1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {v0}, Ldef/bqo$b;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 230
    invoke-virtual {p1}, Ldef/bqo;->aIf()[Ljava/lang/Object;

    move-result-object v1

    array-length v1, v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ldef/bqo$b;->aJg()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 233
    :cond_1
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 235
    invoke-virtual {p1}, Ldef/bqo;->aIf()[Ljava/lang/Object;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    aget-object v4, v0, v2

    if-lez v3, :cond_2

    .line 237
    iget-object v5, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {v5}, Lio/requery/sql/av;->aKN()Lio/requery/sql/av;

    .line 239
    :cond_2
    instance-of v5, v4, Lio/requery/query/l;

    if-eqz v5, :cond_3

    .line 240
    move-object v5, v4

    check-cast v5, Lio/requery/query/l;

    .line 241
    sget-object v6, Ldef/brt$4;->dJM:[I

    invoke-interface {v5}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v7

    invoke-virtual {v7}, Lio/requery/query/ExpressionType;->ordinal()I

    move-result v7

    aget v6, v6, v7

    packed-switch v6, :pswitch_data_0

    .line 250
    iget-object v4, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-interface {v5}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    goto :goto_1

    .line 246
    :pswitch_0
    check-cast v4, Ldef/bqo;

    .line 247
    invoke-direct {p0, v4}, Ldef/brt;->b(Ldef/bqo;)V

    goto :goto_1

    .line 243
    :pswitch_1
    invoke-virtual {p0, v5}, Ldef/brt;->Q(Lio/requery/query/l;)V

    goto :goto_1

    .line 253
    :cond_3
    instance-of v5, v4, Ljava/lang/Class;

    if-eqz v5, :cond_4

    .line 254
    iget-object v4, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    const-string v5, "*"

    invoke-virtual {v4, v5}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    goto :goto_1

    .line 256
    :cond_4
    invoke-virtual {p1, v3}, Ldef/bqo;->qI(I)Lio/requery/query/l;

    move-result-object v5

    invoke-virtual {p0, v5, v4}, Ldef/brt;->d(Lio/requery/query/l;Ljava/lang/Object;)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 260
    :cond_5
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private b(Lio/requery/query/element/g;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/element/g<",
            "*>;)V"
        }
    .end annotation

    .line 286
    sget-object v0, Ldef/brt$4;->dKr:[I

    invoke-virtual {p1}, Lio/requery/query/element/g;->aIG()Lio/requery/query/element/JoinType;

    move-result-object v1

    invoke-virtual {v1}, Lio/requery/query/element/JoinType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 294
    :pswitch_0
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v1, v1, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->RIGHT:Lio/requery/sql/Keyword;

    aput-object v4, v1, v3

    sget-object v4, Lio/requery/sql/Keyword;->JOIN:Lio/requery/sql/Keyword;

    aput-object v4, v1, v2

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 291
    :pswitch_1
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v1, v1, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->LEFT:Lio/requery/sql/Keyword;

    aput-object v4, v1, v3

    sget-object v4, Lio/requery/sql/Keyword;->JOIN:Lio/requery/sql/Keyword;

    aput-object v4, v1, v2

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 288
    :pswitch_2
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v1, v1, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->INNER:Lio/requery/sql/Keyword;

    aput-object v4, v1, v3

    sget-object v4, Lio/requery/sql/Keyword;->JOIN:Lio/requery/sql/Keyword;

    aput-object v4, v1, v2

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 297
    :goto_0
    invoke-virtual {p1}, Lio/requery/query/element/g;->aIE()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 298
    iget-boolean v0, p0, Ldef/brt;->dKo:Z

    if-eqz v0, :cond_0

    .line 299
    iget-object v0, p0, Ldef/brt;->dKn:Ldef/brt$a;

    invoke-virtual {p1}, Lio/requery/query/element/g;->aIE()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/brt$a;->remove(Ljava/lang/String;)V

    .line 300
    iget-object v0, p0, Ldef/brt;->dKn:Ldef/brt$a;

    iget-object v1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/query/element/g;->aIE()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Ldef/brt$a;->a(Lio/requery/sql/av;Ljava/lang/String;)V

    goto :goto_1

    .line 302
    :cond_0
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/query/element/g;->aIE()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    goto :goto_1

    .line 304
    :cond_1
    invoke-virtual {p1}, Lio/requery/query/element/g;->aIF()Lio/requery/query/al;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 305
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 306
    invoke-virtual {p1}, Lio/requery/query/element/g;->aIF()Lio/requery/query/al;

    move-result-object v0

    check-cast v0, Lio/requery/query/element/m;

    invoke-virtual {p0, v0}, Ldef/brt;->a(Lio/requery/query/element/m;)V

    .line 307
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {v0}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object v0

    invoke-virtual {v0}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 308
    invoke-virtual {p1}, Lio/requery/query/element/g;->aIF()Lio/requery/query/al;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/query/al;->aHH()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 309
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/query/element/g;->aIF()Lio/requery/query/al;

    move-result-object v1

    invoke-interface {v1}, Lio/requery/query/al;->aHH()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object v0

    invoke-virtual {v0}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 312
    :cond_2
    :goto_1
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v1, v2, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->ON:Lio/requery/sql/Keyword;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 313
    invoke-virtual {p1}, Lio/requery/query/element/g;->aIH()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/element/f;

    .line 314
    invoke-virtual {p0, v0}, Ldef/brt;->a(Lio/requery/query/element/i;)V

    goto :goto_2

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public P(Lio/requery/query/l;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "*>;)V"
        }
    .end annotation

    .line 165
    invoke-direct {p0, p1}, Ldef/brt;->O(Lio/requery/query/l;)Ljava/lang/String;

    move-result-object v0

    .line 166
    instance-of v1, p1, Ldef/bqo;

    if-eqz v1, :cond_0

    .line 167
    check-cast p1, Ldef/bqo;

    invoke-direct {p0, p1}, Ldef/brt;->b(Ldef/bqo;)V

    goto :goto_1

    .line 168
    :cond_0
    iget-boolean v1, p0, Ldef/brt;->dKo:Z

    if-eqz v1, :cond_1

    if-nez v0, :cond_1

    .line 169
    invoke-interface {p1}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v1

    sget-object v2, Lio/requery/query/ExpressionType;->ATTRIBUTE:Lio/requery/query/ExpressionType;

    if-ne v1, v2, :cond_1

    .line 170
    iget-object v0, p0, Ldef/brt;->dKn:Ldef/brt$a;

    iget-object v1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {v0, v1, p1}, Ldef/brt$a;->b(Lio/requery/sql/av;Lio/requery/query/l;)V

    goto :goto_1

    :cond_1
    if-eqz v0, :cond_3

    .line 172
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    .line 175
    :cond_2
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_1

    .line 173
    :cond_3
    :goto_0
    invoke-direct {p0, p1}, Ldef/brt;->R(Lio/requery/query/l;)V

    :goto_1
    return-void
.end method

.method public Q(Lio/requery/query/l;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "*>;)V"
        }
    .end annotation

    .line 182
    invoke-direct {p0, p1}, Ldef/brt;->O(Lio/requery/query/l;)Ljava/lang/String;

    move-result-object v0

    .line 183
    instance-of v1, p1, Ldef/bqo;

    if-eqz v1, :cond_0

    .line 184
    check-cast p1, Ldef/bqo;

    invoke-direct {p0, p1}, Ldef/brt;->b(Ldef/bqo;)V

    goto :goto_0

    .line 185
    :cond_0
    iget-boolean v1, p0, Ldef/brt;->dKo:Z

    if-eqz v1, :cond_2

    .line 186
    instance-of v1, p1, Lio/requery/meta/a;

    if-eqz v1, :cond_1

    .line 187
    iget-object v1, p0, Ldef/brt;->dKn:Ldef/brt$a;

    iget-object v2, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    check-cast p1, Lio/requery/meta/a;

    invoke-virtual {v1, v2, p1}, Ldef/brt$a;->d(Lio/requery/sql/av;Lio/requery/meta/a;)V

    goto :goto_0

    .line 189
    :cond_1
    iget-object v1, p0, Ldef/brt;->dKn:Ldef/brt$a;

    iget-object v2, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {v1, v2, p1}, Ldef/brt$a;->b(Lio/requery/sql/av;Lio/requery/query/l;)V

    goto :goto_0

    .line 192
    :cond_2
    invoke-direct {p0, p1}, Ldef/brt;->R(Lio/requery/query/l;)V

    :goto_0
    if-eqz v0, :cond_3

    .line 194
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_3

    .line 195
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    const/4 v1, 0x1

    new-array v1, v1, [Lio/requery/sql/Keyword;

    const/4 v2, 0x0

    sget-object v3, Lio/requery/sql/Keyword;->AS:Lio/requery/sql/Keyword;

    aput-object v3, v1, v2

    invoke-virtual {p1, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 196
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    :cond_3
    return-void
.end method

.method public a(Lio/requery/query/Operator;)V
    .locals 5

    .line 455
    sget-object v0, Ldef/brt$4;->dKt:[I

    invoke-virtual {p1}, Lio/requery/query/Operator;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 502
    :pswitch_0
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v0, v2, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->NOT:Lio/requery/sql/Keyword;

    aput-object v2, v0, v1

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto/16 :goto_0

    .line 499
    :pswitch_1
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v0, v2, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->OR:Lio/requery/sql/Keyword;

    aput-object v2, v0, v1

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto/16 :goto_0

    .line 496
    :pswitch_2
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v0, v2, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->AND:Lio/requery/sql/Keyword;

    aput-object v2, v0, v1

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto/16 :goto_0

    .line 493
    :pswitch_3
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    const/4 v3, 0x3

    new-array v3, v3, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->IS:Lio/requery/sql/Keyword;

    aput-object v4, v3, v1

    sget-object v1, Lio/requery/sql/Keyword;->NOT:Lio/requery/sql/Keyword;

    aput-object v1, v3, v2

    sget-object v1, Lio/requery/sql/Keyword;->NULL:Lio/requery/sql/Keyword;

    aput-object v1, v3, v0

    invoke-virtual {p1, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto/16 :goto_0

    .line 490
    :pswitch_4
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v0, v0, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->IS:Lio/requery/sql/Keyword;

    aput-object v3, v0, v1

    sget-object v1, Lio/requery/sql/Keyword;->NULL:Lio/requery/sql/Keyword;

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto/16 :goto_0

    .line 487
    :pswitch_5
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v0, v2, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->BETWEEN:Lio/requery/sql/Keyword;

    aput-object v2, v0, v1

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 484
    :pswitch_6
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v0, v0, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->NOT:Lio/requery/sql/Keyword;

    aput-object v3, v0, v1

    sget-object v1, Lio/requery/sql/Keyword;->LIKE:Lio/requery/sql/Keyword;

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 481
    :pswitch_7
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v0, v2, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->LIKE:Lio/requery/sql/Keyword;

    aput-object v2, v0, v1

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 478
    :pswitch_8
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v0, v0, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->NOT:Lio/requery/sql/Keyword;

    aput-object v3, v0, v1

    sget-object v1, Lio/requery/sql/Keyword;->IN:Lio/requery/sql/Keyword;

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 475
    :pswitch_9
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v0, v2, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->IN:Lio/requery/sql/Keyword;

    aput-object v2, v0, v1

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 472
    :pswitch_a
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    const-string v0, ">="

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    goto :goto_0

    .line 469
    :pswitch_b
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    const-string v0, ">"

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    goto :goto_0

    .line 466
    :pswitch_c
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    const-string v0, "<="

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    goto :goto_0

    .line 463
    :pswitch_d
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    const-string v0, "<"

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    goto :goto_0

    .line 460
    :pswitch_e
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    const-string v0, "!="

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    goto :goto_0

    .line 457
    :pswitch_f
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    const-string v0, "="

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public a(Lio/requery/query/element/i;)V
    .locals 4

    .line 431
    invoke-interface {p1}, Lio/requery/query/element/i;->aIu()Lio/requery/query/element/LogicalOperator;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 433
    sget-object v2, Ldef/brt$4;->dKs:[I

    invoke-virtual {v0}, Lio/requery/query/element/LogicalOperator;->ordinal()I

    move-result v0

    aget v0, v2, v0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 438
    :pswitch_0
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v2, v2, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->OR:Lio/requery/sql/Keyword;

    aput-object v3, v2, v1

    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 435
    :pswitch_1
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-array v2, v2, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->AND:Lio/requery/sql/Keyword;

    aput-object v3, v2, v1

    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 442
    :cond_0
    :goto_0
    invoke-interface {p1}, Lio/requery/query/element/i;->aIt()Lio/requery/query/f;

    move-result-object p1

    .line 443
    invoke-interface {p1}, Lio/requery/query/f;->aHO()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lio/requery/query/f;

    if-eqz v0, :cond_1

    .line 445
    iget-object v2, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {v2}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 447
    :cond_1
    invoke-direct {p0, p1, v1}, Ldef/brt;->a(Lio/requery/query/f;I)V

    if-eqz v0, :cond_2

    .line 449
    iget-object p1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public a(Lio/requery/query/element/m;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/element/m<",
            "*>;)V"
        }
    .end annotation

    .line 509
    invoke-interface {p1}, Lio/requery/query/element/m;->aIz()Lio/requery/query/element/k;

    move-result-object v2

    .line 510
    new-instance p1, Ldef/brt;

    iget-object v1, p0, Ldef/brt;->dJE:Lio/requery/sql/bb;

    iget-object v3, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    iget-object v4, p0, Ldef/brt;->dKn:Ldef/brt$a;

    iget-boolean v5, p0, Ldef/brt;->dKk:Z

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Ldef/brt;-><init>(Lio/requery/sql/bb;Lio/requery/query/element/k;Lio/requery/sql/av;Ldef/brt$a;Z)V

    .line 511
    invoke-virtual {p1}, Ldef/brt;->aKZ()Ljava/lang/String;

    .line 512
    iget-object v0, p0, Ldef/brt;->dKl:Lio/requery/sql/f;

    if-eqz v0, :cond_0

    .line 513
    iget-object v0, p0, Ldef/brt;->dKl:Lio/requery/sql/f;

    invoke-virtual {p1}, Ldef/brt;->aKY()Lio/requery/sql/f;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/requery/sql/f;->a(Lio/requery/sql/f;)V

    :cond_0
    return-void
.end method

.method public aKX()Lio/requery/sql/av;
    .locals 1

    .line 85
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    return-object v0
.end method

.method public aKY()Lio/requery/sql/f;
    .locals 1

    .line 90
    iget-object v0, p0, Ldef/brt;->dKl:Lio/requery/sql/f;

    return-object v0
.end method

.method public aKZ()Ljava/lang/String;
    .locals 3

    .line 94
    iget-object v0, p0, Ldef/brt;->dKj:Ldef/brt$a;

    if-nez v0, :cond_0

    new-instance v0, Ldef/brt$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/brt$a;-><init>(Ldef/brt$1;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/brt;->dKj:Ldef/brt$a;

    :goto_0
    iput-object v0, p0, Ldef/brt;->dKn:Ldef/brt$a;

    .line 95
    iget-object v0, p0, Ldef/brt;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aIX()Ljava/util/Set;

    move-result-object v0

    .line 96
    iget-object v1, p0, Ldef/brt;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v1}, Lio/requery/query/element/k;->aIT()Ljava/util/Set;

    move-result-object v1

    .line 97
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_2

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :cond_2
    :goto_1
    iput-boolean v2, p0, Ldef/brt;->dKo:Z

    .line 98
    iget-object v0, p0, Ldef/brt;->dIv:Ldef/bsd;

    iget-object v1, p0, Ldef/brt;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0, p0, v1}, Ldef/bsd;->a(Ldef/bsa;Lio/requery/query/element/k;)V

    .line 99
    iget-object v0, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    invoke-virtual {v0}, Lio/requery/sql/av;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public aLa()V
    .locals 3

    .line 104
    iget-object v0, p0, Ldef/brt;->dGt:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aIX()Ljava/util/Set;

    move-result-object v0

    .line 105
    iget-object v1, p0, Ldef/brt;->dKm:Lio/requery/sql/av;

    new-instance v2, Ldef/brt$1;

    invoke-direct {v2, p0}, Ldef/brt$1;-><init>(Ldef/brt;)V

    invoke-virtual {v1, v0, v2}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    .line 119
    invoke-direct {p0}, Ldef/brt;->aLb()V

    return-void
.end method

.method public d(Lio/requery/query/l;Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x1

    .line 395
    invoke-direct {p0, p1, p2, v0}, Ldef/brt;->a(Lio/requery/query/l;Ljava/lang/Object;Z)V

    return-void
.end method
