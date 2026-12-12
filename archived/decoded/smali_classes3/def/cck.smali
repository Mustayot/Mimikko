.class final Ldef/cck;
.super Ljava/lang/Object;
.source "Sequences.kt"

# interfaces
.implements Ldef/cci;
.implements Ldef/ccq;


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
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0001\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010(\n\u0002\u0008\u0002\u0008\u00c2\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u00012\u0008\u0012\u0004\u0012\u00020\u00020\u0003B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u0005\u001a\u00020\u00002\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u000f\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00020\tH\u0096\u0002J\u0010\u0010\n\u001a\u00020\u00002\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u000b"
    }
    aMD = {
        "Lkotlin/sequences/EmptySequence;",
        "Lkotlin/sequences/Sequence;",
        "",
        "Lkotlin/sequences/DropTakeSequence;",
        "()V",
        "drop",
        "n",
        "",
        "iterator",
        "",
        "take",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# static fields
.field public static final dQI:Ldef/cck;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    new-instance v0, Ldef/cck;

    invoke-direct {v0}, Ldef/cck;-><init>()V

    sput-object v0, Ldef/cck;->dQI:Ldef/cck;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 46
    sget-object v0, Lkotlin/collections/ab;->dNL:Lkotlin/collections/ab;

    check-cast v0, Ljava/util/Iterator;

    return-object v0
.end method

.method public synthetic rO(I)Ldef/ccq;
    .locals 0

    .line 45
    invoke-virtual {p0, p1}, Ldef/cck;->rR(I)Ldef/cck;

    move-result-object p1

    check-cast p1, Ldef/ccq;

    return-object p1
.end method

.method public synthetic rP(I)Ldef/ccq;
    .locals 0

    .line 45
    invoke-virtual {p0, p1}, Ldef/cck;->rS(I)Ldef/cck;

    move-result-object p1

    check-cast p1, Ldef/ccq;

    return-object p1
.end method

.method public rR(I)Ldef/cck;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 47
    sget-object p1, Ldef/cck;->dQI:Ldef/cck;

    return-object p1
.end method

.method public rS(I)Ldef/cck;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 48
    sget-object p1, Ldef/cck;->dQI:Ldef/cck;

    return-object p1
.end method
