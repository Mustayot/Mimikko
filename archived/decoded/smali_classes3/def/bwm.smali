.class Ldef/bwm;
.super Ljava/lang/Object;
.source "SequenceBuilder.kt"


# annotations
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
        "\u0000:\n\u0000\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010(\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u001aK\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u0002H\n0\t\"\u0004\u0008\u0000\u0010\n2-\u0010\u000b\u001a)\u0008\u0001\u0012\n\u0012\u0008\u0012\u0004\u0012\u0002H\n0\r\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000f0\u000e\u0012\u0006\u0012\u0004\u0018\u00010\u00100\u000c\u00a2\u0006\u0002\u0008\u0011H\u0007\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010\u0012\u001aK\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u0002H\n0\u0014\"\u0004\u0008\u0000\u0010\n2-\u0010\u000b\u001a)\u0008\u0001\u0012\n\u0012\u0008\u0012\u0004\u0012\u0002H\n0\r\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000f0\u000e\u0012\u0006\u0012\u0004\u0018\u00010\u00100\u000c\u00a2\u0006\u0002\u0008\u0011H\u0007\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010\u0015\"\u0012\u0010\u0000\u001a\u00060\u0001j\u0002`\u0002X\u0082T\u00a2\u0006\u0002\n\u0000\"\u0012\u0010\u0003\u001a\u00060\u0001j\u0002`\u0002X\u0082T\u00a2\u0006\u0002\n\u0000\"\u0012\u0010\u0004\u001a\u00060\u0001j\u0002`\u0002X\u0082T\u00a2\u0006\u0002\n\u0000\"\u0012\u0010\u0005\u001a\u00060\u0001j\u0002`\u0002X\u0082T\u00a2\u0006\u0002\n\u0000\"\u0012\u0010\u0006\u001a\u00060\u0001j\u0002`\u0002X\u0082T\u00a2\u0006\u0002\n\u0000\"\u0012\u0010\u0007\u001a\u00060\u0001j\u0002`\u0002X\u0082T\u00a2\u0006\u0002\n\u0000*\u000c\u0008\u0002\u0010\u0016\"\u00020\u00012\u00020\u0001\u0082\u0002\u0004\n\u0002\u0008\t\u00a8\u0006\u0017"
    }
    aMD = {
        "State_Done",
        "",
        "Lkotlin/coroutines/experimental/State;",
        "State_Failed",
        "State_ManyNotReady",
        "State_ManyReady",
        "State_NotReady",
        "State_Ready",
        "buildIterator",
        "",
        "T",
        "builderAction",
        "Lkotlin/Function2;",
        "Lkotlin/coroutines/experimental/SequenceBuilder;",
        "Lkotlin/coroutines/experimental/Continuation;",
        "",
        "",
        "Lkotlin/ExtensionFunctionType;",
        "(Lkotlin/jvm/functions/Function2;)Ljava/util/Iterator;",
        "buildSequence",
        "Lkotlin/sequences/Sequence;",
        "(Lkotlin/jvm/functions/Function2;)Lkotlin/sequences/Sequence;",
        "State",
        "kotlin-stdlib"
    }
    aME = "kotlin/coroutines/experimental/SequenceBuilderKt"
    aMG = 0x1
    k = 0x5
.end annotation


# static fields
.field private static final dOt:I = 0x0

.field private static final dOu:I = 0x1

.field private static final dOv:I = 0x2

.field private static final dOw:I = 0x3

.field private static final dOx:I = 0x4

.field private static final dOy:I = 0x5


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a(Ldef/bya;)Ldef/ccq;
    .locals 1
    .param p0    # Ldef/bya;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bya<",
            "-",
            "Ldef/bwj<",
            "-TT;>;-",
            "Ldef/bwc<",
            "-",
            "Lkotlin/aq;",
            ">;+",
            "Ljava/lang/Object;",
            ">;)",
            "Ldef/ccq<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    const-string v0, "builderAction"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    new-instance v0, Ldef/bwm$a;

    invoke-direct {v0, p0}, Ldef/bwm$a;-><init>(Ldef/bya;)V

    check-cast v0, Ldef/ccq;

    return-object v0
.end method

.method public static final b(Ldef/bya;)Ljava/util/Iterator;
    .locals 2
    .param p0    # Ldef/bya;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bya<",
            "-",
            "Ldef/bwj<",
            "-TT;>;-",
            "Ldef/bwc<",
            "-",
            "Lkotlin/aq;",
            ">;+",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    const-string v0, "builderAction"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    new-instance v0, Ldef/bwk;

    invoke-direct {v0}, Ldef/bwk;-><init>()V

    .line 43
    move-object v1, v0

    check-cast v1, Ldef/bwc;

    invoke-static {p0, v0, v1}, Ldef/bwo;->d(Ldef/bya;Ljava/lang/Object;Ldef/bwc;)Ldef/bwc;

    move-result-object p0

    invoke-virtual {v0, p0}, Ldef/bwk;->b(Ldef/bwc;)V

    .line 44
    check-cast v0, Ljava/util/Iterator;

    return-object v0
.end method
