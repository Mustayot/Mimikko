.class Ldef/bov$1;
.super Ljava/lang/Object;
.source "QueryRecyclerAdapter.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bov;->aGa()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lio/requery/query/aj<",
        "TE;>;>;"
    }
.end annotation


# instance fields
.field final synthetic dDg:Ldef/bov;


# direct methods
.method constructor <init>(Ldef/bov;)V
    .locals 0

    .line 148
    iput-object p1, p0, Ldef/bov$1;->dDg:Ldef/bov;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aGc()Lio/requery/query/aj;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/aj<",
            "TE;>;"
        }
    .end annotation

    .line 151
    iget-object v0, p0, Ldef/bov$1;->dDg:Ldef/bov;

    invoke-virtual {v0}, Ldef/bov;->aGb()Lio/requery/query/aj;

    move-result-object v0

    .line 153
    invoke-interface {v0}, Lio/requery/query/aj;->aHJ()Lio/requery/util/d;

    move-result-object v1

    check-cast v1, Lio/requery/sql/az;

    .line 154
    iget-object v2, p0, Ldef/bov$1;->dDg:Ldef/bov;

    invoke-static {v2}, Ldef/bov;->a(Ldef/bov;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Ldef/bov$1$1;

    invoke-direct {v3, p0, v1}, Ldef/bov$1$1;-><init>(Ldef/bov$1;Lio/requery/sql/az;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 148
    invoke-virtual {p0}, Ldef/bov$1;->aGc()Lio/requery/query/aj;

    move-result-object v0

    return-object v0
.end method
