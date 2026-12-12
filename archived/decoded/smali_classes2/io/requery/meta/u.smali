.class public final Lio/requery/meta/u;
.super Ljava/lang/Object;
.source "Types.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b(Ljava/util/Set;Ljava/util/Set;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)Z"
        }
    .end annotation

    .line 27
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/r;

    .line 28
    invoke-interface {v0}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    .line 30
    invoke-interface {v1}, Lio/requery/meta/a;->aGO()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    .line 32
    invoke-interface {v1}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 33
    invoke-interface {v1}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object v2

    invoke-interface {v2}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/a;

    .line 35
    :cond_2
    invoke-interface {v1}, Lio/requery/meta/a;->aGF()Ldef/btu;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 36
    invoke-interface {v1}, Lio/requery/meta/a;->aGF()Ldef/btu;

    move-result-object v1

    invoke-interface {v1}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lio/requery/meta/a;

    :cond_3
    if-eqz v2, :cond_1

    .line 39
    invoke-interface {v2}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v1

    .line 40
    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method
