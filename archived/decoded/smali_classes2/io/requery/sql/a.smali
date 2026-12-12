.class final Lio/requery/sql/a;
.super Ljava/lang/Object;
.source "Attributes.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(Ljava/lang/Object;Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 1

    if-eqz p0, :cond_0

    .line 59
    invoke-interface {p1}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object p1

    invoke-static {p1}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object p1

    .line 60
    invoke-interface {p1}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v0

    .line 61
    invoke-interface {v0}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v0

    invoke-interface {v0, p0}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/requery/proxy/i;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method static a(Ljava/util/Collection;Ldef/btt;)[Lio/requery/meta/a;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "Lio/requery/meta/a<",
            "TE;*>;>;",
            "Ldef/btt<",
            "Lio/requery/meta/a<",
            "TE;*>;>;)[",
            "Lio/requery/meta/a<",
            "TE;*>;"
        }
    .end annotation

    .line 47
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 48
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    if-eqz p1, :cond_1

    .line 49
    invoke-interface {p1, v1}, Ldef/btt;->test(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 50
    :cond_1
    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 53
    :cond_2
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->size()I

    move-result p0

    new-array p0, p0, [Lio/requery/meta/a;

    .line 54
    invoke-virtual {v0, p0}, Ljava/util/LinkedHashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lio/requery/meta/a;

    return-object p0
.end method

.method static h(Ldef/btu;)Lio/requery/meta/n;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/btu;",
            ")",
            "Lio/requery/meta/n<",
            "TE;TV;>;"
        }
    .end annotation

    .line 38
    invoke-interface {p0}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/requery/meta/a;

    invoke-static {p0}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object p0

    return-object p0
.end method

.method static n(Lio/requery/meta/a;)Lio/requery/meta/n;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/meta/a;",
            ")",
            "Lio/requery/meta/n<",
            "TE;TV;>;"
        }
    .end annotation

    .line 31
    instance-of v0, p0, Ldef/btu;

    if-eqz v0, :cond_0

    .line 32
    check-cast p0, Ldef/btu;

    invoke-static {p0}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object p0

    return-object p0

    .line 34
    :cond_0
    check-cast p0, Lio/requery/meta/n;

    return-object p0
.end method

.method static qJ(I)[Lio/requery/meta/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(I)[",
            "Lio/requery/meta/a<",
            "TE;*>;"
        }
    .end annotation

    .line 42
    new-array p0, p0, [Lio/requery/meta/a;

    return-object p0
.end method
