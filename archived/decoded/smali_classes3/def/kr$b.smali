.class Ldef/kr$b;
.super Ldef/kr$d;
.source "SpinedBuffer.java"

# interfaces
.implements Ldef/iz;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/kr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/kr$d<",
        "Ljava/lang/Integer;",
        "[I",
        "Ldef/iz;",
        ">;",
        "Ldef/iz;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 233
    invoke-direct {p0}, Ldef/kr$d;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    .line 236
    invoke-direct {p0, p1}, Ldef/kr$d;-><init>(I)V

    return-void
.end method


# virtual methods
.method public T(J)I
    .locals 5

    .line 263
    invoke-virtual {p0, p1, p2}, Ldef/kr$b;->W(J)I

    move-result v0

    .line 264
    iget v1, p0, Ldef/kr$b;->aso:I

    if-nez v1, :cond_0

    if-nez v0, :cond_0

    .line 265
    iget-object v0, p0, Ldef/kr$b;->asq:Ljava/lang/Object;

    check-cast v0, [I

    long-to-int p1, p1

    aget p1, v0, p1

    return p1

    .line 267
    :cond_0
    iget-object v1, p0, Ldef/kr$b;->asr:[Ljava/lang/Object;

    check-cast v1, [[I

    aget-object v1, v1, v0

    iget-object v2, p0, Ldef/kr$b;->asp:[J

    aget-wide v3, v2, v0

    sub-long/2addr p1, v3

    long-to-int p1, p1

    aget p1, v1, p1

    return p1
.end method

.method public accept(I)V
    .locals 3

    .line 256
    invoke-virtual {p0}, Ldef/kr$b;->vu()V

    .line 257
    iget-object v0, p0, Ldef/kr$b;->asq:Ljava/lang/Object;

    check-cast v0, [I

    iget v1, p0, Ldef/kr$b;->asn:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ldef/kr$b;->asn:I

    aput p1, v0, v1

    return-void
.end method

.method public synthetic bY(I)Ljava/lang/Object;
    .locals 0

    .line 231
    invoke-virtual {p0, p1}, Ldef/kr$b;->cb(I)[I

    move-result-object p1

    return-object p1
.end method

.method protected synthetic bZ(I)[Ljava/lang/Object;
    .locals 0

    .line 231
    invoke-virtual {p0, p1}, Ldef/kr$b;->ca(I)[[I

    move-result-object p1

    return-object p1
.end method

.method protected ca(I)[[I
    .locals 0

    .line 241
    new-array p1, p1, [[I

    return-object p1
.end method

.method public cb(I)[I
    .locals 0

    .line 246
    new-array p1, p1, [I

    return-object p1
.end method

.method protected f([I)I
    .locals 0

    .line 251
    array-length p1, p1

    return p1
.end method

.method public synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 231
    invoke-virtual {p0}, Ldef/kr$b;->ur()Ldef/kx$b;

    move-result-object v0

    return-object v0
.end method

.method public ur()Ldef/kx$b;
    .locals 1

    .line 272
    new-instance v0, Ldef/kr$b$1;

    invoke-direct {v0, p0}, Ldef/kr$b$1;-><init>(Ldef/kr$b;)V

    return-object v0
.end method

.method protected synthetic w(Ljava/lang/Object;)I
    .locals 0

    .line 231
    check-cast p1, [I

    invoke-virtual {p0, p1}, Ldef/kr$b;->f([I)I

    move-result p1

    return p1
.end method
