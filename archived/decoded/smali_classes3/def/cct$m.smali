.class public final Ldef/cct$m;
.super Ljava/lang/Object;
.source "_Sequences.kt"

# interfaces
.implements Ldef/ccq;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cct;->a(Ldef/ccq;Ljava/lang/Iterable;)Ldef/ccq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ccq<",
        "TT;>;"
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010(\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u000f\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0004H\u0096\u0002\u00a8\u0006\u0005"
    }
    aMD = {
        "kotlin/sequences/SequencesKt___SequencesKt$minus$3",
        "Lkotlin/sequences/Sequence;",
        "(Lkotlin/sequences/Sequence;Ljava/lang/Iterable;)V",
        "iterator",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic dRb:Ljava/lang/Iterable;

.field final synthetic receiver$0:Ldef/ccq;


# direct methods
.method constructor <init>(Ldef/ccq;Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ccq<",
            "+TT;>;",
            "Ljava/lang/Iterable;",
            ")V"
        }
    .end annotation

    .line 1441
    iput-object p1, p0, Ldef/cct$m;->receiver$0:Ldef/ccq;

    iput-object p2, p0, Ldef/cct$m;->dRb:Ljava/lang/Iterable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 1443
    iget-object v0, p0, Ldef/cct$m;->dRb:Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/t;->N(Ljava/lang/Iterable;)Ljava/util/Collection;

    move-result-object v0

    .line 1444
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1445
    iget-object v0, p0, Ldef/cct$m;->receiver$0:Ldef/ccq;

    invoke-interface {v0}, Ldef/ccq;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    .line 1447
    :cond_0
    iget-object v1, p0, Ldef/cct$m;->receiver$0:Ldef/ccq;

    new-instance v2, Ldef/cct$m$a;

    invoke-direct {v2, v0}, Ldef/cct$m$a;-><init>(Ljava/util/Collection;)V

    check-cast v2, Ldef/bxp;

    invoke-static {v1, v2}, Ldef/ccr;->n(Ldef/ccq;Ldef/bxp;)Ldef/ccq;

    move-result-object v0

    invoke-interface {v0}, Ldef/ccq;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
