.class Lio/requery/sql/t$a;
.super Ljava/lang/Object;
.source "EntityDataStore.java"

# interfaces
.implements Lio/requery/sql/p;
.implements Lio/requery/sql/s;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/requery/sql/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/sql/p;",
        "Lio/requery/sql/s<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic dIz:Lio/requery/sql/t;


# direct methods
.method private constructor <init>(Lio/requery/sql/t;)V
    .locals 0

    .line 600
    iput-object p1, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/requery/sql/t;Lio/requery/sql/t$1;)V
    .locals 0

    .line 600
    invoke-direct {p0, p1}, Lio/requery/sql/t$a;-><init>(Lio/requery/sql/t;)V

    return-void
.end method


# virtual methods
.method public aJF()I
    .locals 1

    .line 684
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->k(Lio/requery/sql/t;)Lio/requery/sql/m;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/m;->aJF()I

    move-result v0

    return v0
.end method

.method public aJH()Lio/requery/f;
    .locals 1

    .line 705
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->m(Lio/requery/sql/t;)Lio/requery/f;

    move-result-object v0

    return-object v0
.end method

.method public aJJ()Lio/requery/sql/ak;
    .locals 1

    .line 695
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->f(Lio/requery/sql/t;)Lio/requery/sql/ak;

    move-result-object v0

    return-object v0
.end method

.method public aJK()Lio/requery/meta/f;
    .locals 1

    .line 700
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->a(Lio/requery/sql/t;)Lio/requery/meta/f;

    move-result-object v0

    return-object v0
.end method

.method public aJL()Lio/requery/sql/aq;
    .locals 1

    .line 710
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-virtual {v0}, Lio/requery/sql/t;->aKd()V

    .line 711
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->e(Lio/requery/sql/t;)Lio/requery/sql/aq;

    move-result-object v0

    return-object v0
.end method

.method public aJS()Lio/requery/sql/TransactionMode;
    .locals 1

    .line 739
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-virtual {v0}, Lio/requery/sql/t;->aKd()V

    .line 740
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->p(Lio/requery/sql/t;)Lio/requery/sql/TransactionMode;

    move-result-object v0

    return-object v0
.end method

.method public aJT()Lio/requery/TransactionIsolation;
    .locals 1

    .line 745
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->k(Lio/requery/sql/t;)Lio/requery/sql/m;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/m;->aJT()Lio/requery/TransactionIsolation;

    move-result-object v0

    return-object v0
.end method

.method public aJU()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ldef/btu<",
            "Lio/requery/an;",
            ">;>;"
        }
    .end annotation

    .line 729
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->k(Lio/requery/sql/t;)Lio/requery/sql/m;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/m;->aJU()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public aJW()Ljava/util/concurrent/Executor;
    .locals 1

    .line 750
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->k(Lio/requery/sql/t;)Lio/requery/sql/m;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/m;->aJW()Ljava/util/concurrent/Executor;

    move-result-object v0

    return-object v0
.end method

.method public aKc()Lio/requery/sql/j;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/sql/j<",
            "TT;>;"
        }
    .end annotation

    .line 673
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->i(Lio/requery/sql/t;)Lio/requery/sql/j;

    move-result-object v0

    return-object v0
.end method

.method public aKg()Lio/requery/sql/av$b;
    .locals 1

    .line 689
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-virtual {v0}, Lio/requery/sql/t;->aKd()V

    .line 690
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->l(Lio/requery/sql/t;)Lio/requery/sql/av$b;

    move-result-object v0

    return-object v0
.end method

.method public aKh()Ldef/bsd;
    .locals 3

    .line 716
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->n(Lio/requery/sql/t;)Ldef/bsd;

    move-result-object v0

    if-nez v0, :cond_0

    .line 717
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    new-instance v1, Ldef/bsd;

    invoke-virtual {p0}, Lio/requery/sql/t$a;->aJL()Lio/requery/sql/aq;

    move-result-object v2

    invoke-direct {v1, v2}, Ldef/bsd;-><init>(Lio/requery/sql/aq;)V

    invoke-static {v0, v1}, Lio/requery/sql/t;->a(Lio/requery/sql/t;Ldef/bsd;)Ldef/bsd;

    .line 719
    :cond_0
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->n(Lio/requery/sql/t;)Ldef/bsd;

    move-result-object v0

    return-object v0
