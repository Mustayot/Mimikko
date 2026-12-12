.class public Ldef/ciz;
.super Ljava/lang/Object;
.source "QueryBuilder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static eeb:Z

.field public static eec:Z


# instance fields
.field private dGQ:Ljava/lang/Integer;

.field private dGR:Ljava/lang/Integer;

.field private final ecv:Ldef/chq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/chq<",
            "TT;*>;"
        }
    .end annotation
.end field

.field private final edS:Ljava/lang/String;

.field private final edT:Ldef/cja;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/cja<",
            "TT;>;"
        }
    .end annotation
.end field

.field private eed:Ljava/lang/StringBuilder;

.field private final eee:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/ciw<",
            "TT;*>;>;"
        }
    .end annotation
.end field

.field private eef:Z

.field private eeg:Ljava/lang/String;

.field private final values:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Ldef/chq;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/chq<",
            "TT;*>;)V"
        }
    .end annotation

    const-string v0, "T"

    .line 77
    invoke-direct {p0, p1, v0}, Ldef/ciz;-><init>(Ldef/chq;Ljava/lang/String;)V

    return-void
.end method

.method protected constructor <init>(Ldef/chq;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/chq<",
            "TT;*>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput-object p1, p0, Ldef/ciz;->ecv:Ldef/chq;

    .line 82
    iput-object p2, p0, Ldef/ciz;->edS:Ljava/lang/String;

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/ciz;->values:Ljava/util/List;

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/ciz;->eee:Ljava/util/List;

    .line 85
    new-instance v0, Ldef/cja;

    invoke-direct {v0, p1, p2}, Ldef/cja;-><init>(Ldef/chq;Ljava/lang/String;)V

    iput-object v0, p0, Ldef/ciz;->edT:Ldef/cja;

    const-string p1, " COLLATE NOCASE"

    .line 86
    iput-object p1, p0, Ldef/ciz;->eeg:Ljava/lang/String;

    return-void
.end method

.method private a(Ljava/lang/String;Ldef/chy;Ldef/chq;Ldef/chy;)Ldef/ciw;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ldef/chy;",
            "Ldef/chq<",
            "TJ;*>;",
            "Ldef/chy;",
            ")",
            "Ldef/ciw<",
            "TT;TJ;>;"
        }
    .end annotation

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "J"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/ciz;->eee:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 211
    new-instance v0, Ldef/ciw;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v2 .. v7}, Ldef/ciw;-><init>(Ljava/lang/String;Ldef/chy;Ldef/chq;Ldef/chy;Ljava/lang/String;)V

    .line 213
    iget-object p1, p0, Ldef/ciz;->eee:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private varargs a(Ljava/lang/String;[Ldef/chy;)V
    .locals 4

    .line 230
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p2, v1

    .line 231
    invoke-direct {p0}, Ldef/ciz;->aZc()V

    .line 232
    iget-object v3, p0, Ldef/ciz;->eed:Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3, v2}, Ldef/ciz;->a(Ljava/lang/StringBuilder;Ldef/chy;)Ljava/lang/StringBuilder;

    .line 233
    const-class v3, Ljava/lang/String;

    iget-object v2, v2, Ldef/chy;->dEX:Ljava/lang/Class;

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Ldef/ciz;->eeg:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 234
    iget-object v2, p0, Ldef/ciz;->eed:Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldef/ciz;->eeg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    :cond_0
    iget-object v2, p0, Ldef/ciz;->eed:Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private aZc()V
    .locals 2

    .line 90
    iget-object v0, p0, Ldef/ciz;->eed:Ljava/lang/StringBuilder;

    if-nez v0, :cond_0

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Ldef/ciz;->eed:Ljava/lang/StringBuilder;

    goto :goto_0

    .line 92
    :cond_0
    iget-object v0, p0, Ldef/ciz;->eed:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 93
    iget-object v0, p0, Ldef/ciz;->eed:Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    :goto_0
    return-void
.end method

