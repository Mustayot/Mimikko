.class Ldef/brg$4;
.super Ljava/lang/Object;
.source "WrappedEntityStore.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brg;->d(Ljava/lang/Iterable;[Lio/requery/meta/a;)Lio/reactivex/Single;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Iterable<",
        "TE;>;>;"
    }
.end annotation


# instance fields
.field final synthetic dEd:[Lio/requery/meta/a;

.field final synthetic dEe:Ljava/lang/Iterable;

.field final synthetic dHp:Ldef/brg;


# direct methods
.method constructor <init>(Ldef/brg;Ljava/lang/Iterable;[Lio/requery/meta/a;)V
    .locals 0

    .line 177
    iput-object p1, p0, Ldef/brg$4;->dHp:Ldef/brg;

    iput-object p2, p0, Ldef/brg$4;->dEe:Ljava/lang/Iterable;

    iput-object p3, p0, Ldef/brg$4;->dEd:[Lio/requery/meta/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aJq()Ljava/lang/Iterable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "TE;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 180
    iget-object v0, p0, Ldef/brg$4;->dHp:Ldef/brg;

    invoke-static {v0}, Ldef/brg;->a(Ldef/brg;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/brg$4;->dEe:Ljava/lang/Iterable;

    iget-object v2, p0, Ldef/brg$4;->dEd:[Lio/requery/meta/a;

    invoke-interface {v0, v1, v2}, Lio/requery/a;->a(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 177
    invoke-virtual {p0}, Ldef/brg$4;->aJq()Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method
