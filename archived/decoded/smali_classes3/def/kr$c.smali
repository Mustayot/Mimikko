.class Ldef/kr$c;
.super Ldef/kr$d;
.source "SpinedBuffer.java"

# interfaces
.implements Ldef/jh;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/kr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/kr$d<",
        "Ljava/lang/Long;",
        "[J",
        "Ldef/jh;",
        ">;",
        "Ldef/jh;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 291
    invoke-direct {p0}, Ldef/kr$d;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    .line 294
    invoke-direct {p0, p1}, Ldef/kr$d;-><init>(I)V

    return-void
.end method


# virtual methods
.method public U(J)J
    .locals 5

    .line 319
    invoke-virtual {p0, p1, p2}, Ldef/kr$c;->W(J)I

    move-result v0

    .line 320
    iget v1, p0, Ldef/kr$c;->aso:I

    if-nez v1, :cond_0

    if-nez v0, :cond_0

    .line 321
    iget-object v0, p0, Ldef/kr$c;->asq:Ljava/lang/Object;

    check-cast v0, [J

    long-to-int p1, p1

    aget-wide p1, v0, p1

    return-wide p1

    .line 323
    :cond_0
    iget-object v1, p0, Ldef/kr$c;->asr:[Ljava/lang/Object;

    check-cast v1, [[J

    aget-object v1, v1, v0

    iget-object v2, p0, Ldef/kr$c;->asp:[J

    aget-wide v3, v2, v0

    sub-long/2addr p1, v3

    long-to-int p1, p1

    aget-wide p1, v1, p1

    return-wide p1
.end method

.method public accept(J)V
    .locals 3

    .line 314
    invoke-virtual {p0}, Ldef/kr$c;->vu()V

    .line 315
    iget-object v0, p0, Ldef/kr$c;->asq:Ljava/lang/Object;

    check-cast v0, [J

    iget v1, p0, Ldef/kr$c;->asn:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ldef/kr$c;->asn:I

    aput-wide p1, v0, v1

    return-void
.end method

.method public synthetic bY(I)Ljava/lang/Object;
    .locals 0

    .line 289
    invoke-virtual {p0, p1}, Ldef/kr$c;->cd(I)[J

    move-result-object p1

    return-object p1
.end method

.method protected synthetic bZ(I)[Ljava/lang/Object;
    .locals 0

    .line 289
    invoke-virtual {p0, p1}, Ldef/kr$c;->cc(I)[[J

    move-result-object p1

    return-object p1
.end method

.method protected cc(I)[[J
    .locals 0

    .line 299
    new-array p1, p1, [[J

    return-object p1
.end method

.method public cd(I)[J
    .locals 0

    .line 304
    new-array p1, p1, [J

    return-object p1
.end method

.method protected d([J)I
    .locals 0

    .line 309
    array-length p1, p1

    return p1
.end method

.method public synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 289
    invoke-virtual {p0}, Ldef/kr$c;->uB()Ldef/kx$c;

    move-result-object v0

    return-object v0
.end method

.method public uB()Ldef/kx$c;
    .locals 1

    .line 328
    new-instance v0, Ldef/kr$c$1;

    invoke-direct {v0, p0}, Ldef/kr$c$1;-><init>(Ldef/kr$c;)V

    return-object v0
.end method

.method protected synthetic w(Ljava/lang/Object;)I
    .locals 0

    .line 289
    check-cast p1, [J

    invoke-virtual {p0, p1}, Ldef/kr$c;->d([J)I

    move-result p1

    return p1
.end method
