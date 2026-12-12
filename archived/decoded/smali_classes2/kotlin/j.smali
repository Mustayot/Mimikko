.class public final Lkotlin/j;
.super Ljava/lang/Object;
.source "KotlinVersion.kt"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkotlin/j$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lkotlin/j;",
        ">;"
    }
.end annotation

.annotation build Lkotlin/ad;
    aMJ = "1.1"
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
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u000f\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u0007\u0018\u0000 \u00172\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0017B\u0017\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0005B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0007J\u0011\u0010\r\u001a\u00020\u00032\u0006\u0010\u000e\u001a\u00020\u0000H\u0096\u0002J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0011H\u0096\u0002J\u0008\u0010\u0012\u001a\u00020\u0003H\u0016J\u0016\u0010\u0013\u001a\u00020\u00102\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003J\u001e\u0010\u0013\u001a\u00020\u00102\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u0003J\u0008\u0010\u0014\u001a\u00020\u0015H\u0016J \u0010\u0016\u001a\u00020\u00032\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u0003H\u0002R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u000e\u0010\u000c\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    aMD = {
        "Lkotlin/KotlinVersion;",
        "",
        "major",
        "",
        "minor",
        "(II)V",
        "patch",
        "(III)V",
        "getMajor",
        "()I",
        "getMinor",
        "getPatch",
        "version",
        "compareTo",
        "other",
        "equals",
        "",
        "",
        "hashCode",
        "isAtLeast",
        "toString",
        "",
        "versionOf",
        "Companion",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# static fields
.field public static final dNb:I = 0xff

.field public static final dNc:Lkotlin/j;
    .annotation build Ldef/bwx;
    .end annotation

    .annotation build Ldef/cka;
    .end annotation
.end field

.field public static final dNd:Lkotlin/j$a;


# instance fields
.field private final dNa:I

.field private final major:I

.field private final minor:I

.field private final version:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lkotlin/j$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkotlin/j$a;-><init>(Ldef/bzf;)V

    sput-object v0, Lkotlin/j;->dNd:Lkotlin/j$a;

    .line 72
    new-instance v0, Lkotlin/j;

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/16 v3, 0x28

    invoke-direct {v0, v1, v2, v3}, Lkotlin/j;-><init>(III)V

    sput-object v0, Lkotlin/j;->dNc:Lkotlin/j;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    const/4 v0, 0x0

    .line 16
    invoke-direct {p0, p1, p2, v0}, Lkotlin/j;-><init>(III)V

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lkotlin/j;->major:I

    iput p2, p0, Lkotlin/j;->minor:I

    iput p3, p0, Lkotlin/j;->dNa:I

    .line 18
    iget p1, p0, Lkotlin/j;->major:I

    iget p2, p0, Lkotlin/j;->minor:I

    iget p3, p0, Lkotlin/j;->dNa:I

    invoke-direct {p0, p1, p2, p3}, Lkotlin/j;->x(III)I

    move-result p1

    iput p1, p0, Lkotlin/j;->version:I

    return-void
.end method

.method private final x(III)I
    .locals 2

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0xff

    if-lt v0, p1, :cond_3

    if-gez p2, :cond_1

    goto :goto_0

    :cond_1
    if-lt v0, p2, :cond_3

    if-gez p3, :cond_2

    goto :goto_0

    :cond_2
    if-lt v0, p3, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_4

    shl-int/lit8 p1, p1, 0x10

    shl-int/lit8 p2, p2, 0x8

    add-int/2addr p1, p2

    add-int/2addr p1, p3

    return p1

    .line 22
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Version components are out of range: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p1, 0x2e

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 21
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast p2, Ljava/lang/Throwable;

    throw p2
.end method


# virtual methods
.method public a(Lkotlin/j;)I
    .locals 1
    .param p1    # Lkotlin/j;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "other"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    iget v0, p0, Lkotlin/j;->version:I

    iget p1, p1, Lkotlin/j;->version:I

    sub-int/2addr v0, p1

    return v0
.end method

.method public final aMz()I
    .locals 1

    .line 12
    iget v0, p0, Lkotlin/j;->dNa:I

    return v0
.end method

.method public synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 12
    check-cast p1, Lkotlin/j;

    invoke-virtual {p0, p1}, Lkotlin/j;->a(Lkotlin/j;)I

    move-result p1

    return p1
.end method

.method public final cq(II)Z
    .locals 1

    .line 49
    iget v0, p0, Lkotlin/j;->major:I

    if-gt v0, p1, :cond_1

    iget v0, p0, Lkotlin/j;->major:I

    if-ne v0, p1, :cond_0

    iget p1, p0, Lkotlin/j;->minor:I

    if-lt p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3
    .param p1    # Ljava/lang/Object;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 33
    move-object v0, p0

    check-cast v0, Lkotlin/j;

    const/4 v1, 0x1

    if-ne v0, p1, :cond_0

    return v1

    .line 34
    :cond_0
    instance-of v0, p1, Lkotlin/j;

    if-nez v0, :cond_1

    const/4 p1, 0x0

    :cond_1
    check-cast p1, Lkotlin/j;

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 35
    iget v2, p0, Lkotlin/j;->version:I

    iget p1, p1, Lkotlin/j;->version:I

    if-ne v2, p1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    :cond_3
    return v0
.end method

.method public final getMajor()I
    .locals 1

    .line 12
    iget v0, p0, Lkotlin/j;->major:I

    return v0
.end method

.method public final getMinor()I
    .locals 1

    .line 12
    iget v0, p0, Lkotlin/j;->minor:I

    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 38
    iget v0, p0, Lkotlin/j;->version:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3
    .annotation build Ldef/cka;
    .end annotation

    .line 30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lkotlin/j;->major:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v2, p0, Lkotlin/j;->minor:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v1, p0, Lkotlin/j;->dNa:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final y(III)Z
    .locals 1

    .line 59
    iget v0, p0, Lkotlin/j;->major:I

    if-gt v0, p1, :cond_1

    iget v0, p0, Lkotlin/j;->major:I

    if-ne v0, p1, :cond_0

    iget p1, p0, Lkotlin/j;->minor:I

    if-gt p1, p2, :cond_1

    iget p1, p0, Lkotlin/j;->minor:I

    if-ne p1, p2, :cond_0

    iget p1, p0, Lkotlin/j;->dNa:I

    if-lt p1, p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
