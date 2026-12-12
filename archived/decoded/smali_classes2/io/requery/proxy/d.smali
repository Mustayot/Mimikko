.class public Lio/requery/proxy/d;
.super Ljava/lang/Object;
.source "CollectionInitializer.java"

# interfaces
.implements Lio/requery/proxy/aa;
.implements Lio/requery/proxy/o;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/proxy/aa<",
        "TE;TV;>;",
        "Lio/requery/proxy/o<",
        "TE;TV;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/proxy/i;Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/meta/a<",
            "TE;TV;>;)TV;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 37
    invoke-virtual {p0, p1, p2, v0}, Lio/requery/proxy/d;->a(Lio/requery/proxy/i;Lio/requery/meta/a;Ldef/btu;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Lio/requery/proxy/i;Lio/requery/meta/a;Ldef/btu;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/meta/a<",
            "TE;TV;>;",
            "Ldef/btu<",
            "+",
            "Lio/requery/query/aj<",
            "TU;>;>;)TV;"
        }
    .end annotation

    .line 44
    invoke-interface {p2}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v0

    .line 45
    new-instance v1, Lio/requery/proxy/c;

    invoke-direct {v1, p1, p2}, Lio/requery/proxy/c;-><init>(Lio/requery/proxy/i;Lio/requery/meta/a;)V

    if-nez p3, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 46
    :cond_0
    invoke-interface {p3}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/aj;

    .line 48
    :goto_0
    const-class p3, Ljava/util/Set;

    if-ne v0, p3, :cond_3

    .line 49
    invoke-interface {p2}, Lio/requery/meta/a;->aGH()Ldef/btu;

    move-result-object p3

    if-nez p3, :cond_1

    new-instance p3, Ljava/util/HashSet;

    invoke-direct {p3}, Ljava/util/HashSet;-><init>()V

    goto :goto_1

    :cond_1
    new-instance p3, Ljava/util/LinkedHashSet;

    invoke-direct {p3}, Ljava/util/LinkedHashSet;-><init>()V

    :goto_1
    if-eqz p1, :cond_2

    .line 52
    invoke-interface {p1, p3}, Lio/requery/query/aj;->f(Ljava/util/Collection;)Ljava/util/Collection;

    .line 54
    :cond_2
    new-instance p1, Lio/requery/util/m;

    invoke-direct {p1, p3, v1}, Lio/requery/util/m;-><init>(Ljava/util/Set;Lio/requery/util/e;)V

    goto :goto_2

    .line 55
    :cond_3
    const-class p3, Ljava/util/List;

    if-ne v0, p3, :cond_5

    .line 56
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_4

    .line 58
    invoke-interface {p1, p3}, Lio/requery/query/aj;->f(Ljava/util/Collection;)Ljava/util/Collection;

    .line 60
    :cond_4
    new-instance p1, Lio/requery/util/l;

    invoke-direct {p1, p3, v1}, Lio/requery/util/l;-><init>(Ljava/util/List;Lio/requery/util/e;)V

    .line 64
    :goto_2
    invoke-interface {p2}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 62
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Unsupported collection type "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
