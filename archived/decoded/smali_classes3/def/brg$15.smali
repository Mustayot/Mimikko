.class Ldef/brg$15;
.super Ljava/lang/Object;
.source "WrappedEntityStore.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brg;->cs(Ljava/lang/Object;)Lio/reactivex/Single;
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

.field final synthetic dHp:Ldef/brg;


# direct methods
.method constructor <init>(Ldef/brg;Ljava/lang/Object;)V
    .locals 0

    .line 105
    iput-object p1, p0, Ldef/brg$15;->dHp:Ldef/brg;

    iput-object p2, p0, Ldef/brg$15;->dEb:Ljava/lang/Object;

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

    .line 108
    iget-object v0, p0, Ldef/brg$15;->dHp:Ldef/brg;

    invoke-static {v0}, Ldef/brg;->a(Ldef/brg;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/brg$15;->dEb:Ljava/lang/Object;

    invoke-interface {v0, v1}, Lio/requery/a;->bp(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
