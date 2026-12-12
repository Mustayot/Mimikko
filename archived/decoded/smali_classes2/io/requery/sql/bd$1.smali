.class Lio/requery/sql/bd$1;
.super Lio/requery/query/e;
.source "SelectCountOperation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/bd;->c(Lio/requery/query/element/k;)Lio/requery/query/an;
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

.field final synthetic dJZ:Lio/requery/sql/bd;


# direct methods
.method constructor <init>(Lio/requery/sql/bd;Ljava/util/concurrent/Executor;Lio/requery/query/element/k;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lio/requery/sql/bd$1;->dJZ:Lio/requery/sql/bd;

    iput-object p3, p0, Lio/requery/sql/bd$1;->dIK:Lio/requery/query/element/k;

    invoke-direct {p0, p2}, Lio/requery/query/e;-><init>(Ljava/util/concurrent/Executor;)V

    return-void
.end method


# virtual methods
.method public synthetic aHK()Ljava/lang/Object;
    .locals 1

    .line 38
    invoke-virtual {p0}, Lio/requery/sql/bd$1;->aKn()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public aKn()Ljava/lang/Integer;
    .locals 4

    .line 41
    new-instance v0, Lio/requery/sql/bf;

    iget-object v1, p0, Lio/requery/sql/bd$1;->dJZ:Lio/requery/sql/bd;

    invoke-static {v1}, Lio/requery/sql/bd;->a(Lio/requery/sql/bd;)Lio/requery/sql/bb;

    move-result-object v1

    iget-object v2, p0, Lio/requery/sql/bd$1;->dIK:Lio/requery/query/element/k;

    iget-object v3, p0, Lio/requery/sql/bd$1;->dJZ:Lio/requery/sql/bd;

    invoke-static {v3}, Lio/requery/sql/bd;->b(Lio/requery/sql/bd;)Lio/requery/sql/bp;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lio/requery/sql/bf;-><init>(Lio/requery/sql/bb;Lio/requery/query/element/k;Lio/requery/sql/ay;)V

    const/4 v1, 0x0

    .line 42
    :try_start_0
    invoke-interface {v0}, Lio/requery/query/aj;->first()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/query/au;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Lio/requery/query/au;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    invoke-interface {v0}, Lio/requery/query/aj;->close()V

    return-object v2

    :catchall_0
    move-exception v2

    goto :goto_0

    :catch_0
    move-exception v1

    .line 41
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    if-eqz v1, :cond_0

    .line 43
    :try_start_2
    invoke-interface {v0}, Lio/requery/query/aj;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    invoke-interface {v0}, Lio/requery/query/aj;->close()V

    :goto_1
    throw v2
.end method
