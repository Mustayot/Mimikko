.class public final Ldef/cct$n;
.super Ljava/lang/Object;
.source "_Sequences.kt"

# interfaces
.implements Ldef/ccq;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cct;->a(Ldef/ccq;Ldef/ccq;)Ldef/ccq;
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
        "kotlin/sequences/SequencesKt___SequencesKt$minus$4",
        "Lkotlin/sequences/Sequence;",
        "(Lkotlin/sequences/Sequence;Lkotlin/sequences/Sequence;)V",
        "iterator",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic dRc:Ldef/ccq;

.field final synthetic receiver$0:Ldef/ccq;


# direct methods
.method constructor <init>(Ldef/ccq;Ldef/ccq;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ccq<",
            "+TT;>;",
            "Ldef/ccq;",
            ")V"
        }
    .end annotation

    .line 1461
    iput-object p1, p0, Ldef/cct$n;->receiver$0:Ldef/ccq;

    iput-object p2, p0, Ldef/cct$n;->dRc:Ldef/ccq;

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

    .line 1463
    iget-object v0, p0, Ldef/cct$n;->dRc:Ldef/ccq;

    invoke-static {v0}, Ldef/ccr;->p(Ldef/ccq;)Ljava/util/HashSet;

    move-result-object v0

    .line 1464
    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1465
    iget-object v0, p0, Ldef/cct$n;->receiver$0:Ldef/ccq;

    invoke-interface {v0}, Ldef/ccq;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    .line 1467
    :cond_0
    iget-object v1, p0, Ldef/cct$n;->receiver$0:Ldef/ccq;

    new-instance v2, Ldef/cct$n$a;

    invoke-direct {v2, v0}, Ldef/cct$n$a;-><init>(Ljava/util/HashSet;)V

    check-cast v2, Ldef/bxp;

    invoke-static {v1, v2}, Ldef/ccr;->n(Ldef/ccq;Ldef/bxp;)Ldef/ccq;

    move-result-object v0

    invoke-interface {v0}, Ldef/ccq;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
