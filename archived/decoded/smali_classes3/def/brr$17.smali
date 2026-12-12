.class Ldef/brr$17;
.super Ljava/lang/Object;
.source "SingleEntityStoreFromBlocking.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brr;->D(Ljava/lang/Iterable;)Lrx/Single;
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
.field final synthetic dEe:Ljava/lang/Iterable;

.field final synthetic dHx:Ldef/brr;


# direct methods
.method constructor <init>(Ldef/brr;Ljava/lang/Iterable;)V
    .locals 0

    .line 124
    iput-object p1, p0, Ldef/brr$17;->dHx:Ldef/brr;

    iput-object p2, p0, Ldef/brr$17;->dEe:Ljava/lang/Iterable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aJq()Ljava/lang/Iterable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "TE;>;"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Ldef/brr$17;->dHx:Ldef/brr;

    invoke-static {v0}, Ldef/brr;->a(Ldef/brr;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/brr$17;->dEe:Ljava/lang/Iterable;

    invoke-interface {v0, v1}, Lio/requery/a;->f(Ljava/lang/Iterable;)Ljava/lang/Iterable;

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

    .line 124
    invoke-virtual {p0}, Ldef/brr$17;->aJq()Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method
