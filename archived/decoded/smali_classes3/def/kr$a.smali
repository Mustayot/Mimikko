.class Ldef/kr$a;
.super Ldef/kr$d;
.source "SpinedBuffer.java"

# interfaces
.implements Ldef/il;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/kr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/kr$d<",
        "Ljava/lang/Double;",
        "[D",
        "Ldef/il;",
        ">;",
        "Ldef/il;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 347
    invoke-direct {p0}, Ldef/kr$d;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    .line 350
    invoke-direct {p0, p1}, Ldef/kr$d;-><init>(I)V

    return-void
.end method


# virtual methods
.method public S(J)D
    .locals 5

    .line 375
    invoke-virtual {p0, p1, p2}, Ldef/kr$a;->W(J)I

    move-result v0

    .line 376
    iget v1, p0, Ldef/kr$a;->aso:I

    if-nez v1, :cond_0

    if-nez v0, :cond_0

    .line 377
    iget-object v0, p0, Ldef/kr$a;->asq:Ljava/lang/Object;

    check-cast v0, [D

    long-to-int p1, p1

    aget-wide p1, v0, p1

    return-wide p1

    .line 379
    :cond_0
    iget-object v1, p0, Ldef/kr$a;->asr:[Ljava/lang/Object;

    check-cast v1, [[D

    aget-object v1, v1, v0

    iget-object v2, p0, Ldef/kr$a;->asp:[J

    aget-wide v3, v2, v0

    sub-long/2addr p1, v3

    long-to-int p1, p1

    aget-wide p1, v1, p1

    return-wide p1
.end method

.method public accept(D)V
    .locals 3

    .line 370
    invoke-virtual {p0}, Ldef/kr$a;->vu()V

    .line 371
    iget-object v0, p0, Ldef/kr$a;->asq:Ljava/lang/Object;

    check-cast v0, [D

    iget v1, p0, Ldef/kr$a;->asn:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ldef/kr$a;->asn:I

    aput-wide p1, v0, v1

    return-void
.end method

.method protected bW(I)[[D
    .locals 0

    .line 355
    new-array p1, p1, [[D

    return-object p1
.end method

.method public bX(I)[D
    .locals 0

    .line 360
    new-array p1, p1, [D

    return-object p1
.end method

.method public synthetic bY(I)Ljava/lang/Object;
    .locals 0

    .line 345
    invoke-virtual {p0, p1}, Ldef/kr$a;->bX(I)[D

    move-result-object p1

    return-object p1
.end method

.method protected synthetic bZ(I)[Ljava/lang/Object;
    .locals 0

    .line 345
    invoke-virtual {p0, p1}, Ldef/kr$a;->bW(I)[[D

    move-result-object p1

    return-object p1
.end method

.method protected c([D)I
    .locals 0

    .line 365
    array-length p1, p1

    return p1
.end method

.method public synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 345
    invoke-virtual {p0}, Ldef/kr$a;->uc()Ldef/kx$a;

    move-result-object v0

    return-object v0
.end method

.method public uc()Ldef/kx$a;
    .locals 1

    .line 384
    new-instance v0, Ldef/kr$a$1;

    invoke-direct {v0, p0}, Ldef/kr$a$1;-><init>(Ldef/kr$a;)V

    return-object v0
.end method

.method protected synthetic w(Ljava/lang/Object;)I
    .locals 0

    .line 345
    check-cast p1, [D

    invoke-virtual {p0, p1}, Ldef/kr$a;->c([D)I

    move-result p1

    return p1
.end method
