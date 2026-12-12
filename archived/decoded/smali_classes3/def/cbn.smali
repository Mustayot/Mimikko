.class public Ldef/cbn;
.super Ljava/lang/Object;
.source "Progressions.kt"

# interfaces
.implements Ldef/cay;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/cbn$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/cay;",
        "Ljava/lang/Iterable<",
        "Ljava/lang/Character;",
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
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u001c\n\u0002\u0010\u000c\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0016\u0018\u0000 \u00192\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0019B\u001f\u0008\u0000\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\u0006\u0010\u0004\u001a\u00020\u0002\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u0096\u0002J\u0008\u0010\u0013\u001a\u00020\u0006H\u0016J\u0008\u0010\u0014\u001a\u00020\u0010H\u0016J\t\u0010\u0015\u001a\u00020\u0016H\u0096\u0002J\u0008\u0010\u0017\u001a\u00020\u0018H\u0016R\u0011\u0010\u0008\u001a\u00020\u0002\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u000b\u001a\u00020\u0002\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u001a"
    }
    aMD = {
        "Lkotlin/ranges/CharProgression;",
        "",
        "",
        "start",
        "endInclusive",
        "step",
        "",
        "(CCI)V",
        "first",
        "getFirst",
        "()C",
        "last",
        "getLast",
        "getStep",
        "()I",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "isEmpty",
        "iterator",
        "Lkotlin/collections/CharIterator;",
        "toString",
        "",
        "Companion",
        "kotlin-runtime"
    }
    k = 0x1
.end annotation


# static fields
.field public static final dPV:Ldef/cbn$a;


# instance fields
.field private final ass:I

.field private final dPT:C

.field private final dPU:C


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ldef/cbn$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/cbn$a;-><init>(Ldef/bzf;)V

    sput-object v0, Ldef/cbn;->dPV:Ldef/cbn$a;

    return-void
.end method

.method public constructor <init>(CCI)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p3, :cond_0

    .line 40
    iput-char p1, p0, Ldef/cbn;->dPT:C

    .line 45
    invoke-static {p1, p2, p3}, Lkotlin/internal/m;->F(III)I

    move-result p1

    int-to-char p1, p1

    iput-char p1, p0, Ldef/cbn;->dPU:C

    .line 50
    iput p3, p0, Ldef/cbn;->ass:I

    return-void

    .line 34
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Step must be non-zero"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method


# virtual methods
.method public final aPr()C
    .locals 1

    .line 40
    iget-char v0, p0, Ldef/cbn;->dPT:C

    return v0
.end method

.method public final aPs()C
    .locals 1

    .line 45
    iget-char v0, p0, Ldef/cbn;->dPU:C

    return v0
.end method

.method public final aPt()I
    .locals 1

    .line 50
    iget v0, p0, Ldef/cbn;->ass:I

    return v0
.end method

.method public aPu()Lkotlin/collections/s;
    .locals 4
    .annotation build Ldef/cka;
    .end annotation

    .line 52
    new-instance v0, Ldef/cbo;

    iget-char v1, p0, Ldef/cbn;->dPT:C

    iget-char v2, p0, Ldef/cbn;->dPU:C

    iget v3, p0, Ldef/cbn;->ass:I

    invoke-direct {v0, v1, v2, v3}, Ldef/cbo;-><init>(CCI)V

    check-cast v0, Lkotlin/collections/s;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2
    .param p1    # Ljava/lang/Object;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 58
    instance-of v0, p1, Ldef/cbn;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ldef/cbn;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ldef/cbn;

    invoke-virtual {v0}, Ldef/cbn;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-char v0, p0, Ldef/cbn;->dPT:C

    check-cast p1, Ldef/cbn;

    iget-char v1, p1, Ldef/cbn;->dPT:C

    if-ne v0, v1, :cond_2

    iget-char v0, p0, Ldef/cbn;->dPU:C

    iget-char v1, p1, Ldef/cbn;->dPU:C

    if-ne v0, v1, :cond_2

    iget v0, p0, Ldef/cbn;->ass:I

    iget p1, p1, Ldef/cbn;->ass:I

    if-ne v0, p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public hashCode()I
    .locals 2

    .line 62
    invoke-virtual {p0}, Ldef/cbn;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget-char v0, p0, Ldef/cbn;->dPT:C

    mul-int/lit8 v0, v0, 0x1f

    iget-char v1, p0, Ldef/cbn;->dPU:C

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Ldef/cbn;->ass:I

    add-int/2addr v0, v1

    :goto_0
    return v0
.end method

.method public isEmpty()Z
    .locals 4

    .line 55
    iget v0, p0, Ldef/cbn;->ass:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_0

    iget-char v0, p0, Ldef/cbn;->dPT:C

    iget-char v3, p0, Ldef/cbn;->dPU:C

    if-le v0, v3, :cond_1

    :goto_0
    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    iget-char v0, p0, Ldef/cbn;->dPT:C

    iget-char v3, p0, Ldef/cbn;->dPU:C

    if-ge v0, v3, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    return v1
.end method

.method public synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 26
    invoke-virtual {p0}, Ldef/cbn;->aPu()Lkotlin/collections/s;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2
    .annotation build Ldef/cka;
    .end annotation

    .line 64
    iget v0, p0, Ldef/cbn;->ass:I

    if-lez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-char v1, p0, Ldef/cbn;->dPT:C

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-char v1, p0, Ldef/cbn;->dPU:C

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, " step "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/cbn;->ass:I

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

    iget-char v1, p0, Ldef/cbn;->dPT:C

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, " downTo "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-char v1, p0, Ldef/cbn;->dPU:C

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, " step "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/cbn;->ass:I

    neg-int v1, v1

    goto :goto_0

    :goto_1
    return-object v0
.end method
