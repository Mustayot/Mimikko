.class Lio/requery/sql/j;
.super Lio/requery/proxy/k;
.source "CompositeEntityListener.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/proxy/k<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private dHM:Z


# direct methods
.method constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lio/requery/proxy/k;-><init>()V

    return-void
.end method


# virtual methods
.method a(Ljava/lang/Object;Lio/requery/proxy/i;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lio/requery/proxy/i<",
            "+TT;>;)V"
        }
    .end annotation

    .line 38
    iget-boolean v0, p0, Lio/requery/sql/j;->dHM:Z

    if-eqz v0, :cond_0

    .line 39
    iget-object v0, p0, Lio/requery/sql/j;->dFD:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/x;

    .line 40
    invoke-interface {v1, p1}, Lio/requery/proxy/x;->bB(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 44
    invoke-virtual {p2}, Lio/requery/proxy/i;->aHr()V

    :cond_1
    return-void
.end method

.method b(Ljava/lang/Object;Lio/requery/proxy/i;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lio/requery/proxy/i<",
            "+TT;>;)V"
        }
    .end annotation

    .line 49
    iget-boolean v0, p0, Lio/requery/sql/j;->dHM:Z

    if-eqz v0, :cond_0

    .line 50
    iget-object v0, p0, Lio/requery/sql/j;->dFG:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/u;

    .line 51
    invoke-interface {v1, p1}, Lio/requery/proxy/u;->by(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 55
    invoke-virtual {p2}, Lio/requery/proxy/i;->aHs()V

    :cond_1
    return-void
.end method

.method c(Ljava/lang/Object;Lio/requery/proxy/i;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lio/requery/proxy/i<",
            "+TT;>;)V"
        }
    .end annotation

    .line 60
    iget-boolean v0, p0, Lio/requery/sql/j;->dHM:Z

    if-eqz v0, :cond_0

    .line 61
    iget-object v0, p0, Lio/requery/sql/j;->dFB:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/w;

    .line 62
    invoke-interface {v1, p1}, Lio/requery/proxy/w;->bz(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 66
    invoke-virtual {p2}, Lio/requery/proxy/i;->aHt()V

    :cond_1
    return-void
.end method

.method d(Ljava/lang/Object;Lio/requery/proxy/i;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lio/requery/proxy/i<",
            "+TT;>;)V"
        }
    .end annotation

    .line 71
    iget-boolean v0, p0, Lio/requery/sql/j;->dHM:Z

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Lio/requery/sql/j;->dFE:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/s;

    .line 73
    invoke-interface {v1, p1}, Lio/requery/proxy/s;->bw(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 77
    invoke-virtual {p2}, Lio/requery/proxy/i;->aHu()V

    :cond_1
    return-void
.end method

.method e(Ljava/lang/Object;Lio/requery/proxy/i;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lio/requery/proxy/i<",
            "+TT;>;)V"
        }
    .end annotation

    .line 82
    iget-boolean v0, p0, Lio/requery/sql/j;->dHM:Z

    if-eqz v0, :cond_0

    .line 83
    iget-object v0, p0, Lio/requery/sql/j;->dFC:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/v;

    .line 84
    invoke-interface {v1, p1}, Lio/requery/proxy/v;->bA(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 88
    invoke-virtual {p2}, Lio/requery/proxy/i;->aHv()V

    :cond_1
    return-void
.end method

.method f(Ljava/lang/Object;Lio/requery/proxy/i;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lio/requery/proxy/i<",
            "+TT;>;)V"
        }
    .end annotation

    .line 93
    iget-boolean v0, p0, Lio/requery/sql/j;->dHM:Z

    if-eqz v0, :cond_0

    .line 94
    iget-object v0, p0, Lio/requery/sql/j;->dFF:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/r;

    .line 95
    invoke-interface {v1, p1}, Lio/requery/proxy/r;->bx(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 99
    invoke-virtual {p2}, Lio/requery/proxy/i;->aHw()V

    :cond_1
    return-void
.end method

.method g(Ljava/lang/Object;Lio/requery/proxy/i;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lio/requery/proxy/i<",
            "+TT;>;)V"
        }
    .end annotation

    .line 104
    iget-boolean v0, p0, Lio/requery/sql/j;->dHM:Z

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lio/requery/sql/j;->dFH:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/t;

    .line 106
    invoke-interface {v1, p1}, Lio/requery/proxy/t;->bv(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 110
    invoke-virtual {p2}, Lio/requery/proxy/i;->aHx()V

    :cond_1
    return-void
.end method

.method go(Z)V
    .locals 0

    .line 34
    iput-boolean p1, p0, Lio/requery/sql/j;->dHM:Z

    return-void
.end method
