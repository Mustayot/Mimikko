.class Lio/requery/sql/aj;
.super Ljava/lang/Object;
.source "ManagedTransaction.java"

# interfaces
.implements Lio/requery/sql/p;
.implements Lio/requery/sql/x;
.implements Ljavax/transaction/Synchronization;


# instance fields
.field private avV:Z

.field private completed:Z

.field private final dHN:Lio/requery/sql/p;

.field private dIb:Ljava/sql/Connection;

.field private final dIc:Lio/requery/sql/bm;

.field private final dId:Lio/requery/an;

.field private dIf:Ljava/sql/Connection;

.field private dIg:Z

.field private dJA:Z

.field private dJy:Ljavax/transaction/TransactionSynchronizationRegistry;

.field private dJz:Ljavax/transaction/UserTransaction;


# direct methods
.method constructor <init>(Lio/requery/an;Lio/requery/sql/p;Lio/requery/f;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/an;

    iput-object p1, p0, Lio/requery/sql/aj;->dId:Lio/requery/an;

    .line 66
    invoke-static {p2}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/sql/p;

    iput-object p1, p0, Lio/requery/sql/aj;->dHN:Lio/requery/sql/p;

    .line 67
    new-instance p1, Lio/requery/sql/bm;

    invoke-direct {p1, p3}, Lio/requery/sql/bm;-><init>(Lio/requery/f;)V

    iput-object p1, p0, Lio/requery/sql/aj;->dIc:Lio/requery/sql/bm;

    return-void
.end method

.method private aKr()Ljavax/transaction/TransactionSynchronizationRegistry;
    .locals 2

    .line 71
    iget-object v0, p0, Lio/requery/sql/aj;->dJy:Ljavax/transaction/TransactionSynchronizationRegistry;

    if-nez v0, :cond_0

    :try_start_0
    const-string v0, "java:comp/TransactionSynchronizationRegistry"

    .line 73
    invoke-static {v0}, Ljavax/naming/InitialContext;->doLookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/transaction/TransactionSynchronizationRegistry;

    iput-object v0, p0, Lio/requery/sql/aj;->dJy:Ljavax/transaction/TransactionSynchronizationRegistry;
    :try_end_0
    .catch Ljavax/naming/NamingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 75
    new-instance v1, Lio/requery/al;

    invoke-direct {v1, v0}, Lio/requery/al;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 78
    :cond_0
    :goto_0
    iget-object v0, p0, Lio/requery/sql/aj;->dJy:Ljavax/transaction/TransactionSynchronizationRegistry;

    return-object v0
.end method

.method private aKs()Ljavax/transaction/UserTransaction;
    .locals 2

    .line 82
    iget-object v0, p0, Lio/requery/sql/aj;->dJz:Ljavax/transaction/UserTransaction;

    if-nez v0, :cond_0

    :try_start_0
    const-string v0, "java:comp/UserTransaction"

    .line 84
    invoke-static {v0}, Ljavax/naming/InitialContext;->doLookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/transaction/UserTransaction;

    iput-object v0, p0, Lio/requery/sql/aj;->dJz:Ljavax/transaction/UserTransaction;
    :try_end_0
    .catch Ljavax/naming/NamingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 86
    new-instance v1, Lio/requery/al;

    invoke-direct {v1, v0}, Lio/requery/al;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 89
    :cond_0
    :goto_0
    iget-object v0, p0, Lio/requery/sql/aj;->dJz:Ljavax/transaction/UserTransaction;

    return-object v0
.end method


# virtual methods
.method public a(Lio/requery/TransactionIsolation;)Lio/requery/ak;
    .locals 1

    if-nez p1, :cond_0

    .line 131
    invoke-virtual {p0}, Lio/requery/sql/aj;->aFY()Lio/requery/ak;

    move-result-object p1

    return-object p1

    .line 129
    :cond_0
    new-instance p1, Lio/requery/al;

    const-string v0, "isolation can\'t be specified in managed mode"

    invoke-direct {p1, v0}, Lio/requery/al;-><init>(Ljava/lang/String;)V

    throw p1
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

    .line 218
    iget-object v0, p0, Lio/requery/sql/aj;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v0, p1}, Lio/requery/sql/bm;->add(Lio/requery/proxy/i;)Z

    return-void
.end method

