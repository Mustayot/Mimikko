.class Lio/requery/sql/l;
.super Ljava/util/HashSet;
.source "CompositeTransactionListener.java"

# interfaces
.implements Lio/requery/an;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/HashSet<",
        "Lio/requery/an;",
        ">;",
        "Lio/requery/an;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ldef/btu<",
            "Lio/requery/an;",
            ">;>;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 31
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/btu;

    .line 32
    invoke-interface {v0}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/an;

    if-eqz v0, :cond_0

    .line 34
    invoke-virtual {p0, v0}, Lio/requery/sql/l;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public afterBegin(Lio/requery/TransactionIsolation;)V
    .locals 2

    .line 48
    invoke-virtual {p0}, Lio/requery/sql/l;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/an;

    .line 49
    invoke-interface {v1, p1}, Lio/requery/an;->afterBegin(Lio/requery/TransactionIsolation;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public afterCommit(Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation

    .line 62
    invoke-virtual {p0}, Lio/requery/sql/l;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/an;

    .line 63
    invoke-interface {v1, p1}, Lio/requery/an;->afterCommit(Ljava/util/Set;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public afterRollback(Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation

    .line 76
    invoke-virtual {p0}, Lio/requery/sql/l;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/an;

    .line 77
    invoke-interface {v1, p1}, Lio/requery/an;->afterRollback(Ljava/util/Set;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public beforeBegin(Lio/requery/TransactionIsolation;)V
    .locals 2

    .line 41
    invoke-virtual {p0}, Lio/requery/sql/l;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/an;

    .line 42
    invoke-interface {v1, p1}, Lio/requery/an;->beforeBegin(Lio/requery/TransactionIsolation;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public beforeCommit(Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation

    .line 55
    invoke-virtual {p0}, Lio/requery/sql/l;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/an;

    .line 56
    invoke-interface {v1, p1}, Lio/requery/an;->beforeCommit(Ljava/util/Set;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public beforeRollback(Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Lio/requery/sql/l;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/an;

    .line 70
    invoke-interface {v1, p1}, Lio/requery/an;->beforeRollback(Ljava/util/Set;)V

    goto :goto_0

    :cond_0
    return-void
.end method
