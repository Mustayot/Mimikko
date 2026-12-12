.class Lio/requery/sql/q;
.super Ljava/lang/Object;
.source "ConnectionTransaction.java"

# interfaces
.implements Lio/requery/sql/p;
.implements Lio/requery/sql/x;


# instance fields
.field private avV:Z

.field private final dHN:Lio/requery/sql/p;

.field private dIb:Ljava/sql/Connection;

.field private final dIc:Lio/requery/sql/bm;

.field private final dId:Lio/requery/an;

.field private final dIe:Z

.field private dIf:Ljava/sql/Connection;

.field private dIg:Z

.field private dIh:I


# direct methods
.method constructor <init>(Lio/requery/an;Lio/requery/sql/p;Lio/requery/f;Z)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/an;

    iput-object p1, p0, Lio/requery/sql/q;->dId:Lio/requery/an;

    .line 55
    invoke-static {p2}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/sql/p;

    iput-object p1, p0, Lio/requery/sql/q;->dHN:Lio/requery/sql/p;

    .line 56
    iput-boolean p4, p0, Lio/requery/sql/q;->dIe:Z

    .line 57
    new-instance p1, Lio/requery/sql/bm;

    invoke-direct {p1, p3}, Lio/requery/sql/bm;-><init>(Lio/requery/f;)V

    iput-object p1, p0, Lio/requery/sql/q;->dIc:Lio/requery/sql/bm;

    const/4 p1, -0x1

    .line 58
    iput p1, p0, Lio/requery/sql/q;->dIh:I

    return-void
.end method

.method private aKb()V
    .locals 2

    .line 192
    iget-boolean v0, p0, Lio/requery/sql/q;->dIe:Z

    if-eqz v0, :cond_0

    .line 194
    :try_start_0
    iget-object v0, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/sql/Connection;->setAutoCommit(Z)V

    .line 196
    iget v0, p0, Lio/requery/sql/q;->dIh:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 197
    iget-object v0, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    iget v1, p0, Lio/requery/sql/q;->dIh:I

    invoke-interface {v0, v1}, Ljava/sql/Connection;->setTransactionIsolation(I)V
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method


# virtual methods
.method public a(Lio/requery/TransactionIsolation;)Lio/requery/ak;
    .locals 3

    .line 73
    invoke-virtual {p0}, Lio/requery/sql/q;->active()Z

    move-result v0

    if-nez v0, :cond_1

    .line 77
    :try_start_0
    iget-object v0, p0, Lio/requery/sql/q;->dId:Lio/requery/an;

    invoke-interface {v0, p1}, Lio/requery/an;->beforeBegin(Lio/requery/TransactionIsolation;)V

    .line 78
    iget-object v0, p0, Lio/requery/sql/q;->dHN:Lio/requery/sql/p;

    invoke-interface {v0}, Lio/requery/sql/p;->getConnection()Ljava/sql/Connection;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    .line 79
    new-instance v0, Lio/requery/sql/bq;

    iget-object v1, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    invoke-direct {v0, v1}, Lio/requery/sql/bq;-><init>(Ljava/sql/Connection;)V

    iput-object v0, p0, Lio/requery/sql/q;->dIf:Ljava/sql/Connection;

    .line 80
    iget-boolean v0, p0, Lio/requery/sql/q;->dIe:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    invoke-interface {v0, v1}, Ljava/sql/Connection;->setAutoCommit(Z)V

    if-eqz p1, :cond_0

    .line 83
    iget-object v0, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    invoke-interface {v0}, Ljava/sql/Connection;->getTransactionIsolation()I

    move-result v0

    iput v0, p0, Lio/requery/sql/q;->dIh:I

    .line 85
    sget-object v0, Lio/requery/sql/q$1;->dIi:[I

    invoke-virtual {p1}, Lio/requery/TransactionIsolation;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_0

    .line 102
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    goto :goto_1

    :pswitch_0
    const/16 v0, 0x8

    goto :goto_0

    :pswitch_1
    const/4 v0, 0x4

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x2

    goto :goto_0

    :pswitch_3
    const/4 v0, 0x1

    goto :goto_0

    :pswitch_4
    const/4 v0, 0x0

    .line 104
    :goto_0
    iget-object v2, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    invoke-interface {v2, v0}, Ljava/sql/Connection;->setTransactionIsolation(I)V

    goto :goto_2

    .line 102
    :goto_1
    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1

    .line 107
    :cond_0
    :goto_2
    iput-boolean v1, p0, Lio/requery/sql/q;->avV:Z

    .line 108
    iput-boolean v1, p0, Lio/requery/sql/q;->dIg:Z

    .line 109
    iget-object v0, p0, Lio/requery/sql/q;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v0}, Lio/requery/sql/bm;->clear()V

    .line 110
    iget-object v0, p0, Lio/requery/sql/q;->dId:Lio/requery/an;

    invoke-interface {v0, p1}, Lio/requery/an;->afterBegin(Lio/requery/TransactionIsolation;)V
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    .line 112
    new-instance v0, Lio/requery/al;

    invoke-direct {v0, p1}, Lio/requery/al;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 74
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "transaction already active"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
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

    .line 183
    iget-object v0, p0, Lio/requery/sql/q;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v0, p1}, Lio/requery/sql/bm;->add(Lio/requery/proxy/i;)Z

    return-void