.method public aFY()Lio/requery/ak;
    .locals 3

    .line 99
    invoke-virtual {p0}, Lio/requery/sql/aj;->active()Z

    move-result v0

    if-nez v0, :cond_1

    .line 102
    iget-object v0, p0, Lio/requery/sql/aj;->dId:Lio/requery/an;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lio/requery/an;->beforeBegin(Lio/requery/TransactionIsolation;)V

    .line 103
    invoke-direct {p0}, Lio/requery/sql/aj;->aKr()Ljavax/transaction/TransactionSynchronizationRegistry;

    move-result-object v0

    invoke-interface {v0}, Ljavax/transaction/TransactionSynchronizationRegistry;->getTransactionStatus()I

    move-result v0

    const/4 v2, 0x6

    if-ne v0, v2, :cond_0

    .line 106
    :try_start_0
    invoke-direct {p0}, Lio/requery/sql/aj;->aKs()Ljavax/transaction/UserTransaction;

    move-result-object v0

    invoke-interface {v0}, Ljavax/transaction/UserTransaction;->begin()V

    const/4 v0, 0x1

    .line 107
    iput-boolean v0, p0, Lio/requery/sql/aj;->dJA:Z
    :try_end_0
    .catch Ljavax/transaction/NotSupportedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljavax/transaction/SystemException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 109
    new-instance v1, Lio/requery/al;

    invoke-direct {v1, v0}, Lio/requery/al;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 112
    :cond_0
    :goto_0
    invoke-direct {p0}, Lio/requery/sql/aj;->aKr()Ljavax/transaction/TransactionSynchronizationRegistry;

    move-result-object v0

    invoke-interface {v0, p0}, Ljavax/transaction/TransactionSynchronizationRegistry;->registerInterposedSynchronization(Ljavax/transaction/Synchronization;)V

    .line 114
    :try_start_1
    iget-object v0, p0, Lio/requery/sql/aj;->dHN:Lio/requery/sql/p;

    invoke-interface {v0}, Lio/requery/sql/p;->getConnection()Ljava/sql/Connection;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/aj;->dIb:Ljava/sql/Connection;
    :try_end_1
    .catch Ljava/sql/SQLException; {:try_start_1 .. :try_end_1} :catch_1

    .line 118
    new-instance v0, Lio/requery/sql/bq;

    iget-object v2, p0, Lio/requery/sql/aj;->dIb:Ljava/sql/Connection;

    invoke-direct {v0, v2}, Lio/requery/sql/bq;-><init>(Ljava/sql/Connection;)V

    iput-object v0, p0, Lio/requery/sql/aj;->dIf:Ljava/sql/Connection;

    const/4 v0, 0x0

    .line 119
    iput-boolean v0, p0, Lio/requery/sql/aj;->avV:Z

    .line 120
    iput-boolean v0, p0, Lio/requery/sql/aj;->dIg:Z

    .line 121
    iget-object v0, p0, Lio/requery/sql/aj;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v0}, Lio/requery/sql/bm;->clear()V

    .line 122
    iget-object v0, p0, Lio/requery/sql/aj;->dId:Lio/requery/an;

    invoke-interface {v0, v1}, Lio/requery/an;->afterBegin(Lio/requery/TransactionIsolation;)V

    return-object p0

    :catch_1
    move-exception v0

    .line 116
    new-instance v1, Lio/requery/al;

    invoke-direct {v1, v0}, Lio/requery/al;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 100
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "transaction already active"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public aKt()V
    .locals 0

    return-void
.end method

.method public active()Z
    .locals 1

    .line 194
    invoke-direct {p0}, Lio/requery/sql/aj;->aKr()Ljavax/transaction/TransactionSynchronizationRegistry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 195
    invoke-interface {v0}, Ljavax/transaction/TransactionSynchronizationRegistry;->getTransactionStatus()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public close()V
    .locals 2

    .line 136
    iget-object v0, p0, Lio/requery/sql/aj;->dIb:Ljava/sql/Connection;

    if-eqz v0, :cond_1

    .line 137
    iget-boolean v0, p0, Lio/requery/sql/aj;->avV:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lio/requery/sql/aj;->dIg:Z

    if-nez v0, :cond_0

    .line 138
    invoke-virtual {p0}, Lio/requery/sql/aj;->rollback()V

    :cond_0
    const/4 v0, 0x0

    .line 141
    :try_start_0
    iget-object v1, p0, Lio/requery/sql/aj;->dIb:Ljava/sql/Connection;

    invoke-interface {v1}, Ljava/sql/Connection;->close()V
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 144
    iput-object v0, p0, Lio/requery/sql/aj;->dIb:Ljava/sql/Connection;

    throw v1

    :catch_0
    :goto_0
    iput-object v0, p0, Lio/requery/sql/aj;->dIb:Ljava/sql/Connection;

    :cond_1
    return-void
.end method

