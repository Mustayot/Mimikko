.class Lio/requery/proxy/e;
.super Lio/requery/proxy/k;
.source "CompositeEntityStateListener.java"

# interfaces
.implements Lio/requery/proxy/l;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/proxy/k<",
        "TT;>;",
        "Lio/requery/proxy/l;"
    }
.end annotation


# instance fields
.field private final entity:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 24
    invoke-direct {p0}, Lio/requery/proxy/k;-><init>()V

    .line 25
    iput-object p1, p0, Lio/requery/proxy/e;->entity:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public aHr()V
    .locals 3

    .line 30
    iget-object v0, p0, Lio/requery/proxy/e;->dFD:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/x;

    .line 31
    iget-object v2, p0, Lio/requery/proxy/e;->entity:Ljava/lang/Object;

    invoke-interface {v1, v2}, Lio/requery/proxy/x;->bB(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public aHs()V
    .locals 3

    .line 37
    iget-object v0, p0, Lio/requery/proxy/e;->dFG:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/u;

    .line 38
    iget-object v2, p0, Lio/requery/proxy/e;->entity:Ljava/lang/Object;

    invoke-interface {v1, v2}, Lio/requery/proxy/u;->by(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public aHt()V
    .locals 3

    .line 44
    iget-object v0, p0, Lio/requery/proxy/e;->dFB:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/w;

    .line 45
    iget-object v2, p0, Lio/requery/proxy/e;->entity:Ljava/lang/Object;

    invoke-interface {v1, v2}, Lio/requery/proxy/w;->bz(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public aHu()V
    .locals 3

    .line 51
    iget-object v0, p0, Lio/requery/proxy/e;->dFE:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/s;

    .line 52
    iget-object v2, p0, Lio/requery/proxy/e;->entity:Ljava/lang/Object;

    invoke-interface {v1, v2}, Lio/requery/proxy/s;->bw(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public aHv()V
    .locals 3

    .line 58
    iget-object v0, p0, Lio/requery/proxy/e;->dFC:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/v;

    .line 59
    iget-object v2, p0, Lio/requery/proxy/e;->entity:Ljava/lang/Object;

    invoke-interface {v1, v2}, Lio/requery/proxy/v;->bA(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public aHw()V
    .locals 3

    .line 65
    iget-object v0, p0, Lio/requery/proxy/e;->dFF:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/r;

    .line 66
    iget-object v2, p0, Lio/requery/proxy/e;->entity:Ljava/lang/Object;

    invoke-interface {v1, v2}, Lio/requery/proxy/r;->bx(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public aHx()V
    .locals 3

    .line 72
    iget-object v0, p0, Lio/requery/proxy/e;->dFH:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/t;

    .line 73
    iget-object v2, p0, Lio/requery/proxy/e;->entity:Ljava/lang/Object;

    invoke-interface {v1, v2}, Lio/requery/proxy/t;->bv(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method