.end method

.method public aKi()Lio/requery/sql/bj;
    .locals 1

    .line 724
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->o(Lio/requery/sql/t;)Lio/requery/sql/k;

    move-result-object v0

    return-object v0
.end method

.method public aKj()Lio/requery/sql/bn;
    .locals 1

    .line 734
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->b(Lio/requery/sql/t;)Lio/requery/sql/bn;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized ay(Ljava/lang/Class;)Lio/requery/sql/u;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "+TE;>;)",
            "Lio/requery/sql/u<",
            "TE;TT;>;"
        }
    .end annotation

    monitor-enter p0

    .line 650
    :try_start_0
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->g(Lio/requery/sql/t;)Lio/requery/util/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/requery/util/b;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/sql/u;

    if-nez v0, :cond_0

    .line 652
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-virtual {v0}, Lio/requery/sql/t;->aKd()V

    .line 653
    new-instance v0, Lio/requery/sql/u;

    iget-object v1, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v1}, Lio/requery/sql/t;->a(Lio/requery/sql/t;)Lio/requery/meta/f;

    move-result-object v1

    invoke-interface {v1, p1}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object v1

    iget-object v2, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-direct {v0, v1, p0, v2}, Lio/requery/sql/u;-><init>(Lio/requery/meta/r;Lio/requery/sql/s;Lio/requery/ae;)V

    .line 654
    iget-object v1, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v1}, Lio/requery/sql/t;->g(Lio/requery/sql/t;)Lio/requery/util/b;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 656
    :cond_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    .line 649
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized az(Ljava/lang/Class;)Lio/requery/sql/EntityWriter;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "+TE;>;)",
            "Lio/requery/sql/EntityWriter<",
            "TE;TT;>;"
        }
    .end annotation

    monitor-enter p0

    .line 662
    :try_start_0
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->h(Lio/requery/sql/t;)Lio/requery/util/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/requery/util/b;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/sql/EntityWriter;

    if-nez v0, :cond_0

    .line 664
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-virtual {v0}, Lio/requery/sql/t;->aKd()V

    .line 665
    new-instance v0, Lio/requery/sql/EntityWriter;

    iget-object v1, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v1}, Lio/requery/sql/t;->a(Lio/requery/sql/t;)Lio/requery/meta/f;

    move-result-object v1

    invoke-interface {v1, p1}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object v1

    iget-object v2, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-direct {v0, v1, p0, v2}, Lio/requery/sql/EntityWriter;-><init>(Lio/requery/meta/r;Lio/requery/sql/s;Lio/requery/ae;)V

    .line 666
    iget-object v1, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v1}, Lio/requery/sql/t;->h(Lio/requery/sql/t;)Lio/requery/util/b;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 668
    :cond_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    .line 661
    monitor-exit p0

    throw p1
.end method

.method public d(Ljava/lang/Object;Z)Lio/requery/proxy/i;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(TE;Z)",
            "Lio/requery/proxy/i<",
            "TE;>;"
        }
    .end annotation

    .line 604
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-virtual {v0}, Lio/requery/sql/t;->aKe()V

    .line 606
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->a(Lio/requery/sql/t;)Lio/requery/meta/f;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object v0

    .line 607
    invoke-interface {v0}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v1

    invoke-interface {v1, p1}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/proxy/i;

    if-eqz p2, :cond_1

    .line 608
    invoke-interface {v0}, Lio/requery/meta/r;->isReadOnly()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 609
    :cond_0
    new-instance p1, Lio/requery/ag;

    invoke-direct {p1}, Lio/requery/ag;-><init>()V

    throw p1

    :cond_1
    :goto_0
    if-eqz p2, :cond_2

    .line 612
    iget-object p2, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {p2}, Lio/requery/sql/t;->b(Lio/requery/sql/t;)Lio/requery/sql/bn;

    move-result-object p2

    invoke-virtual {p2}, Lio/requery/sql/bn;->aKU()Lio/requery/sql/x;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 613
    invoke-interface {p2}, Lio/requery/sql/x;->active()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 614
    invoke-interface {p2, p1}, Lio/requery/sql/x;->a(Lio/requery/proxy/i;)V

    :cond_2
    return-object p1
