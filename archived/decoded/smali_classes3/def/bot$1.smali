.class Ldef/bot$1;
.super Ljava/lang/Object;
.source "QueryAdapter.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bot;->aGa()V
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
.field final synthetic dDb:Ldef/bot;


# direct methods
.method constructor <init>(Ldef/bot;)V
    .locals 0

    .line 136
    iput-object p1, p0, Ldef/bot$1;->dDb:Ldef/bot;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aGc()Lio/requery/query/aj;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/aj<",
            "TE;>;"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Ldef/bot$1;->dDb:Ldef/bot;

    invoke-virtual {v0}, Ldef/bot;->aGb()Lio/requery/query/aj;

    move-result-object v0

    .line 140
    iget-object v1, p0, Ldef/bot$1;->dDb:Ldef/bot;

    invoke-static {v1}, Ldef/bot;->a(Ldef/bot;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Ldef/bot$1$1;

    invoke-direct {v2, p0, v0}, Ldef/bot$1$1;-><init>(Ldef/bot$1;Lio/requery/query/aj;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 136
    invoke-virtual {p0}, Ldef/bot$1;->aGc()Lio/requery/query/aj;

    move-result-object v0

    return-object v0
.end method
