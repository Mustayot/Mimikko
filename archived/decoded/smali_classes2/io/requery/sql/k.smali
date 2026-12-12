.class Lio/requery/sql/k;
.super Ljava/lang/Object;
.source "CompositeStatementListener.java"

# interfaces
.implements Lio/requery/sql/bj;


# instance fields
.field private final la:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/sql/bj;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/sql/bj;",
            ">;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lio/requery/sql/k;->la:Ljava/util/Set;

    if-eqz p1, :cond_0

    .line 29
    iget-object v0, p0, Lio/requery/sql/k;->la:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/bj;)V
    .locals 1

    .line 34
    iget-object v0, p0, Lio/requery/sql/k;->la:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Ljava/sql/Statement;)V
    .locals 2

    .line 78
    iget-object v0, p0, Lio/requery/sql/k;->la:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/sql/bj;

    .line 79
    invoke-interface {v1, p1}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Ljava/sql/Statement;I)V
    .locals 2

    .line 50
    iget-object v0, p0, Lio/requery/sql/k;->la:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/sql/bj;

    .line 51
    invoke-interface {v1, p1, p2}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Ljava/sql/Statement;Ljava/lang/String;)V
    .locals 2

    .line 57
    iget-object v0, p0, Lio/requery/sql/k;->la:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/sql/bj;

    .line 58
    invoke-interface {v1, p1, p2}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V
    .locals 2

    .line 43
    iget-object v0, p0, Lio/requery/sql/k;->la:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/sql/bj;

    .line 44
    invoke-interface {v1, p1, p2, p3}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Ljava/sql/Statement;[I)V
    .locals 2

    .line 64
    iget-object v0, p0, Lio/requery/sql/k;->la:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/sql/bj;

    .line 65
    invoke-interface {v1, p1, p2}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;[I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public b(Lio/requery/sql/bj;)V
    .locals 1

    .line 38
    iget-object v0, p0, Lio/requery/sql/k;->la:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V
    .locals 2

    .line 71
    iget-object v0, p0, Lio/requery/sql/k;->la:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/sql/bj;

    .line 72
    invoke-interface {v1, p1, p2, p3}, Lio/requery/sql/bj;->b(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V

    goto :goto_0

    :cond_0
    return-void
.end method
