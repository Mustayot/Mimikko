.class Ldef/brt$a;
.super Ljava/lang/Object;
.source "DefaultOutput.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/brt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final dKu:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final dKv:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dKw:C


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 517
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 519
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldef/brt$a;->dKu:Ljava/util/Map;

    .line 520
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldef/brt$a;->dKv:Ljava/util/Set;

    const/16 v0, 0x61

    .line 521
    iput-char v0, p0, Ldef/brt$a;->dKw:C

    return-void
.end method

.method synthetic constructor <init>(Ldef/brt$1;)V
    .locals 0

    .line 517
    invoke-direct {p0}, Ldef/brt$a;-><init>()V

    return-void
.end method

.method private mF(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 524
    iget-object v0, p0, Ldef/brt$a;->dKu:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_1

    .line 526
    iget-char v0, p0, Ldef/brt$a;->dKw:C

    const/16 v1, 0x7a

    if-gt v0, v1, :cond_0

    .line 529
    iget-object v0, p0, Ldef/brt$a;->dKu:Ljava/util/Map;

    iget-char v1, p0, Ldef/brt$a;->dKw:C

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 530
    iget-char p1, p0, Ldef/brt$a;->dKw:C

    add-int/lit8 p1, p1, 0x1

    int-to-char p1, p1

    iput-char p1, p0, Ldef/brt$a;->dKw:C

    move-object v0, v1

    goto :goto_0

    .line 527
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_1
    :goto_0
    return-object v0
.end method


# virtual methods
.method a(Lio/requery/sql/av;Ljava/lang/String;)V
    .locals 2

    const-string v0, "\""

    const-string v1, ""

    .line 543
    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 544
    invoke-direct {p0, v0}, Ldef/brt$a;->mF(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 545
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1, v1}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 546
    iget-object p1, p0, Ldef/brt$a;->dKv:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method b(Lio/requery/sql/av;Lio/requery/query/l;)V
    .locals 3

    .line 556
    invoke-static {p2}, Ldef/brt;->S(Lio/requery/query/l;)Lio/requery/query/l;

    move-result-object v0

    .line 558
    invoke-interface {v0}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v1

    sget-object v2, Lio/requery/query/ExpressionType;->ATTRIBUTE:Lio/requery/query/ExpressionType;

    if-ne v1, v2, :cond_1

    .line 559
    check-cast v0, Lio/requery/meta/a;

    .line 560
    invoke-interface {p2}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v1

    sget-object v2, Lio/requery/query/ExpressionType;->ALIAS:Lio/requery/query/ExpressionType;

    if-ne v1, v2, :cond_0

    .line 562
    invoke-interface {v0}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v0

    .line 563
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v0}, Ldef/brt$a;->mF(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_0

    .line 565
    :cond_0
    invoke-virtual {p0, p1, v0}, Ldef/brt$a;->d(Lio/requery/sql/av;Lio/requery/meta/a;)V

    goto :goto_0

    .line 568
    :cond_1
    invoke-interface {v0}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object v0

    .line 569
    invoke-direct {p0, v0}, Ldef/brt$a;->mF(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 570
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    :goto_0
    return-void
.end method

.method d(Lio/requery/sql/av;Lio/requery/meta/a;)V
    .locals 1

    .line 550
    invoke-interface {p2}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v0

    .line 551
    invoke-direct {p0, v0}, Ldef/brt$a;->mF(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 552
    invoke-virtual {p1, v0, p2}, Lio/requery/sql/av;->a(Ljava/lang/String;Lio/requery/meta/a;)Lio/requery/sql/av;

    return-void
.end method

.method remove(Ljava/lang/String;)V
    .locals 2

    const-string v0, "\""

    const-string v1, ""

    .line 536
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 537
    iget-object v0, p0, Ldef/brt$a;->dKv:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 538
    iget-object v0, p0, Ldef/brt$a;->dKu:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