.end method

.method public aFY()Lio/requery/ak;
    .locals 1

    const/4 v0, 0x0

    .line 68
    invoke-virtual {p0, v0}, Lio/requery/sql/q;->a(Lio/requery/TransactionIsolation;)Lio/requery/ak;

    move-result-object v0

    return-object v0
.end method

.method public active()Z
    .locals 2

    const/4 v0, 0x0

    .line 175
    :try_start_0
    iget-object v1, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    invoke-interface {v1}, Ljava/sql/Connection;->getAutoCommit()Z

    move-result v1
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catch_0
    return v0
.end method

.method public close()V
    .locals 3

    .line 119
    iget-object v0, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    if-eqz v0, :cond_1

    .line 120
    iget-boolean v0, p0, Lio/requery/sql/q;->avV:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lio/requery/sql/q;->dIg:Z

    if-nez v0, :cond_0

    .line 122
    :try_start_0
    invoke-virtual {p0}, Lio/requery/sql/q;->rollback()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    .line 127
    :try_start_1
    iget-object v1, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    invoke-interface {v1}, Ljava/sql/Connection;->close()V
    :try_end_1
    .catch Ljava/sql/SQLException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 131
    iput-object v0, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    .line 129
    :try_start_2
    new-instance v2, Lio/requery/al;

    invoke-direct {v2, v1}, Lio/requery/al;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 131
    :goto_0
    iput-object v0, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    throw v1

    :cond_1
    :goto_1
    return-void
.end method

.method public commit()V
    .locals 2

    .line 139
    :try_start_0
    iget-object v0, p0, Lio/requery/sql/q;->dId:Lio/requery/an;

    iget-object v1, p0, Lio/requery/sql/q;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v1}, Lio/requery/sql/bm;->types()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/requery/an;->beforeCommit(Ljava/util/Set;)V

    .line 140
    iget-boolean v0, p0, Lio/requery/sql/q;->dIe:Z

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    invoke-interface {v0}, Ljava/sql/Connection;->commit()V

    const/4 v0, 0x1

    .line 142
    iput-boolean v0, p0, Lio/requery/sql/q;->avV:Z

    .line 144
    :cond_0
    iget-object v0, p0, Lio/requery/sql/q;->dId:Lio/requery/an;

    iget-object v1, p0, Lio/requery/sql/q;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v1}, Lio/requery/sql/bm;->types()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/requery/an;->afterCommit(Ljava/util/Set;)V

    .line 145
    iget-object v0, p0, Lio/requery/sql/q;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v0}, Lio/requery/sql/bm;->clear()V
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 149
    invoke-direct {p0}, Lio/requery/sql/q;->aKb()V

    .line 150
    invoke-virtual {p0}, Lio/requery/sql/q;->close()V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 147
    :try_start_1
    new-instance v1, Lio/requery/al;

    invoke-direct {v1, v0}, Lio/requery/al;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 149
    :goto_0
    invoke-direct {p0}, Lio/requery/sql/q;->aKb()V

    .line 150
    invoke-virtual {p0}, Lio/requery/sql/q;->close()V

    throw v0
.end method

.method public getConnection()Ljava/sql/Connection;
    .locals 1

    .line 63
    iget-object v0, p0, Lio/requery/sql/q;->dIf:Ljava/sql/Connection;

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

    .line 188
    iget-object v0, p0, Lio/requery/sql/q;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v0}, Lio/requery/sql/bm;->types()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public rollback()V
    .locals 2

    .line 157
    :try_start_0
    iget-object v0, p0, Lio/requery/sql/q;->dId:Lio/requery/an;

    iget-object v1, p0, Lio/requery/sql/q;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v1}, Lio/requery/sql/bm;->types()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/requery/an;->beforeRollback(Ljava/util/Set;)V

    .line 158
    iget-boolean v0, p0, Lio/requery/sql/q;->dIe:Z

    if-eqz v0, :cond_0

    .line 159
    iget-object v0, p0, Lio/requery/sql/q;->dIb:Ljava/sql/Connection;

    invoke-interface {v0}, Ljava/sql/Connection;->rollback()V

    const/4 v0, 0x1

    .line 160
    iput-boolean v0, p0, Lio/requery/sql/q;->dIg:Z

    .line 161
    iget-object v0, p0, Lio/requery/sql/q;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v0}, Lio/requery/sql/bm;->clearAndInvalidate()V

    .line 163
    :cond_0
    iget-object v0, p0, Lio/requery/sql/q;->dId:Lio/requery/an;

    iget-object v1, p0, Lio/requery/sql/q;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v1}, Lio/requery/sql/bm;->types()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/requery/an;->afterRollback(Ljava/util/Set;)V

    .line 164
    iget-object v0, p0, Lio/requery/sql/q;->dIc:Lio/requery/sql/bm;

    invoke-virtual {v0}, Lio/requery/sql/bm;->clear()V
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 168
    invoke-direct {p0}, Lio/requery/sql/q;->aKb()V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 166
    :try_start_1
    new-instance v1, Lio/requery/al;

    invoke-direct {v1, v0}, Lio/requery/al;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 168
    :goto_0
    invoke-direct {p0}, Lio/requery/sql/q;->aKb()V

    throw v0
.end method