.method public commit()V
    .locals 2

    .line 151
    iget-boolean v0, p0, Lio/requery/sql/aj;->dJA:Z

    if-eqz v0, :cond_0

    .line 153
    :try_start_0
    iget-object v0, p0, Lio/requery/sql/aj;->dId:Lio/requery/an;

    iget-object v1, p0, Lio/requery/sql/aj;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v1}, Lio/requery/sql/bm;->types()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/requery/an;->beforeCommit(Ljava/util/Set;)V

    .line 154
    invoke-direct {p0}, Lio/requery/sql/aj;->aKs()Ljavax/transaction/UserTransaction;

    move-result-object v0

    invoke-interface {v0}, Ljavax/transaction/UserTransaction;->commit()V

    .line 155
    iget-object v0, p0, Lio/requery/sql/aj;->dId:Lio/requery/an;

    iget-object v1, p0, Lio/requery/sql/aj;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v1}, Lio/requery/sql/bm;->types()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/requery/an;->afterCommit(Ljava/util/Set;)V
    :try_end_0
    .catch Ljavax/transaction/RollbackException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljavax/transaction/SystemException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljavax/transaction/HeuristicMixedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljavax/transaction/HeuristicRollbackException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 158
    new-instance v1, Lio/requery/al;

    invoke-direct {v1, v0}, Lio/requery/al;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 162
    :cond_0
    :goto_0
    :try_start_1
    iget-object v0, p0, Lio/requery/sql/aj;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v0}, Lio/requery/sql/bm;->clear()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 164
    invoke-virtual {p0}, Lio/requery/sql/aj;->close()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lio/requery/sql/aj;->close()V

    throw v0
.end method

.method public getConnection()Ljava/sql/Connection;
    .locals 1

    .line 94
    iget-object v0, p0, Lio/requery/sql/aj;->dIf:Ljava/sql/Connection;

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

    .line 223
    iget-object v0, p0, Lio/requery/sql/aj;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v0}, Lio/requery/sql/bm;->types()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public qO(I)V
    .locals 2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    const/16 v1, 0x9

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 208
    :cond_0
    invoke-virtual {p0}, Lio/requery/sql/aj;->rollback()V

    .line 209
    invoke-virtual {p0}, Lio/requery/sql/aj;->close()V

    .line 212
    :goto_0
    iput-boolean v0, p0, Lio/requery/sql/aj;->completed:Z

    return-void
.end method

.method public rollback()V
    .locals 3

    .line 170
    iget-boolean v0, p0, Lio/requery/sql/aj;->dIg:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    .line 172
    :try_start_0
    iget-boolean v1, p0, Lio/requery/sql/aj;->completed:Z

    if-nez v1, :cond_2

    .line 173
    iget-object v1, p0, Lio/requery/sql/aj;->dId:Lio/requery/an;

    iget-object v2, p0, Lio/requery/sql/aj;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v2}, Lio/requery/sql/bm;->types()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/requery/an;->beforeRollback(Ljava/util/Set;)V

    .line 174
    iget-boolean v1, p0, Lio/requery/sql/aj;->dJA:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 176
    :try_start_1
    invoke-direct {p0}, Lio/requery/sql/aj;->aKs()Ljavax/transaction/UserTransaction;

    move-result-object v1

    invoke-interface {v1}, Ljavax/transaction/UserTransaction;->rollback()V
    :try_end_1
    .catch Ljavax/transaction/SystemException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 178
    :try_start_2
    new-instance v2, Lio/requery/al;

    invoke-direct {v2, v1}, Lio/requery/al;-><init>(Ljava/lang/Throwable;)V

    throw v2

    .line 180
    :cond_0
    invoke-virtual {p0}, Lio/requery/sql/aj;->active()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 181
    invoke-direct {p0}, Lio/requery/sql/aj;->aKr()Ljavax/transaction/TransactionSynchronizationRegistry;

    move-result-object v1

    invoke-interface {v1}, Ljavax/transaction/TransactionSynchronizationRegistry;->setRollbackOnly()V

    .line 183
    :cond_1
    :goto_0
    iget-object v1, p0, Lio/requery/sql/aj;->dId:Lio/requery/an;

    iget-object v2, p0, Lio/requery/sql/aj;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v2}, Lio/requery/sql/bm;->types()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/requery/an;->afterRollback(Ljava/util/Set;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 186
    :cond_2
    iput-boolean v0, p0, Lio/requery/sql/aj;->dIg:Z

    .line 187
    iget-object v0, p0, Lio/requery/sql/aj;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v0}, Lio/requery/sql/bm;->clearAndInvalidate()V

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 186
    iput-boolean v0, p0, Lio/requery/sql/aj;->dIg:Z

    .line 187
    iget-object v0, p0, Lio/requery/sql/aj;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v0}, Lio/requery/sql/bm;->clearAndInvalidate()V

    throw v1

    :cond_3
    :goto_1
    return-void
.end method