.method private aZh()Ljava/lang/StringBuilder;
    .locals 4

    .line 311
    iget-object v0, p0, Ldef/ciz;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXo()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ldef/ciz;->edS:Ljava/lang/String;

    iget-object v2, p0, Ldef/ciz;->ecv:Ldef/chq;

    invoke-virtual {v2}, Ldef/chq;->aXr()[Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, p0, Ldef/ciz;->eef:Z

    invoke-static {v0, v1, v2, v3}, Ldef/cin;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 312
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 314
    iget-object v0, p0, Ldef/ciz;->edS:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Ldef/ciz;->e(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 316
    iget-object v0, p0, Ldef/ciz;->eed:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/ciz;->eed:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_0

    const-string v0, " ORDER BY "

    .line 317
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ldef/ciz;->eed:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    :cond_0
    return-object v1
.end method

.method public static b(Ldef/chq;)Ldef/ciz;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/chq<",
            "TT2;*>;)",
            "Ldef/ciz<",
            "TT2;>;"
        }
    .end annotation

    .line 73
    new-instance v0, Ldef/ciz;

    invoke-direct {v0, p0}, Ldef/ciz;-><init>(Ldef/chq;)V

    return-object v0
.end method

.method private d(Ljava/lang/StringBuilder;)I
    .locals 1

    .line 324
    iget-object v0, p0, Ldef/ciz;->dGQ:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    const-string v0, " LIMIT ?"

    .line 325
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    iget-object p1, p0, Ldef/ciz;->values:Ljava/util/List;

    iget-object v0, p0, Ldef/ciz;->dGQ:Ljava/lang/Integer;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 327
    iget-object p1, p0, Ldef/ciz;->values:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method private e(Ljava/lang/StringBuilder;)I
    .locals 1

    .line 334
    iget-object v0, p0, Ldef/ciz;->dGR:Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 335
    iget-object v0, p0, Ldef/ciz;->dGQ:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    const-string v0, " OFFSET ?"

    .line 338
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 339
    iget-object p1, p0, Ldef/ciz;->values:Ljava/util/List;

    iget-object v0, p0, Ldef/ciz;->dGR:Ljava/lang/Integer;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 340
    iget-object p1, p0, Ldef/ciz;->values:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    .line 336
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Offset cannot be set without limit"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method private e(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 5

    .line 396
    iget-object v0, p0, Ldef/ciz;->values:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 397
    iget-object v0, p0, Ldef/ciz;->eee:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/ciw;

    const-string v2, " JOIN "

    .line 398
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Ldef/ciw;->edP:Ldef/chq;

    invoke-virtual {v2}, Ldef/chq;->aXo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 399
    iget-object v2, v1, Ldef/ciw;->edS:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ON "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 400
    iget-object v2, v1, Ldef/ciw;->edO:Ljava/lang/String;

    iget-object v3, v1, Ldef/ciw;->edQ:Ldef/chy;

    invoke-static {p1, v2, v3}, Ldef/cin;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ldef/chy;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 401
    iget-object v2, v1, Ldef/ciw;->edS:Ljava/lang/String;

    iget-object v1, v1, Ldef/ciw;->edR:Ldef/chy;

    invoke-static {p1, v2, v1}, Ldef/cin;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ldef/chy;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 403
    :cond_0
    iget-object v0, p0, Ldef/ciz;->edT:Ldef/cja;

    invoke-virtual {v0}, Ldef/cja;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_1

    const-string v2, " WHERE "

    .line 405
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 406
    iget-object v2, p0, Ldef/ciz;->edT:Ldef/cja;

    iget-object v3, p0, Ldef/ciz;->values:Ljava/util/List;

    invoke-virtual {v2, p1, p2, v3}, Ldef/cja;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/List;)V

    .line 408
    :cond_1
    iget-object p2, p0, Ldef/ciz;->eee:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/ciw;

    .line 409
    iget-object v3, v2, Ldef/ciw;->edT:Ldef/cja;

    invoke-virtual {v3}, Ldef/cja;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    if-nez v0, :cond_3

    const-string v0, " WHERE "

    .line 411
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    goto :goto_2

    :cond_3
    const-string v3, " AND "

    .line 414
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 416
    :goto_2
    iget-object v3, v2, Ldef/ciw;->edT:Ldef/cja;

    iget-object v2, v2, Ldef/ciw;->edS:Ljava/lang/String;

    iget-object v4, p0, Ldef/ciz;->values:Ljava/util/List;

    invoke-virtual {v3, p1, v2, v4}, Ldef/cja;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_1

    :cond_4
    return-void
