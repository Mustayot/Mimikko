.class public Ldef/cbv;
.super Ljava/lang/Object;
.source "Progressions.kt"

# interfaces
.implements Ldef/cay;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/cbv$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/cay;",
        "Ljava/lang/Iterable<",
        "Ljava/lang/Integer;",
        ">;"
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
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u001c\n\u0002\u0010\u0008\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0016\u0018\u0000 \u00172\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0017B\u001f\u0008\u0000\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\u0006\u0010\u0004\u001a\u00020\u0002\u0012\u0006\u0010\u0005\u001a\u00020\u0002\u00a2\u0006\u0002\u0010\u0006J\u0013\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0096\u0002J\u0008\u0010\u0011\u001a\u00020\u0002H\u0016J\u0008\u0010\u0012\u001a\u00020\u000eH\u0016J\t\u0010\u0013\u001a\u00020\u0014H\u0096\u0002J\u0008\u0010\u0015\u001a\u00020\u0016H\u0016R\u0011\u0010\u0007\u001a\u00020\u0002\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u0002\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0002\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\t\u00a8\u0006\u0018"
    }
    aMD = {
        "Lkotlin/ranges/IntProgression;",
        "",
        "",
        "start",
        "endInclusive",
        "step",
        "(III)V",
        "first",
        "getFirst",
        "()I",
        "last",
        "getLast",
        "getStep",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "isEmpty",
        "iterator",
        "Lkotlin/collections/IntIterator;",
        "toString",
        "",
        "Companion",
        "kotlin-runtime"
    }
    k = 0x1
.end annotation


# static fields
.field public static final dQg:Ldef/cbv$a;


# instance fields
.field private final aqr:I

.field private final ass:I

.field private final dQf:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ldef/cbv$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/cbv$a;-><init>(Ldef/bzf;)V

    sput-object v0, Ldef/cbv;->dQg:Ldef/cbv$a;

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p3, :cond_0

    .line 94
    iput p1, p0, Ldef/cbv;->aqr:I

    .line 99
    invoke-static {p1, p2, p3}, Lkotlin/internal/m;->F(III)I

    move-result p1

    iput p1, p0, Ldef/cbv;->dQf:I

    .line 104
    iput p3, p0, Ldef/cbv;->ass:I

    return-void

    .line 88
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Step must be non-zero"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method


# virtual methods
.method public aPF()Lkotlin/collections/al;
    .locals 4
    .annotation build Ldef/cka;
    .end annotation

    .line 106
    new-instance v0, Ldef/cbw;

    iget v1, p0, Ldef/cbv;->aqr:I

    iget v2, p0, Ldef/cbv;->dQf:I

    iget v3, p0, Ldef/cbv;->ass:I

    invoke-direct {v0, v1, v2, v3}, Ldef/cbw;-><init>(III)V

    check-cast v0, Lkotlin/collections/al;

    return-object v0
.end method

.method public final aPt()I
    .locals 1

    .line 104
    iget v0, p0, Ldef/cbv;->ass:I

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2
    .param p1    # Ljava/lang/Object;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 112
    instance-of v0, p1, Ldef/cbv;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ldef/cbv;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ldef/cbv;

    invoke-virtual {v0}, Ldef/cbv;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget v0, p0, Ldef/cbv;->aqr:I

    check-cast p1, Ldef/cbv;

    iget v1, p1, Ldef/cbv;->aqr:I

    if-ne v0, v1, :cond_2

    iget v0, p0, Ldef/cbv;->dQf:I

    iget v1, p1, Ldef/cbv;->dQf:I

    if-ne v0, v1, :cond_2

    iget v0, p0, Ldef/cbv;->ass:I

    iget p1, p1, Ldef/cbv;->ass:I

    if-ne v0, p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final getFirst()I
    .locals 1

    .line 94
    iget v0, p0, Ldef/cbv;->aqr:I

    return v0
.end method

.method public final getLast()I
    .locals 1

    .line 99
    iget v0, p0, Ldef/cbv;->dQf:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 116
    invoke-virtual {p0}, Ldef/cbv;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget v0, p0, Ldef/cbv;->aqr:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Ldef/cbv;->dQf:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Ldef/cbv;->ass:I

    add-int/2addr v0, v1

    :goto_0
    return v0
.end method

.method public isEmpty()Z
    .locals 4

    .line 109
    iget v0, p0, Ldef/cbv;->ass:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_0

    iget v0, p0, Ldef/cbv;->aqr:I

    iget v3, p0, Ldef/cbv;->dQf:I

    if-le v0, v3, :cond_1

    :goto_0
    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    iget v0, p0, Ldef/cbv;->aqr:I

    iget v3, p0, Ldef/cbv;->dQf:I

    if-ge v0, v3, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    return v1
.end method

.method public synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 80
    invoke-virtual {p0}, Ldef/cbv;->aPF()Lkotlin/collections/al;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2
    .annotation build Ldef/cka;
    .end annotation

    .line 118
    iget v0, p0, Ldef/cbv;->ass:I

    if-lez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/cbv;->aqr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/cbv;->dQf:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " step "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/cbv;->ass:I

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/cbv;->aqr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " downTo "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/cbv;->dQf:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " step "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/cbv;->ass:I

    neg-int v1, v1

    goto :goto_0

    :goto_1
    return-object v0
.end method