.end method

.method public declared-synchronized getConnection()Ljava/sql/Connection;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    .line 623
    :try_start_0
    iget-object v1, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v1}, Lio/requery/sql/t;->b(Lio/requery/sql/t;)Lio/requery/sql/bn;

    move-result-object v1

    invoke-virtual {v1}, Lio/requery/sql/bn;->aKU()Lio/requery/sql/x;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 625
    invoke-interface {v1}, Lio/requery/ak;->active()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 626
    instance-of v2, v1, Lio/requery/sql/p;

    if-eqz v2, :cond_0

    .line 627
    check-cast v1, Lio/requery/sql/p;

    .line 628
    invoke-interface {v1}, Lio/requery/sql/p;->getConnection()Ljava/sql/Connection;

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    .line 632
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->c(Lio/requery/sql/t;)Lio/requery/sql/p;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/p;->getConnection()Ljava/sql/Connection;

    move-result-object v0

    .line 633
    iget-object v1, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v1}, Lio/requery/sql/t;->d(Lio/requery/sql/t;)Lio/requery/sql/at;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 634
    new-instance v1, Lio/requery/sql/bg;

    iget-object v2, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v2}, Lio/requery/sql/t;->d(Lio/requery/sql/t;)Lio/requery/sql/at;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lio/requery/sql/bg;-><init>(Lio/requery/sql/at;Ljava/sql/Connection;)V

    move-object v0, v1

    .line 638
    :cond_1
    iget-object v1, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v1}, Lio/requery/sql/t;->e(Lio/requery/sql/t;)Lio/requery/sql/aq;

    move-result-object v1

    if-nez v1, :cond_2

    .line 639
    iget-object v1, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    new-instance v2, Ldef/bsn;

    invoke-direct {v2, v0}, Ldef/bsn;-><init>(Ljava/sql/Connection;)V

    invoke-static {v1, v2}, Lio/requery/sql/t;->a(Lio/requery/sql/t;Lio/requery/sql/aq;)Lio/requery/sql/aq;

    .line 641
    :cond_2
    iget-object v1, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v1}, Lio/requery/sql/t;->f(Lio/requery/sql/t;)Lio/requery/sql/ak;

    move-result-object v1

    if-nez v1, :cond_3

    .line 642
    iget-object v1, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    new-instance v2, Lio/requery/sql/ae;

    iget-object v3, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v3}, Lio/requery/sql/t;->e(Lio/requery/sql/t;)Lio/requery/sql/aq;

    move-result-object v3

    invoke-direct {v2, v3}, Lio/requery/sql/ae;-><init>(Lio/requery/sql/aq;)V

    invoke-static {v1, v2}, Lio/requery/sql/t;->a(Lio/requery/sql/t;Lio/requery/sql/ak;)Lio/requery/sql/ak;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 644
    :cond_3
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 621
    monitor-exit p0

    throw v0
.end method

.method public supportsBatchUpdates()Z
    .locals 1

    .line 678
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-virtual {v0}, Lio/requery/sql/t;->aKd()V

    .line 679
    iget-object v0, p0, Lio/requery/sql/t$a;->dIz:Lio/requery/sql/t;

    invoke-static {v0}, Lio/requery/sql/t;->j(Lio/requery/sql/t;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lio/requery/sql/t$a;->aJF()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