.end method

.method private pE(Ljava/lang/String;)V
    .locals 2

    .line 387
    sget-boolean v0, Ldef/ciz;->eeb:Z

    if-eqz v0, :cond_0

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Built SQL for query: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/chu;->d(Ljava/lang/String;)I

    .line 390
    :cond_0
    sget-boolean p1, Ldef/ciz;->eec:Z

    if-eqz p1, :cond_1

    .line 391
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Values for query: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ldef/ciz;->values:Ljava/util/List;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/chu;->d(Ljava/lang/String;)I

    :cond_1
    return-void
.end method


# virtual methods
.method public a(Ldef/chy;Ljava/lang/Class;)Ldef/ciw;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/chy;",
            "Ljava/lang/Class<",
            "TJ;>;)",
            "Ldef/ciw<",
            "TT;TJ;>;"
        }
    .end annotation

    .line 182
    iget-object v0, p0, Ldef/ciz;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXm()Ldef/chs;

    move-result-object v0

    invoke-virtual {v0, p2}, Ldef/chs;->ba(Ljava/lang/Class;)Ldef/chq;

    move-result-object p2

    .line 183
    invoke-virtual {p2}, Ldef/chq;->aXq()Ldef/chy;

    move-result-object v0

    .line 184
    iget-object v1, p0, Ldef/ciz;->edS:Ljava/lang/String;

    invoke-direct {p0, v1, p1, p2, v0}, Ldef/ciz;->a(Ljava/lang/String;Ldef/chy;Ldef/chq;Ldef/chy;)Ldef/ciw;

    move-result-object p1

    return-object p1
.end method

.method public a(Ldef/chy;Ljava/lang/Class;Ldef/chy;)Ldef/ciw;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/chy;",
            "Ljava/lang/Class<",
            "TJ;>;",
            "Ldef/chy;",
            ")",
            "Ldef/ciw<",
            "TT;TJ;>;"
        }
    .end annotation

    .line 192
    iget-object v0, p0, Ldef/ciz;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXm()Ldef/chs;

    move-result-object v0

    invoke-virtual {v0, p2}, Ldef/chs;->ba(Ljava/lang/Class;)Ldef/chq;

    move-result-object p2

    .line 193
    iget-object v0, p0, Ldef/ciz;->edS:Ljava/lang/String;

    invoke-direct {p0, v0, p1, p2, p3}, Ldef/ciz;->a(Ljava/lang/String;Ldef/chy;Ldef/chq;Ldef/chy;)Ldef/ciw;

    move-result-object p1

    return-object p1
.end method

.method public a(Ldef/ciw;Ldef/chy;Ljava/lang/Class;Ldef/chy;)Ldef/ciw;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ciw<",
            "*TT;>;",
            "Ldef/chy;",
            "Ljava/lang/Class<",
            "TJ;>;",
            "Ldef/chy;",
            ")",
            "Ldef/ciw<",
            "TT;TJ;>;"
        }
    .end annotation

    .line 204
    iget-object v0, p0, Ldef/ciz;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXm()Ldef/chs;

    move-result-object v0

    invoke-virtual {v0, p3}, Ldef/chs;->ba(Ljava/lang/Class;)Ldef/chq;

    move-result-object p3

    .line 205
    iget-object p1, p1, Ldef/ciw;->edS:Ljava/lang/String;

    invoke-direct {p0, p1, p2, p3, p4}, Ldef/ciz;->a(Ljava/lang/String;Ldef/chy;Ldef/chq;Ldef/chy;)Ldef/ciw;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Class;Ldef/chy;)Ldef/ciw;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<J:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TJ;>;",
            "Ldef/chy;",
            ")",
            "Ldef/ciw<",
            "TT;TJ;>;"
        }
    .end annotation

    .line 174
    iget-object v0, p0, Ldef/ciz;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXq()Ldef/chy;

    move-result-object v0

    invoke-virtual {p0, v0, p1, p2}, Ldef/ciz;->a(Ldef/chy;Ljava/lang/Class;Ldef/chy;)Ldef/ciw;

    move-result-object p1

    return-object p1
