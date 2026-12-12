.class public Ldef/cby;
.super Ljava/lang/Object;
.source "Progressions.kt"

# interfaces
.implements Ldef/cay;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/cby$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/cay;",
        "Ljava/lang/Iterable<",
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
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u001c\n\u0002\u0010\t\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0016\u0018\u0000 \u00182\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0018B\u001f\u0008\u0000\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\u0006\u0010\u0004\u001a\u00020\u0002\u0012\u0006\u0010\u0005\u001a\u00020\u0002\u00a2\u0006\u0002\u0010\u0006J\u0013\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0096\u0002J\u0008\u0010\u0011\u001a\u00020\u0012H\u0016J\u0008\u0010\u0013\u001a\u00020\u000eH\u0016J\t\u0010\u0014\u001a\u00020\u0015H\u0096\u0002J\u0008\u0010\u0016\u001a\u00020\u0017H\u0016R\u0011\u0010\u0007\u001a\u00020\u0002\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u0002\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0002\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\t\u00a8\u0006\u0019"
    }
    aMD = {
        "Lkotlin/ranges/LongProgression;",
        "",
        "",
        "start",
        "endInclusive",
        "step",
        "(JJJ)V",
        "first",
        "getFirst",
        "()J",
        "last",
        "getLast",
        "getStep",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "isEmpty",
        "iterator",
        "Lkotlin/collections/LongIterator;",
        "toString",
        "",
        "Companion",
        "kotlin-runtime"
    }
    k = 0x1
.end annotation


# static fields
.field public static final dQm:Ldef/cby$a;


# instance fields
.field private final dQj:J

.field private final dQk:J

.field private final dQl:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ldef/cby$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/cby$a;-><init>(Ldef/bzf;)V

    sput-object v0, Ldef/cby;->dQm:Ldef/cby$a;

    return-void
.end method

.method public constructor <init>(JJJ)V
    .locals 3

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    cmp-long v2, p5, v0

    if-eqz v2, :cond_0

    .line 148
    iput-wide p1, p0, Ldef/cby;->dQj:J

    .line 153
    invoke-static/range {p1 .. p6}, Lkotlin/internal/m;->i(JJJ)J

    move-result-wide p1

    iput-wide p1, p0, Ldef/cby;->dQk:J

    .line 158
    iput-wide p5, p0, Ldef/cby;->dQl:J

    return-void

    .line 142
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Step must be non-zero"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method


# virtual methods
.method public final aPK()J
    .locals 2

    .line 148
    iget-wide v0, p0, Ldef/cby;->dQj:J

    return-wide v0
.end method

.method public final aPL()J
    .locals 2

    .line 153
    iget-wide v0, p0, Ldef/cby;->dQk:J

    return-wide v0
.end method

.method public final aPM()J
    .locals 2

    .line 158
    iget-wide v0, p0, Ldef/cby;->dQl:J

    return-wide v0
.end method

.method public aPN()Lkotlin/collections/am;
    .locals 8
    .annotation build Ldef/cka;
    .end annotation

    .line 160
    new-instance v7, Ldef/cbz;

    iget-wide v1, p0, Ldef/cby;->dQj:J

    iget-wide v3, p0, Ldef/cby;->dQk:J

    iget-wide v5, p0, Ldef/cby;->dQl:J

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Ldef/cbz;-><init>(JJJ)V

    check-cast v7, Lkotlin/collections/am;

    return-object v7
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1    # Ljava/lang/Object;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 166
    instance-of v0, p1, Ldef/cby;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ldef/cby;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ldef/cby;

    invoke-virtual {v0}, Ldef/cby;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-wide v0, p0, Ldef/cby;->dQj:J

    check-cast p1, Ldef/cby;

    iget-wide v2, p1, Ldef/cby;->dQj:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_2

    iget-wide v0, p0, Ldef/cby;->dQk:J

    iget-wide v2, p1, Ldef/cby;->dQk:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_2

    iget-wide v0, p0, Ldef/cby;->dQl:J

    iget-wide v2, p1, Ldef/cby;->dQl:J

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
    .locals 9

    .line 170
    invoke-virtual {p0}, Ldef/cby;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0x1f

    int-to-long v0, v0

    iget-wide v2, p0, Ldef/cby;->dQj:J

    iget-wide v4, p0, Ldef/cby;->dQj:J

    const/16 v6, 0x20

    ushr-long/2addr v4, v6

    xor-long/2addr v2, v4

    mul-long v2, v2, v0

    iget-wide v4, p0, Ldef/cby;->dQk:J

    iget-wide v7, p0, Ldef/cby;->dQk:J

    ushr-long/2addr v7, v6

    xor-long/2addr v4, v7

    add-long/2addr v2, v4

    mul-long v0, v0, v2

    iget-wide v2, p0, Ldef/cby;->dQl:J

    iget-wide v4, p0, Ldef/cby;->dQl:J

    ushr-long/2addr v4, v6

    xor-long/2addr v2, v4

    add-long/2addr v0, v2

    long-to-int v0, v0

    :goto_0
    return v0
.end method

.method public isEmpty()Z
    .locals 7

    .line 163
    iget-wide v0, p0, Ldef/cby;->dQl:J

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-lez v6, :cond_0

    iget-wide v0, p0, Ldef/cby;->dQj:J

    iget-wide v4, p0, Ldef/cby;->dQk:J

    cmp-long v6, v0, v4

    if-lez v6, :cond_1

    :goto_0
    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    iget-wide v0, p0, Ldef/cby;->dQj:J

    iget-wide v4, p0, Ldef/cby;->dQk:J

    cmp-long v6, v0, v4

    if-gez v6, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    return v2
.end method

.method public synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 134
    invoke-virtual {p0}, Ldef/cby;->aPN()Lkotlin/collections/am;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5
    .annotation build Ldef/cka;
    .end annotation

    .line 172
    iget-wide v0, p0, Ldef/cby;->dQl:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/cby;->dQj:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/cby;->dQk:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " step "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/cby;->dQl:J

    :goto_0
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/cby;->dQj:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " downTo "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/cby;->dQk:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " step "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/cby;->dQl:J

    neg-long v1, v1

    goto :goto_0

    :goto_1
    return-object v0
.end method
