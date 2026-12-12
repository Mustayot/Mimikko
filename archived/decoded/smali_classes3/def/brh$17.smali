.class Ldef/brh$17;
.super Ljava/lang/Object;
.source "ReactorEntityStore.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brh;->cz(Ljava/lang/Object;)Lreactor/core/publisher/Mono;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic dEb:Ljava/lang/Object;

.field final synthetic dHr:Ldef/brh;


# direct methods
.method constructor <init>(Ldef/brh;Ljava/lang/Object;)V
    .locals 0

    .line 128
    iput-object p1, p0, Ldef/brh$17;->dHr:Ldef/brh;

    iput-object p2, p0, Ldef/brh$17;->dEb:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 131
    iget-object v0, p0, Ldef/brh$17;->dHr:Ldef/brh;

    invoke-static {v0}, Ldef/brh;->a(Ldef/brh;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/brh$17;->dEb:Ljava/lang/Object;

    invoke-interface {v0, v1}, Lio/requery/a;->bq(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