.end method

.method public a(Ldef/chy;Ljava/lang/String;)Ldef/ciz;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/chy;",
            "Ljava/lang/String;",
            ")",
            "Ldef/ciz<",
            "TT;>;"
        }
    .end annotation

    .line 242
    invoke-direct {p0}, Ldef/ciz;->aZc()V

    .line 243
    iget-object v0, p0, Ldef/ciz;->eed:Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0, p1}, Ldef/ciz;->a(Ljava/lang/StringBuilder;Ldef/chy;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 244
    iget-object p1, p0, Ldef/ciz;->eed:Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object p0
.end method

.method public varargs a([Ldef/chy;)Ldef/ciz;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ldef/chy;",
            ")",
            "Ldef/ciz<",
            "TT;>;"
        }
    .end annotation

    const-string v0, " ASC"

    .line 219
    invoke-direct {p0, v0, p1}, Ldef/ciz;->a(Ljava/lang/String;[Ldef/chy;)V

    return-object p0
.end method

.method protected a(Ljava/lang/StringBuilder;Ldef/chy;)Ljava/lang/StringBuilder;
    .locals 1

    .line 259
    iget-object v0, p0, Ldef/ciz;->edT:Ldef/cja;

    invoke-virtual {v0, p2}, Ldef/cja;->a(Ldef/chy;)V

    .line 260
    iget-object v0, p0, Ldef/ciz;->edS:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v0, 0x27

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object p2, p2, Ldef/chy;->ecy:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-object p1
.end method

.method public aYS()Ldef/cis;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/cis<",
            "TT;>;"
        }
    .end annotation

    .line 470
    invoke-virtual {p0}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->aYS()Ldef/cis;

    move-result-object v0

    return-object v0
.end method

.method public aYV()Ldef/cix;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/cix<",
            "TT;>;"
        }
    .end annotation

    .line 452
    invoke-virtual {p0}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->aYV()Ldef/cix;

    move-result-object v0

    return-object v0
.end method

.method public aYW()Ldef/cix;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/cix<",
            "TT;>;"
        }
    .end annotation

    .line 461
    invoke-virtual {p0}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->aYW()Ldef/cix;

    move-result-object v0

    return-object v0
.end method

.method public aYX()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 479
    invoke-virtual {p0}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->aYX()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public aYY()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 489
    invoke-virtual {p0}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->aYY()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public aZd()Ldef/ciz;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ciz<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 99
    iput-boolean v0, p0, Ldef/ciz;->eef:Z

    return-object p0
.end method

