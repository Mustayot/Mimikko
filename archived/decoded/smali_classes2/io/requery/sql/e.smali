.class Lio/requery/sql/e;
.super Lio/requery/sql/as;
.source "BatchUpdateOperation.java"

# interfaces
.implements Lio/requery/query/element/l;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/sql/as;",
        "Lio/requery/query/element/l<",
        "[I>;"
    }
.end annotation


# instance fields
.field private final atE:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TE;"
        }
    .end annotation
.end field

.field private final dHE:Lio/requery/sql/ao;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/sql/ao<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final dHF:Z

.field private final length:I


# direct methods
.method constructor <init>(Lio/requery/sql/bb;[Ljava/lang/Object;ILio/requery/sql/ao;Lio/requery/sql/ad;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/bb;",
            "[TE;I",
            "Lio/requery/sql/ao<",
            "TE;>;",
            "Lio/requery/sql/ad;",
            "Z)V"
        }
    .end annotation

    .line 48
    invoke-direct {p0, p1, p5}, Lio/requery/sql/as;-><init>(Lio/requery/sql/bb;Lio/requery/sql/ad;)V

    .line 49
    iput-object p2, p0, Lio/requery/sql/e;->atE:[Ljava/lang/Object;

    .line 50
    iput p3, p0, Lio/requery/sql/e;->length:I

    .line 51
    iput-object p4, p0, Lio/requery/sql/e;->dHE:Lio/requery/sql/ao;

    .line 52
    iput-boolean p6, p0, Lio/requery/sql/e;->dHF:Z

    return-void
.end method


# virtual methods
.method public synthetic a(Lio/requery/query/element/k;)Ljava/lang/Object;
    .locals 0

    .line 35
    invoke-virtual {p0, p1}, Lio/requery/sql/e;->b(Lio/requery/query/element/k;)[I

    move-result-object p1

    return-object p1
.end method

.method public b(Lio/requery/query/element/k;)[I
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/element/k<",
            "[I>;)[I"
        }
    .end annotation

    .line 57
    iget-boolean v0, p0, Lio/requery/sql/e;->dHF:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    iget v0, p0, Lio/requery/sql/e;->length:I

    new-array v0, v0, [I

    .line 59
    :goto_0
    :try_start_0
    iget-object v2, p0, Lio/requery/sql/e;->dJE:Lio/requery/sql/bb;

    invoke-interface {v2}, Lio/requery/sql/bb;->getConnection()Ljava/sql/Connection;

    move-result-object v2
    :try_end_0
    .catch Ljava/sql/BatchUpdateException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_4

    .line 60
    :try_start_1
    new-instance v3, Ldef/brt;

    iget-object v4, p0, Lio/requery/sql/e;->dJE:Lio/requery/sql/bb;

    invoke-direct {v3, v4, p1}, Ldef/brt;-><init>(Lio/requery/sql/bb;Lio/requery/query/element/k;)V

    .line 61
    invoke-virtual {v3}, Ldef/brt;->aKZ()Ljava/lang/String;

    move-result-object p1

    .line 62
    iget-object v3, p0, Lio/requery/sql/e;->dJE:Lio/requery/sql/bb;

    invoke-interface {v3}, Lio/requery/sql/bb;->aKi()Lio/requery/sql/bj;

    move-result-object v3

    .line 64
    invoke-virtual {p0, p1, v2}, Lio/requery/sql/e;->a(Ljava/lang/String;Ljava/sql/Connection;)Ljava/sql/PreparedStatement;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 65
    :goto_1
    :try_start_2
    iget v7, p0, Lio/requery/sql/e;->length:I

    if-ge v6, v7, :cond_2

    .line 66
    iget-object v7, p0, Lio/requery/sql/e;->atE:[Ljava/lang/Object;

    aget-object v7, v7, v6

    .line 67
    iget-object v8, p0, Lio/requery/sql/e;->dHE:Lio/requery/sql/ao;

    invoke-interface {v8, v4, v7, v1}, Lio/requery/sql/ao;->a(Ljava/sql/PreparedStatement;Ljava/lang/Object;Ldef/btt;)I

    .line 68
    iget-boolean v7, p0, Lio/requery/sql/e;->dHF:Z

    if-eqz v7, :cond_1

    .line 69
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->addBatch()V

    goto :goto_2

    .line 71
    :cond_1
    invoke-interface {v3, v4, p1}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;Ljava/lang/String;)V

    .line 72
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->executeUpdate()I

    move-result v7

    aput v7, v0, v6

    .line 73
    invoke-interface {v3, v4, v0}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;[I)V

    .line 74
    invoke-virtual {p0, v6, v4}, Lio/requery/sql/e;->a(ILjava/sql/Statement;)V

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 77
    :cond_2
    iget-boolean v6, p0, Lio/requery/sql/e;->dHF:Z

    if-eqz v6, :cond_3

    .line 78
    invoke-interface {v3, v4, p1}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;Ljava/lang/String;)V

    .line 79
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->executeBatch()[I

    move-result-object v0

    .line 80
    invoke-interface {v3, v4, v0}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;[I)V

    .line 81
    invoke-virtual {p0, v5, v4}, Lio/requery/sql/e;->a(ILjava/sql/Statement;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_3
    if-eqz v4, :cond_4

    .line 83
    :try_start_3
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_4
    if-eqz v2, :cond_9

    .line 84
    :try_start_4
    invoke-interface {v2}, Ljava/sql/Connection;->close()V
    :try_end_4
    .catch Ljava/sql/BatchUpdateException; {:try_start_4 .. :try_end_4} :catch_5
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_7

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_3

    :catch_0
    move-exception p1

    .line 64
    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    move-object v9, v0

    move-object v0, p1

    move-object p1, v9

    :goto_3
    if-eqz v4, :cond_6

    if-eqz v0, :cond_5

    .line 83
    :try_start_6
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->close()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_4

    :catch_1
    move-exception v3

    :try_start_7
    invoke-virtual {v0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_4

    :cond_5
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->close()V

    :cond_6
    :goto_4
    throw p1
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p1

    goto :goto_5

    :catch_2
    move-exception p1

    move-object v1, p1

    .line 59
    :try_start_8
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :goto_5
    if-eqz v2, :cond_8

    if-eqz v1, :cond_7

    .line 84
    :try_start_9
    invoke-interface {v2}, Ljava/sql/Connection;->close()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_3
    .catch Ljava/sql/BatchUpdateException; {:try_start_9 .. :try_end_9} :catch_5
    .catch Ljava/sql/SQLException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_6

    :catch_3
    move-exception v0

    :try_start_a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_6

    :cond_7
    invoke-interface {v2}, Ljava/sql/Connection;->close()V

    :cond_8
    :goto_6
    throw p1
    :try_end_a
    .catch Ljava/sql/BatchUpdateException; {:try_start_a .. :try_end_a} :catch_5
    .catch Ljava/sql/SQLException; {:try_start_a .. :try_end_a} :catch_4

    :catch_4
    move-exception p1

    .line 90
    new-instance v0, Lio/requery/w;

    invoke-direct {v0, p1}, Lio/requery/w;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_5
    move-exception p1

    .line 85
    invoke-virtual {p1}, Ljava/sql/BatchUpdateException;->getUpdateCounts()[I

    move-result-object v0

    if-eqz v0, :cond_a

    :cond_9
    :goto_7
    return-object v0

    .line 87
    :cond_a
    new-instance v0, Lio/requery/w;

    invoke-direct {v0, p1}, Lio/requery/w;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
