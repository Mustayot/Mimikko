.class Lio/requery/sql/bm;
.super Ljava/util/LinkedHashSet;
.source "TransactionEntitiesSet.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashSet<",
        "Lio/requery/proxy/i<",
        "*>;>;"
    }
.end annotation


# instance fields
.field private final cache:Lio/requery/f;

.field private final types:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lio/requery/f;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 33
    iput-object p1, p0, Lio/requery/sql/bm;->cache:Lio/requery/f;

    .line 34
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lio/requery/sql/bm;->types:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public add(Lio/requery/proxy/i;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/i<",
            "*>;)Z"
        }
    .end annotation

    .line 39
    invoke-super {p0, p1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 40
    iget-object v0, p0, Lio/requery/sql/bm;->types:Ljava/util/Set;

    invoke-virtual {p1}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic add(Ljava/lang/Object;)Z
    .locals 0

    .line 27
    check-cast p1, Lio/requery/proxy/i;

    invoke-virtual {p0, p1}, Lio/requery/sql/bm;->add(Lio/requery/proxy/i;)Z

    move-result p1

    return p1
.end method

.method public clear()V
    .locals 1

    .line 48
    invoke-super {p0}, Ljava/util/LinkedHashSet;->clear()V

    .line 49
    iget-object v0, p0, Lio/requery/sql/bm;->types:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method clearAndInvalidate()V
    .locals 4

    .line 53
    invoke-virtual {p0}, Lio/requery/sql/bm;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/i;

    .line 54
    invoke-virtual {v1}, Lio/requery/proxy/i;->aHB()V

    .line 55
    invoke-virtual {v1}, Lio/requery/proxy/i;->aHz()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 57
    iget-object v3, p0, Lio/requery/sql/bm;->cache:Lio/requery/f;

    invoke-virtual {v1}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v1

    invoke-interface {v1}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v3, v1, v2}, Lio/requery/f;->g(Ljava/lang/Class;Ljava/lang/Object;)V

    goto :goto_0

    .line 60
    :cond_1
    invoke-virtual {p0}, Lio/requery/sql/bm;->clear()V

    return-void
.end method

.method types()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lio/requery/sql/bm;->types:Ljava/util/Set;

    return-object v0
.end method
