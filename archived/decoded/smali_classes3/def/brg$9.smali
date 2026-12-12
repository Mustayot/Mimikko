.class Ldef/brg$9;
.super Ljava/lang/Object;
.source "WrappedEntityStore.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brg;->d(Ldef/bts;)Lio/reactivex/Single;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TR;>;"
    }
.end annotation


# instance fields
.field final synthetic dHp:Ldef/brg;

.field final synthetic dHq:Ldef/bts;


# direct methods
.method constructor <init>(Ldef/brg;Ldef/bts;)V
    .locals 0

    .line 312
    iput-object p1, p0, Ldef/brg$9;->dHp:Ldef/brg;

    iput-object p2, p0, Ldef/brg$9;->dHq:Ldef/bts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TR;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 315
    iget-object v0, p0, Ldef/brg$9;->dHq:Ldef/bts;

    iget-object v1, p0, Ldef/brg$9;->dHp:Ldef/brg;

    invoke-virtual {v1}, Ldef/brg;->aFJ()Lio/requery/a;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
