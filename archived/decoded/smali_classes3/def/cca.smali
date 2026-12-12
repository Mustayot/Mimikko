.class public final Ldef/cca;
.super Ldef/cby;
.source "Ranges.kt"

# interfaces
.implements Ldef/cbt;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/cca$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/cby;",
        "Ldef/cbt<",
        "Ljava/lang/Long;",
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
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0018\u0000 \u00152\u00020\u00012\u0008\u0012\u0004\u0012\u00020\u00030\u0002:\u0001\u0015B\u0015\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0006J\u0011\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u0003H\u0096\u0002J\u0013\u0010\r\u001a\u00020\u000b2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0096\u0002J\u0008\u0010\u0010\u001a\u00020\u0011H\u0016J\u0008\u0010\u0012\u001a\u00020\u000bH\u0016J\u0008\u0010\u0013\u001a\u00020\u0014H\u0016R\u0014\u0010\u0005\u001a\u00020\u00038VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008R\u0014\u0010\u0004\u001a\u00020\u00038VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\t\u0010\u0008\u00a8\u0006\u0016"
    }
    aMD = {
        "Lkotlin/ranges/LongRange;",
        "Lkotlin/ranges/LongProgression;",
        "Lkotlin/ranges/ClosedRange;",
        "",
        "start",
        "endInclusive",
        "(JJ)V",
        "getEndInclusive",
        "()Ljava/lang/Long;",
        "getStart",
        "contains",
        "",
        "value",
        "equals",
        "other",
        "",
        "hashCode",
        "",
        "isEmpty",
        "toString",
        "",
        "Companion",
        "kotlin-runtime"
    }
    k = 0x1
.end annotation


# static fields
.field private static final dQo:Ldef/cca;
    .annotation build Ldef/cka;
    .end annotation
.end field

.field public static final dQp:Ldef/cca$a;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Ldef/cca$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/cca$a;-><init>(Ldef/bzf;)V

    sput-object v0, Ldef/cca;->dQp:Ldef/cca$a;

    .line 95
    new-instance v0, Ldef/cca;

    const-wide/16 v1, 0x1

    const-wide/16 v3, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Ldef/cca;-><init>(JJ)V

    sput-object v0, Ldef/cca;->dQo:Ldef/cca;

    return-void
.end method

.method public constructor <init>(JJ)V
    .locals 7

    const-wide/16 v5, 0x1

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    .line 76
    invoke-direct/range {v0 .. v6}, Ldef/cby;-><init>(JJJ)V

    return-void
.end method

.method public static final synthetic aPQ()Ldef/cca;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 76
    sget-object v0, Ldef/cca;->dQo:Ldef/cca;

    return-object v0
.end method


# virtual methods
.method public aPO()Ljava/lang/Long;
    .locals 2
    .annotation build Ldef/cka;
    .end annotation

    .line 77
    invoke-virtual {p0}, Ldef/cca;->aPK()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public aPP()Ljava/lang/Long;
    .locals 2
    .annotation build Ldef/cka;
    .end annotation

    .line 78
    invoke-virtual {p0}, Ldef/cca;->aPL()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aPw()Ljava/lang/Comparable;
    .locals 1

    .line 76
    invoke-virtual {p0}, Ldef/cca;->aPO()Ljava/lang/Long;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    return-object v0
.end method

.method public synthetic aPy()Ljava/lang/Comparable;
    .locals 1

    .line 76
    invoke-virtual {p0}, Ldef/cca;->aPP()Ljava/lang/Long;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    return-object v0
.end method

.method public synthetic contains(Ljava/lang/Comparable;)Z
    .locals 2

    .line 76
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ldef/cca;->dl(J)Z

    move-result p1

    return p1
.end method

.method public dl(J)Z
    .locals 3

    .line 80
    invoke-virtual {p0}, Ldef/cca;->aPK()J

    move-result-wide v0

    cmp-long v2, v0, p1

    if-gtz v2, :cond_0

    invoke-virtual {p0}, Ldef/cca;->aPL()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1    # Ljava/lang/Object;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 85
    instance-of v0, p1, Ldef/cca;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ldef/cca;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ldef/cca;

    invoke-virtual {v0}, Ldef/cca;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Ldef/cca;->aPK()J

    move-result-wide v0

    check-cast p1, Ldef/cca;

    invoke-virtual {p1}, Ldef/cca;->aPK()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_2

    invoke-virtual {p0}, Ldef/cca;->aPL()J

    move-result-wide v0

    invoke-virtual {p1}, Ldef/cca;->aPL()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-nez p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public hashCode()I
    .locals 7

    .line 89
    invoke-virtual {p0}, Ldef/cca;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0x1f

    int-to-long v0, v0

    invoke-virtual {p0}, Ldef/cca;->aPK()J

    move-result-wide v2

    invoke-virtual {p0}, Ldef/cca;->aPK()J

    move-result-wide v4

    const/16 v6, 0x20

    ushr-long/2addr v4, v6

    xor-long/2addr v2, v4

    mul-long v0, v0, v2

    invoke-virtual {p0}, Ldef/cca;->aPL()J

    move-result-wide v2

    invoke-virtual {p0}, Ldef/cca;->aPL()J

    move-result-wide v4

    ushr-long/2addr v4, v6

    xor-long/2addr v2, v4

    add-long/2addr v0, v2

    long-to-int v0, v0

    :goto_0
    return v0
.end method

.method public isEmpty()Z
    .locals 5

    .line 82
    invoke-virtual {p0}, Ldef/cca;->aPK()J

    move-result-wide v0

    invoke-virtual {p0}, Ldef/cca;->aPL()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3
    .annotation build Ldef/cka;
    .end annotation

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/cca;->aPK()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/cca;->aPL()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
