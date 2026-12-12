.class public final Ldef/cct$q;
.super Ljava/lang/Object;
.source "_Sequences.kt"

# interfaces
.implements Ldef/ccq;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cct;->n(Ldef/ccq;)Ldef/ccq;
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
        "kotlin/sequences/SequencesKt___SequencesKt$sorted$1",
        "Lkotlin/sequences/Sequence;",
        "(Lkotlin/sequences/Sequence;)V",
        "iterator",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic receiver$0:Ldef/ccq;


# direct methods
.method constructor <init>(Ldef/ccq;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ccq<",
            "+TT;>;)V"
        }
    .end annotation

    .line 509
    iput-object p1, p0, Ldef/cct$q;->receiver$0:Ldef/ccq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 511
    iget-object v0, p0, Ldef/cct$q;->receiver$0:Ldef/ccq;

    invoke-static {v0}, Ldef/ccr;->r(Ldef/ccq;)Ljava/util/List;

    move-result-object v0

    .line 512
    invoke-static {v0}, Lkotlin/collections/t;->sort(Ljava/util/List;)V

    .line 513
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
