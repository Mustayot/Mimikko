.class Lio/requery/sql/y$1;
.super Lio/requery/query/e;
.source "EntityUpdateOperation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/y;->c(Lio/requery/query/element/k;)Lio/requery/query/an;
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

.field final synthetic dIL:Lio/requery/sql/y;


# direct methods
.method constructor <init>(Lio/requery/sql/y;Ljava/util/concurrent/Executor;Lio/requery/query/element/k;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lio/requery/sql/y$1;->dIL:Lio/requery/sql/y;

    iput-object p3, p0, Lio/requery/sql/y$1;->dIK:Lio/requery/query/element/k;

    invoke-direct {p0, p2}, Lio/requery/query/e;-><init>(Ljava/util/concurrent/Executor;)V

    return-void
.end method


# virtual methods
.method public synthetic aHK()Ljava/lang/Object;
    .locals 1

    .line 40
    invoke-virtual {p0}, Lio/requery/sql/y$1;->aKn()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public aKn()Ljava/lang/Integer;
    .locals 8

    .line 44
    new-instance v3, Lio/requery/sql/av;

    iget-object v0, p0, Lio/requery/sql/y$1;->dIL:Lio/requery/sql/y;

    iget-object v0, v0, Lio/requery/sql/y;->dJE:Lio/requery/sql/bb;

    invoke-interface {v0}, Lio/requery/sql/bb;->aKg()Lio/requery/sql/av$b;

    move-result-object v0

    invoke-direct {v3, v0}, Lio/requery/sql/av;-><init>(Lio/requery/sql/av$b;)V

    .line 45
    new-instance v6, Ldef/brt;

    iget-object v0, p0, Lio/requery/sql/y$1;->dIL:Lio/requery/sql/y;

    iget-object v1, v0, Lio/requery/sql/y;->dJE:Lio/requery/sql/bb;

    iget-object v2, p0, Lio/requery/sql/y$1;->dIK:Lio/requery/query/element/k;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Ldef/brt;-><init>(Lio/requery/sql/bb;Lio/requery/query/element/k;Lio/requery/sql/av;Ldef/brt$a;Z)V

    .line 47
    invoke-virtual {v6}, Ldef/brt;->aKZ()Ljava/lang/String;

    move-result-object v0

    .line 49
    :try_start_0
    iget-object v1, p0, Lio/requery/sql/y$1;->dIL:Lio/requery/sql/y;

    iget-object v1, v1, Lio/requery/sql/y;->dJE:Lio/requery/sql/bb;

    invoke-interface {v1}, Lio/requery/sql/bb;->getConnection()Ljava/sql/Connection;

    move-result-object v1
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_4

    const/4 v2, 0x0

    .line 50
    :try_start_1
    iget-object v3, p0, Lio/requery/sql/y$1;->dIL:Lio/requery/sql/y;

    iget-object v3, v3, Lio/requery/sql/y;->dJE:Lio/requery/sql/bb;

    invoke-interface {v3}, Lio/requery/sql/bb;->aKi()Lio/requery/sql/bj;

    move-result-object v3

    .line 51
    iget-object v4, p0, Lio/requery/sql/y$1;->dIL:Lio/requery/sql/y;

    invoke-virtual {v4, v0, v1}, Lio/requery/sql/y;->a(Ljava/lang/String;Ljava/sql/Connection;)Ljava/sql/PreparedStatement;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 52
    :try_start_2
    iget-object v5, p0, Lio/requery/sql/y$1;->dIL:Lio/requery/sql/y;

    invoke-virtual {v5, v4}, Lio/requery/sql/y;->a(Ljava/sql/PreparedStatement;)I

    .line 53
    invoke-interface {v3, v4, v0, v2}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V

    .line 54
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->executeUpdate()I

    move-result v5

    .line 55
    invoke-interface {v3, v4, v5}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;I)V

    .line 56
    iget-object v3, p0, Lio/requery/sql/y$1;->dIL:Lio/requery/sql/y;

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v4}, Lio/requery/sql/y;->a(ILjava/sql/Statement;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v4, :cond_0

    .line 57
    :try_start_3
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_0
    if-eqz v1, :cond_1

    .line 58
    :try_start_4
    invoke-interface {v1}, Ljava/sql/Connection;->close()V
    :try_end_4
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_4

    .line 61
    :cond_1
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :catchall_0
    move-exception v3

    move-object v5, v2

    goto :goto_0

    :catch_0
    move-exception v3

    .line 51
    :try_start_5
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v5

    move-object v7, v5

    move-object v5, v3

    move-object v3, v7

    :goto_0
    if-eqz v4, :cond_3

    if-eqz v5, :cond_2

    .line 57
    :try_start_6
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->close()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_1

    :catch_1
    move-exception v4

    :try_start_7
    invoke-virtual {v5, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_2
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->close()V

    :cond_3
    :goto_1
    throw v3
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v3

    goto :goto_2

    :catch_2
    move-exception v2

    .line 49
    :try_start_8
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :goto_2
    if-eqz v1, :cond_5

    if-eqz v2, :cond_4

    .line 58
    :try_start_9
    invoke-interface {v1}, Ljava/sql/Connection;->close()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_3
    .catch Ljava/sql/SQLException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_3

    :catch_3
    move-exception v1

    :try_start_a
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_4
    invoke-interface {v1}, Ljava/sql/Connection;->close()V

    :cond_5
    :goto_3
    throw v3
    :try_end_a
    .catch Ljava/sql/SQLException; {:try_start_a .. :try_end_a} :catch_4

    :catch_4
    move-exception v1

    .line 59
    new-instance v2, Lio/requery/sql/bi;

    invoke-direct {v2, v1, v0}, Lio/requery/sql/bi;-><init>(Ljava/lang/Throwable;Ljava/lang/String;)V

    throw v2
.end method
