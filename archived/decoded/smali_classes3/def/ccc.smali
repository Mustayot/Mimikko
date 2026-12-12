.class Ldef/ccc;
.super Ljava/lang/Object;
.source "Ranges.kt"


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
        "\u00000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0004\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000f\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0002\u0010\u0007\n\u0000\u001a\u0018\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0000\u001a0\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u0002H\u00080\u0007\"\u000e\u0008\u0000\u0010\u0008*\u0008\u0012\u0004\u0012\u0002H\u00080\t*\u0002H\u00082\u0006\u0010\n\u001a\u0002H\u0008H\u0086\u0002\u00a2\u0006\u0002\u0010\u000b\u001a\u001b\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000c*\u00020\r2\u0006\u0010\n\u001a\u00020\rH\u0087\u0002\u001a\u001b\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u000c*\u00020\u000e2\u0006\u0010\n\u001a\u00020\u000eH\u0087\u0002\u00a8\u0006\u000f"
    }
    aMD = {
        "checkStepIsPositive",
        "",
        "isPositive",
        "",
        "step",
        "",
        "rangeTo",
        "Lkotlin/ranges/ClosedRange;",
        "T",
        "",
        "that",
        "(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lkotlin/ranges/ClosedRange;",
        "Lkotlin/ranges/ClosedFloatingPointRange;",
        "",
        "",
        "kotlin-stdlib"
    }
    aME = "kotlin/ranges/RangesKt"
    aMG = 0x1
    k = 0x5
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a(ZLjava/lang/Number;)V
    .locals 2
    .param p1    # Ljava/lang/Number;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "step"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    return-void

    .line 133
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Step must be positive, was: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p1, 0x2e

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Throwable;

    throw p0
.end method

.method public static final ab(FF)Ldef/cbs;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF)",
            "Ldef/cbs<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 129
    new-instance v0, Ldef/cbr;

    invoke-direct {v0, p0, p1}, Ldef/cbr;-><init>(FF)V

    check-cast v0, Ldef/cbs;

    return-object v0
.end method

.method public static final j(Ljava/lang/Comparable;Ljava/lang/Comparable;)Ldef/cbt;
    .locals 1
    .param p0    # Ljava/lang/Comparable;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p1    # Ljava/lang/Comparable;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "-TT;>;>(TT;TT;)",
            "Ldef/cbt<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "$receiver"

    invoke-static {p0, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "that"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    new-instance v0, Ldef/cbu;

    invoke-direct {v0, p0, p1}, Ldef/cbu;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    check-cast v0, Ldef/cbt;

    return-object v0
.end method

.method public static final r(DD)Ldef/cbs;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(DD)",
            "Ldef/cbs<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/ad;
        aMJ = "1.1"
    .end annotation

    .line 119
    new-instance v0, Ldef/cbq;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/cbq;-><init>(DD)V

    check-cast v0, Ldef/cbs;

    return-object v0
.end method
