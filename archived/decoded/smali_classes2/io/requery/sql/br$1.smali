.class Lio/requery/sql/br$1;
.super Lio/requery/query/e;
.source "UpdateOperation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/br;->c(Lio/requery/query/element/k;)Lio/requery/query/an;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/query/e<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dIK:Lio/requery/query/element/k;

.field final synthetic dKi:Lio/requery/sql/br;


# direct methods
.method constructor <init>(Lio/requery/sql/br;Ljava/util/concurrent/Executor;Lio/requery/query/element/k;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lio/requery/sql/br$1;->dKi:Lio/requery/sql/br;

    iput-object p3, p0, Lio/requery/sql/br$1;->dIK:Lio/requery/query/element/k;

    invoke-direct {p0, p2}, Lio/requery/query/e;-><init>(Ljava/util/concurrent/Executor;)V

    return-void
.end method


# virtual methods
.method public synthetic aHK()Ljava/lang/Object;
    .locals 1

    .line 48
    invoke-virtual {p0}, Lio/requery/sql/br$1;->aKn()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public aKn()Ljava/lang/Integer;
    .locals 9

    .line 51
    new-instance v0, Ldef/brt;

    iget-object v1, p0, Lio/requery/sql/br$1;->dKi:Lio/requery/sql/br;

    iget-object v1, v1, Lio/requery/sql/br;->dJE:Lio/requery/sql/bb;

    iget-object v2, p0, Lio/requery/sql/br$1;->dIK:Lio/requery/query/element/k;

    invoke-direct {v0, v1, v2}, Ldef/brt;-><init>(Lio/requery/sql/bb;Lio/requery/query/element/k;)V

    .line 52
    invoke-virtual {v0}, Ldef/brt;->aKZ()Ljava/lang/String;

    move-result-object v1

    .line 54
    iget-object v2, p0, Lio/requery/sql/br$1;->dKi:Lio/requery/sql/br;

    iget-object v2, v2, Lio/requery/sql/br;->dJE:Lio/requery/sql/bb;

    invoke-interface {v2}, Lio/requery/sql/bb;->aKj()Lio/requery/sql/bn;

    move-result-object v2

    .line 55
    iget-object v3, p0, Lio/requery/sql/br$1;->dIK:Lio/requery/query/element/k;

    invoke-virtual {v3}, Lio/requery/query/element/k;->aIW()Ljava/util/Set;

    move-result-object v3

    .line 56
    :try_start_0
    new-instance v4, Lio/requery/sql/bo;

    invoke-direct {v4, v2, v3}, Lio/requery/sql/bo;-><init>(Ldef/btu;Ljava/util/Set;)V
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_6

    const/4 v2, 0x0

    .line 57
    :try_start_1
    iget-object v3, p0, Lio/requery/sql/br$1;->dKi:Lio/requery/sql/br;

    iget-object v3, v3, Lio/requery/sql/br;->dJE:Lio/requery/sql/bb;

    invoke-interface {v3}, Lio/requery/sql/bb;->getConnection()Ljava/sql/Connection;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 58
    :try_start_2
    iget-object v5, p0, Lio/requery/sql/br$1;->dKi:Lio/requery/sql/br;

    iget-object v5, v5, Lio/requery/sql/br;->dJE:Lio/requery/sql/bb;

    invoke-interface {v5}, Lio/requery/sql/bb;->aKi()Lio/requery/sql/bj;

    move-result-object v5

    .line 59
    iget-object v6, p0, Lio/requery/sql/br$1;->dKi:Lio/requery/sql/br;

    invoke-virtual {v6, v1, v3}, Lio/requery/sql/br;->a(Ljava/lang/String;Ljava/sql/Connection;)Ljava/sql/PreparedStatement;

    move-result-object v6
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 60
    :try_start_3
    invoke-virtual {v0}, Ldef/brt;->aKY()Lio/requery/sql/f;

    move-result-object v0

    .line 61
    iget-object v7, p0, Lio/requery/sql/br$1;->dKi:Lio/requery/sql/br;

    invoke-virtual {v7, v6, v0}, Lio/requery/sql/br;->a(Ljava/sql/PreparedStatement;Lio/requery/sql/f;)V

    .line 62
    invoke-interface {v5, v6, v1, v0}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V

    .line 63
    invoke-interface {v6}, Ljava/sql/PreparedStatement;->executeUpdate()I

    move-result v0

    .line 64
    invoke-interface {v5, v6, v0}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;I)V

    .line 65
    iget-object v5, p0, Lio/requery/sql/br$1;->dKi:Lio/requery/sql/br;

    const/4 v7, 0x0

    invoke-virtual {v5, v7, v6}, Lio/requery/sql/br;->a(ILjava/sql/Statement;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v6, :cond_0

    .line 66
    :try_start_4
    invoke-interface {v6}, Ljava/sql/PreparedStatement;->close()V

    .line 67
    :cond_0
    invoke-virtual {v4}, Lio/requery/sql/bo;->commit()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v3, :cond_1

    .line 68
    :try_start_5
    invoke-interface {v3}, Ljava/sql/Connection;->close()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_4
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :cond_1
    :try_start_6
    invoke-virtual {v4}, Lio/requery/sql/bo;->close()V
    :try_end_6
    .catch Ljava/sql/SQLException; {:try_start_6 .. :try_end_6} :catch_6

    .line 71
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :catchall_0
    move-exception v0

    move-object v5, v2

    goto :goto_0

    :catch_0
    move-exception v0

    .line 59
    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :catchall_1
    move-exception v5

    move-object v8, v5

    move-object v5, v0

    move-object v0, v8

    :goto_0
    if-eqz v6, :cond_3

    if-eqz v5, :cond_2

    .line 66
    :try_start_8
    invoke-interface {v6}, Ljava/sql/PreparedStatement;->close()V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_1

    :catch_1
    move-exception v6

    :try_start_9
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_2
    invoke-interface {v6}, Ljava/sql/PreparedStatement;->close()V

    :cond_3
    :goto_1
    throw v0
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception v0

    move-object v5, v2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 56
    :try_start_a
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :catchall_3
    move-exception v5

    move-object v8, v5

    move-object v5, v0

    move-object v0, v8

    :goto_2
    if-eqz v3, :cond_5

    if-eqz v5, :cond_4

    .line 68
    :try_start_b
    invoke-interface {v3}, Ljava/sql/Connection;->close()V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_3

    :catch_3
    move-exception v3

    :try_start_c
    invoke-virtual {v5, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_4
    invoke-interface {v3}, Ljava/sql/Connection;->close()V

    :cond_5
    :goto_3
    throw v0
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_c} :catch_4
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :catchall_4
    move-exception v0

    goto :goto_4

    :catch_4
    move-exception v0

    move-object v2, v0

    .line 56
    :try_start_d
    throw v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    :goto_4
    if-eqz v2, :cond_6

    .line 68
    :try_start_e
    invoke-virtual {v4}, Lio/requery/sql/bo;->close()V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_e} :catch_5
    .catch Ljava/sql/SQLException; {:try_start_e .. :try_end_e} :catch_6

    goto :goto_5

    :catch_5
    move-exception v3

    :try_start_f
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_5

    :cond_6
    invoke-virtual {v4}, Lio/requery/sql/bo;->close()V

    :goto_5
    throw v0
    :try_end_f
    .catch Ljava/sql/SQLException; {:try_start_f .. :try_end_f} :catch_6

    :catch_6
    move-exception v0

    .line 69
    new-instance v2, Lio/requery/sql/bi;

    invoke-direct {v2, v0, v1}, Lio/requery/sql/bi;-><init>(Ljava/lang/Throwable;Ljava/lang/String;)V

    throw v2
.end method
