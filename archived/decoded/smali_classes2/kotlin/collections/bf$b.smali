.class public final Lkotlin/collections/bf$b;
.super Ljava/lang/Object;
.source "Sequences.kt"

# interfaces
.implements Ldef/ccq;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkotlin/collections/bf;->a(Ldef/ccq;IIZZ)Ldef/ccq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ccq<",
        "Ljava/util/List<",
        "+TT;>;>;"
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
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0008\u0002\n\u0002\u0010(\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u000f\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0004H\u0096\u0002\u00a8\u0006\u0005\u00b8\u0006\u0000"
    }
    aMD = {
        "kotlin/sequences/SequencesKt__SequencesKt$Sequence$1",
        "Lkotlin/sequences/Sequence;",
        "(Lkotlin/jvm/functions/Function0;)V",
        "iterator",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic dNT:Ldef/ccq;

.field final synthetic dNU:I

.field final synthetic dNV:I

.field final synthetic dNW:Z

.field final synthetic dNX:Z


# direct methods
.method public constructor <init>(Ldef/ccq;IIZZ)V
    .locals 0

    iput-object p1, p0, Lkotlin/collections/bf$b;->dNT:Ldef/ccq;

    iput p2, p0, Lkotlin/collections/bf$b;->dNU:I

    iput p3, p0, Lkotlin/collections/bf$b;->dNV:I

    iput-boolean p4, p0, Lkotlin/collections/bf$b;->dNW:Z

    iput-boolean p5, p0, Lkotlin/collections/bf$b;->dNX:Z

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/List<",
            "+TT;>;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 619
    iget-object v0, p0, Lkotlin/collections/bf$b;->dNT:Ldef/ccq;

    invoke-interface {v0}, Ldef/ccq;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iget v1, p0, Lkotlin/collections/bf$b;->dNU:I

    iget v2, p0, Lkotlin/collections/bf$b;->dNV:I

    iget-boolean v3, p0, Lkotlin/collections/bf$b;->dNW:Z

    iget-boolean v4, p0, Lkotlin/collections/bf$b;->dNX:Z

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/collections/bf;->a(Ljava/util/Iterator;IIZZ)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