.method public aZe()Ldef/ciz;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ciz<",
            "TT;>;"
        }
    .end annotation

    .line 112
    iget-object v0, p0, Ldef/ciz;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXB()Ldef/cid;

    move-result-object v0

    invoke-interface {v0}, Ldef/cid;->aYi()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_0

    const-string v0, " COLLATE LOCALIZED"

    .line 113
    iput-object v0, p0, Ldef/ciz;->eeg:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public aZf()Ldef/ciy;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ciy<",
            "TT;>;"
        }
    .end annotation

    .line 285
    invoke-direct {p0}, Ldef/ciz;->aZh()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 286
    invoke-direct {p0, v0}, Ldef/ciz;->d(Ljava/lang/StringBuilder;)I

    move-result v1

    .line 287
    invoke-direct {p0, v0}, Ldef/ciz;->e(Ljava/lang/StringBuilder;)I

    move-result v2

    .line 289
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 290
    invoke-direct {p0, v0}, Ldef/ciz;->pE(Ljava/lang/String;)V

    .line 292
    iget-object v3, p0, Ldef/ciz;->ecv:Ldef/chq;

    iget-object v4, p0, Ldef/ciz;->values:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v0, v4, v1, v2}, Ldef/ciy;->b(Ldef/chq;Ljava/lang/String;[Ljava/lang/Object;II)Ldef/ciy;

    move-result-object v0

    return-object v0
.end method

.method public aZg()Ldef/ciu;
    .locals 5

    .line 300
    invoke-direct {p0}, Ldef/ciz;->aZh()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 301
    invoke-direct {p0, v0}, Ldef/ciz;->d(Ljava/lang/StringBuilder;)I

    move-result v1

    .line 302
    invoke-direct {p0, v0}, Ldef/ciz;->e(Ljava/lang/StringBuilder;)I

    move-result v2

    .line 304
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 305
    invoke-direct {p0, v0}, Ldef/ciz;->pE(Ljava/lang/String;)V

    .line 307
    iget-object v3, p0, Ldef/ciz;->ecv:Ldef/chq;

    iget-object v4, p0, Ldef/ciz;->values:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v0, v4, v1, v2}, Ldef/ciu;->a(Ldef/chq;Ljava/lang/String;[Ljava/lang/Object;II)Ldef/ciu;

    move-result-object v0

    return-object v0
.end method

.method public aZi()Ldef/civ;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/civ<",
            "TT;>;"
        }
    .end annotation

    .line 350
    iget-object v0, p0, Ldef/ciz;->eee:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 353
    iget-object v0, p0, Ldef/ciz;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXo()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 354
    invoke-static {v0, v1}, Ldef/cin;->f(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 355
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 359
    iget-object v1, p0, Ldef/ciz;->edS:Ljava/lang/String;

    invoke-direct {p0, v2, v1}, Ldef/ciz;->e(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 361
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 364
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ldef/ciz;->edS:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v4, 0x22

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\".\""

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 365
    invoke-direct {p0, v0}, Ldef/ciz;->pE(Ljava/lang/String;)V

    .line 367
    iget-object v1, p0, Ldef/ciz;->ecv:Ldef/chq;

    iget-object v2, p0, Ldef/ciz;->values:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v0, v2}, Ldef/civ;->c(Ldef/chq;Ljava/lang/String;[Ljava/lang/Object;)Ldef/civ;

    move-result-object v0

    return-object v0

    .line 351
    :cond_0
    new-instance v0, Ldef/cht;

    const-string v1, "JOINs are not supported for DELETE queries"

    invoke-direct {v0, v1}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public aZj()Ldef/cit;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/cit<",
            "TT;>;"
        }
    .end annotation

    .line 375
    iget-object v0, p0, Ldef/ciz;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXo()Ljava/lang/String;

    move-result-object v0

    .line 376
    iget-object v1, p0, Ldef/ciz;->edS:Ljava/lang/String;

    invoke-static {v0, v1}, Ldef/cin;->aW(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 377
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 378
    iget-object v0, p0, Ldef/ciz;->edS:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Ldef/ciz;->e(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 380
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 381
    invoke-direct {p0, v0}, Ldef/ciz;->pE(Ljava/lang/String;)V

    .line 383
    iget-object v1, p0, Ldef/ciz;->ecv:Ldef/chq;

    iget-object v2, p0, Ldef/ciz;->values:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v0, v2}, Ldef/cit;->a(Ldef/chq;Ljava/lang/String;[Ljava/lang/Object;)Ldef/cit;

    move-result-object v0

    return-object v0
.end method

.method public aZk()Ldef/cje;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/cje<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 435
    invoke-virtual {p0}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->aZa()Ldef/cje;

    move-result-object v0

    return-object v0
.end method

.method public aZl()Ldef/cje;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/cje<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cia;
    .end annotation

    .line 443
    invoke-virtual {p0}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->aYZ()Ldef/cje;

    move-result-object v0

    return-object v0
.end method

.method public varargs b(Ldef/cjb;[Ldef/cjb;)Ldef/ciz;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/cjb;",
            "[",
            "Ldef/cjb;",
            ")",
            "Ldef/ciz<",
            "TT;>;"
        }
    .end annotation

    .line 138
    iget-object v0, p0, Ldef/ciz;->edT:Ldef/cja;

    invoke-virtual {v0, p1, p2}, Ldef/cja;->c(Ldef/cjb;[Ldef/cjb;)V

    return-object p0
.end method

.method public varargs b([Ldef/chy;)Ldef/ciz;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ldef/chy;",
            ")",
            "Ldef/ciz<",
            "TT;>;"
        }
    .end annotation

    const-string v0, " DESC"

    .line 225
    invoke-direct {p0, v0, p1}, Ldef/ciz;->a(Ljava/lang/String;[Ldef/chy;)V

    return-object p0
.end method

.method public varargs b(Ldef/cjb;Ldef/cjb;[Ldef/cjb;)Ldef/cjb;
    .locals 2

    .line 157
    iget-object v0, p0, Ldef/ciz;->edT:Ldef/cja;

    const-string v1, " OR "

    invoke-virtual {v0, v1, p1, p2, p3}, Ldef/cja;->a(Ljava/lang/String;Ldef/cjb;Ldef/cjb;[Ldef/cjb;)Ldef/cjb;

    move-result-object p1

    return-object p1
.end method

.method public varargs c(Ldef/cjb;Ldef/cjb;[Ldef/cjb;)Ldef/cjb;
    .locals 2

    .line 166
    iget-object v0, p0, Ldef/ciz;->edT:Ldef/cja;

    const-string v1, " AND "

    invoke-virtual {v0, v1, p1, p2, p3}, Ldef/cja;->a(Ljava/lang/String;Ldef/cjb;Ldef/cjb;[Ldef/cjb;)Ldef/cjb;

    move-result-object p1

    return-object p1
.end method

.method public count()J
    .locals 2

    .line 498
    invoke-virtual {p0}, Ldef/ciz;->aZj()Ldef/cit;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cit;->count()J

    move-result-wide v0

    return-wide v0
.end method

.method public varargs d(Ldef/cjb;Ldef/cjb;[Ldef/cjb;)Ldef/ciz;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/cjb;",
            "Ldef/cjb;",
            "[",
            "Ldef/cjb;",
            ")",
            "Ldef/ciz<",
            "TT;>;"
        }
    .end annotation

    .line 147
    iget-object v0, p0, Ldef/ciz;->edT:Ldef/cja;

    invoke-virtual {p0, p1, p2, p3}, Ldef/ciz;->b(Ldef/cjb;Ldef/cjb;[Ldef/cjb;)Ldef/cjb;

    move-result-object p1

    const/4 p2, 0x0

    new-array p2, p2, [Ldef/cjb;

    invoke-virtual {v0, p1, p2}, Ldef/cja;->c(Ldef/cjb;[Ldef/cjb;)V

    return-object p0
.end method

.method public list()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 427
    invoke-virtual {p0}, Ldef/ciz;->aZf()Ldef/ciy;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ciy;->list()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public pC(Ljava/lang/String;)Ldef/ciz;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ldef/ciz<",
            "TT;>;"
        }
    .end annotation

    .line 126
    iget-object v0, p0, Ldef/ciz;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXB()Ldef/cid;

    move-result-object v0

    invoke-interface {v0}, Ldef/cid;->aYi()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    const-string v0, " "

    .line 127
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_1
    :goto_0
    iput-object p1, p0, Ldef/ciz;->eeg:Ljava/lang/String;

    :cond_2
    return-object p0
.end method

.method public pD(Ljava/lang/String;)Ldef/ciz;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ldef/ciz<",
            "TT;>;"
        }
    .end annotation

    .line 253
    invoke-direct {p0}, Ldef/ciz;->aZc()V

    .line 254
    iget-object v0, p0, Ldef/ciz;->eed:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object p0
.end method

.method public tc(I)Ldef/ciz;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ldef/ciz<",
            "TT;>;"
        }
    .end annotation

    .line 267
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Ldef/ciz;->dGQ:Ljava/lang/Integer;

    return-object p0
.end method

.method public td(I)Ldef/ciz;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ldef/ciz<",
            "TT;>;"
        }
    .end annotation

    .line 276
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Ldef/ciz;->dGR:Ljava/lang/Integer;

    return-object p0
.end method
