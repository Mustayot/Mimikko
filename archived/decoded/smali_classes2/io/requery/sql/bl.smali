.class Lio/requery/sql/bl;
.super Ljava/lang/Object;
.source "ThreadLocalTransaction.java"

# interfaces
.implements Lio/requery/sql/p;
.implements Lio/requery/sql/x;


# instance fields
.field private final dJE:Lio/requery/sql/bb;

.field private final dKe:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lio/requery/sql/x;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lio/requery/sql/bb;)V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object v0, p0, Lio/requery/sql/bl;->dKe:Ljava/lang/ThreadLocal;

    .line 43
    iput-object p1, p0, Lio/requery/sql/bl;->dJE:Lio/requery/sql/bb;

    return-void
.end method


# virtual methods
.method public a(Lio/requery/TransactionIsolation;)Lio/requery/ak;
    .locals 6

    .line 53
    iget-object v0, p0, Lio/requery/sql/bl;->dKe:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/sql/x;

    if-nez v0, :cond_2

    .line 55
    iget-object v0, p0, Lio/requery/sql/bl;->dJE:Lio/requery/sql/bb;

    invoke-interface {v0}, Lio/requery/sql/bb;->aJH()Lio/requery/f;

    move-result-object v0

    .line 56
    iget-object v1, p0, Lio/requery/sql/bl;->dJE:Lio/requery/sql/bb;

    invoke-interface {v1}, Lio/requery/sql/bb;->aJS()Lio/requery/sql/TransactionMode;

    move-result-object v1

    .line 57
    new-instance v2, Lio/requery/sql/l;

    iget-object v3, p0, Lio/requery/sql/bl;->dJE:Lio/requery/sql/bb;

    .line 58
    invoke-interface {v3}, Lio/requery/sql/bb;->aJU()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Lio/requery/sql/l;-><init>(Ljava/util/Set;)V

    .line 60
    sget-object v3, Lio/requery/sql/TransactionMode;->MANAGED:Lio/requery/sql/TransactionMode;

    if-ne v1, v3, :cond_0

    new-instance v1, Lio/requery/sql/aj;

    iget-object v3, p0, Lio/requery/sql/bl;->dJE:Lio/requery/sql/bb;

    invoke-direct {v1, v2, v3, v0}, Lio/requery/sql/aj;-><init>(Lio/requery/an;Lio/requery/sql/p;Lio/requery/f;)V

    move-object v0, v1

    goto :goto_1

    :cond_0
    new-instance v3, Lio/requery/sql/q;

    iget-object v4, p0, Lio/requery/sql/bl;->dJE:Lio/requery/sql/bb;

    sget-object v5, Lio/requery/sql/TransactionMode;->NONE:Lio/requery/sql/TransactionMode;

    if-eq v1, v5, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-direct {v3, v2, v4, v0, v1}, Lio/requery/sql/q;-><init>(Lio/requery/an;Lio/requery/sql/p;Lio/requery/f;Z)V

    move-object v0, v3

    .line 64
    :goto_1
    iget-object v1, p0, Lio/requery/sql/bl;->dKe:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 66
    :cond_2
    invoke-interface {v0, p1}, Lio/requery/sql/x;->a(Lio/requery/TransactionIsolation;)Lio/requery/ak;

    return-object p0
.end method

.method public a(Lio/requery/proxy/i;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/i<",
            "*>;)V"
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lio/requery/sql/bl;->dKe:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/sql/x;

    if-eqz v0, :cond_0

    .line 98
    invoke-interface {v0, p1}, Lio/requery/sql/x;->a(Lio/requery/proxy/i;)V

    :cond_0
    return-void
.end method

.method public aFY()Lio/requery/ak;
    .locals 1

    .line 48
    iget-object v0, p0, Lio/requery/sql/bl;->dJE:Lio/requery/sql/bb;

    invoke-interface {v0}, Lio/requery/sql/bb;->aJT()Lio/requery/TransactionIsolation;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/requery/sql/bl;->a(Lio/requery/TransactionIsolation;)Lio/requery/ak;

    move-result-object v0

    return-object v0
.end method

.method public active()Z
    .locals 1

    .line 90
    iget-object v0, p0, Lio/requery/sql/bl;->dKe:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/ak;

    if-eqz v0, :cond_0

    .line 91
    invoke-interface {v0}, Lio/requery/ak;->active()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public close()V
    .locals 2

    .line 112
    iget-object v0, p0, Lio/requery/sql/bl;->dKe:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/ak;

    if-eqz v0, :cond_0

    .line 115
    :try_start_0
    invoke-interface {v0}, Lio/requery/ak;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 118
    iget-object v1, p0, Lio/requery/sql/bl;->dKe:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    throw v0

    :cond_0
    :goto_0
    iget-object v0, p0, Lio/requery/sql/bl;->dKe:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return-void
.end method

.method public commit()V
    .locals 1

    .line 72
    iget-object v0, p0, Lio/requery/sql/bl;->dKe:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/ak;

    if-eqz v0, :cond_0

    .line 76
    invoke-interface {v0}, Lio/requery/ak;->commit()V

    return-void

    .line 74
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public getConnection()Ljava/sql/Connection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lio/requery/sql/bl;->dKe:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/ak;

    .line 125
    instance-of v1, v0, Lio/requery/sql/p;

    if-eqz v1, :cond_0

    .line 126
    check-cast v0, Lio/requery/sql/p;

    invoke-interface {v0}, Lio/requery/sql/p;->getConnection()Ljava/sql/Connection;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public l(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lio/requery/sql/bl;->dKe:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/sql/x;

    if-eqz v0, :cond_0

    .line 106
    invoke-interface {v0, p1}, Lio/requery/sql/x;->l(Ljava/util/Collection;)V

    :cond_0
    return-void
.end method

.method public rollback()V
    .locals 1

    .line 81
    iget-object v0, p0, Lio/requery/sql/bl;->dKe:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/ak;

    if-eqz v0, :cond_0

    .line 85
    invoke-interface {v0}, Lio/requery/ak;->rollback()V

    return-void

    .line 83
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
