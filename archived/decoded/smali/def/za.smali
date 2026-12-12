.class final Ldef/za;
.super Ljava/lang/Object;
.source "ForwardLongestSelector.java"

# interfaces
.implements Ldef/zi;


# static fields
.field static final aSR:Ldef/yz$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    new-instance v0, Ldef/yz$a;

    invoke-direct {v0}, Ldef/yz$a;-><init>()V

    sput-object v0, Ldef/za;->aSR:Ldef/yz$a;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public e(Ljava/util/Collection;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ldef/ceg;",
            ">;)",
            "Ljava/util/List<",
            "Ldef/ceg;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 28
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 30
    sget-object p1, Ldef/za;->aSR:Ldef/yz$a;

    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 p1, -0x1

    .line 34
    new-instance v1, Ljava/util/TreeSet;

    invoke-direct {v1}, Ljava/util/TreeSet;-><init>()V

    .line 36
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/ceg;

    .line 37
    invoke-virtual {v3}, Ldef/ceg;->getStart()I

    move-result v4

    if-le v4, p1, :cond_1

    invoke-virtual {v3}, Ldef/ceg;->getEnd()I

    move-result v4

    if-le v4, p1, :cond_1

    .line 38
    invoke-virtual {v3}, Ldef/ceg;->getEnd()I

    move-result p1

    goto :goto_0

    .line 40
    :cond_1
    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 44
    :cond_2
    invoke-interface {v0, v1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    return-object v0
.end method
