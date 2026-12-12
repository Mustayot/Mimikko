.class public Ldef/vu;
.super Ljava/lang/Object;
.source "SampleFlags.java"


# instance fields
.field private aMZ:B

.field private aNa:B

.field private aNb:B

.field private aNc:B

.field private aNd:B

.field private aNe:B

.field private aNf:Z

.field private aNg:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 6

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    const-wide/32 v2, -0x10000000

    and-long/2addr v2, v0

    const/16 p1, 0x1c

    shr-long/2addr v2, p1

    long-to-int p1, v2

    int-to-byte p1, p1

    .line 50
    iput-byte p1, p0, Ldef/vu;->aMZ:B

    const-wide/32 v2, 0xc000000

    and-long/2addr v2, v0

    const/16 p1, 0x1a

    shr-long/2addr v2, p1

    long-to-int p1, v2

    int-to-byte p1, p1

    .line 51
    iput-byte p1, p0, Ldef/vu;->aNa:B

    const-wide/32 v2, 0x3000000

    and-long/2addr v2, v0

    const/16 p1, 0x18

    shr-long/2addr v2, p1

    long-to-int p1, v2

    int-to-byte p1, p1

    .line 52
    iput-byte p1, p0, Ldef/vu;->aNb:B

    const-wide/32 v2, 0xc00000

    and-long/2addr v2, v0

    const/16 p1, 0x16

    shr-long/2addr v2, p1

    long-to-int p1, v2

    int-to-byte p1, p1

    .line 53
    iput-byte p1, p0, Ldef/vu;->aNc:B

    const-wide/32 v2, 0x300000

    and-long/2addr v2, v0

    const/16 p1, 0x14

    shr-long/2addr v2, p1

    long-to-int p1, v2

    int-to-byte p1, p1

    .line 54
    iput-byte p1, p0, Ldef/vu;->aNd:B

    const-wide/32 v2, 0xe0000

    and-long/2addr v2, v0

    const/16 p1, 0x11

    shr-long/2addr v2, p1

    long-to-int p1, v2

    int-to-byte p1, p1

    .line 55
    iput-byte p1, p0, Ldef/vu;->aNe:B

    const-wide/32 v2, 0x10000

    and-long/2addr v2, v0

    const/16 p1, 0x10

    shr-long/2addr v2, p1

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 56
    :goto_0
    iput-boolean p1, p0, Ldef/vu;->aNf:Z

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    long-to-int p1, v0

    .line 57
    iput p1, p0, Ldef/vu;->aNg:I

    return-void
.end method


# virtual methods
.method public B(Ljava/nio/ByteBuffer;)V
    .locals 4

    .line 64
    iget-byte v0, p0, Ldef/vu;->aMZ:B

    shl-int/lit8 v0, v0, 0x1c

    int-to-long v0, v0

    const-wide/16 v2, 0x0

    or-long/2addr v0, v2

    .line 65
    iget-byte v2, p0, Ldef/vu;->aNa:B

    shl-int/lit8 v2, v2, 0x1a

    int-to-long v2, v2

    or-long/2addr v0, v2

    .line 66
    iget-byte v2, p0, Ldef/vu;->aNb:B

    shl-int/lit8 v2, v2, 0x18

    int-to-long v2, v2

    or-long/2addr v0, v2

    .line 67
    iget-byte v2, p0, Ldef/vu;->aNc:B

    shl-int/lit8 v2, v2, 0x16

    int-to-long v2, v2

    or-long/2addr v0, v2

    .line 68
    iget-byte v2, p0, Ldef/vu;->aNd:B

    shl-int/lit8 v2, v2, 0x14

    int-to-long v2, v2

    or-long/2addr v0, v2

    .line 69
    iget-byte v2, p0, Ldef/vu;->aNe:B

    shl-int/lit8 v2, v2, 0x11

    int-to-long v2, v2

    or-long/2addr v0, v2

    .line 70
    iget-boolean v2, p0, Ldef/vu;->aNf:Z

    shl-int/lit8 v2, v2, 0x10

    int-to-long v2, v2

    or-long/2addr v0, v2

    .line 71
    iget v2, p0, Ldef/vu;->aNg:I

    int-to-long v2, v2

    or-long/2addr v0, v2

    .line 72
    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    return-void
.end method

.method public Dd()I
    .locals 1

    .line 76
    iget-byte v0, p0, Ldef/vu;->aMZ:B

    return v0
.end method

.method public De()I
    .locals 1

    .line 95
    iget-byte v0, p0, Ldef/vu;->aNb:B

    return v0
.end method

.method public Dg()I
    .locals 1

    .line 155
    iget-byte v0, p0, Ldef/vu;->aNd:B

    return v0
.end method

.method public Eq()I
    .locals 1

    .line 125
    iget-byte v0, p0, Ldef/vu;->aNc:B

    return v0
.end method

.method public Er()I
    .locals 1

    .line 174
    iget-byte v0, p0, Ldef/vu;->aNe:B

    return v0
.end method

.method public Es()Z
    .locals 1

    .line 182
    iget-boolean v0, p0, Ldef/vu;->aNf:Z

    return v0
.end method

.method public Et()I
    .locals 1

    .line 191
    iget v0, p0, Ldef/vu;->aNg:I

    return v0
.end method

.method public bt(Z)V
    .locals 0

    .line 187
    iput-boolean p1, p0, Ldef/vu;->aNf:Z

    return-void
.end method

.method public dA(I)V
    .locals 0

    int-to-byte p1, p1

    .line 110
    iput-byte p1, p0, Ldef/vu;->aNb:B

    return-void
.end method

.method public dC(I)V
    .locals 0

    int-to-byte p1, p1

    .line 170
    iput-byte p1, p0, Ldef/vu;->aNd:B

    return-void
.end method

.method public dY(I)V
    .locals 0

    int-to-byte p1, p1

    .line 140
    iput-byte p1, p0, Ldef/vu;->aNc:B

    return-void
.end method

.method public dZ(I)V
    .locals 0

    int-to-byte p1, p1

    .line 178
    iput-byte p1, p0, Ldef/vu;->aNe:B

    return-void
.end method

.method public dz(I)V
    .locals 0

    int-to-byte p1, p1

    .line 80
    iput-byte p1, p0, Ldef/vu;->aMZ:B

    return-void
.end method

.method public ea(I)V
    .locals 0

    .line 195
    iput p1, p0, Ldef/vu;->aNg:I

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_a

    .line 215
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 217
    :cond_1
    check-cast p1, Ldef/vu;

    .line 219
    iget-byte v2, p0, Ldef/vu;->aNa:B

    iget-byte v3, p1, Ldef/vu;->aNa:B

    if-eq v2, v3, :cond_2

    return v1

    .line 220
    :cond_2
    iget-byte v2, p0, Ldef/vu;->aMZ:B

    iget-byte v3, p1, Ldef/vu;->aMZ:B

    if-eq v2, v3, :cond_3

    return v1

    .line 221
    :cond_3
    iget v2, p0, Ldef/vu;->aNg:I

    iget v3, p1, Ldef/vu;->aNg:I

    if-eq v2, v3, :cond_4

    return v1

    .line 222
    :cond_4
    iget-byte v2, p0, Ldef/vu;->aNb:B

    iget-byte v3, p1, Ldef/vu;->aNb:B

    if-eq v2, v3, :cond_5

    return v1

    .line 223
    :cond_5
    iget-byte v2, p0, Ldef/vu;->aNd:B

    iget-byte v3, p1, Ldef/vu;->aNd:B

    if-eq v2, v3, :cond_6

    return v1

    .line 224
    :cond_6
    iget-byte v2, p0, Ldef/vu;->aNc:B

    iget-byte v3, p1, Ldef/vu;->aNc:B

    if-eq v2, v3, :cond_7

    return v1

    .line 225
    :cond_7
    iget-boolean v2, p0, Ldef/vu;->aNf:Z

    iget-boolean v3, p1, Ldef/vu;->aNf:Z

    if-eq v2, v3, :cond_8

    return v1

    .line 226
    :cond_8
    iget-byte v2, p0, Ldef/vu;->aNe:B

    iget-byte p1, p1, Ldef/vu;->aNe:B

    if-eq v2, p1, :cond_9

    return v1

    :cond_9
    return v0

    :cond_a
    :goto_0
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 233
    iget-byte v0, p0, Ldef/vu;->aMZ:B

    mul-int/lit8 v0, v0, 0x1f

    .line 234
    iget-byte v1, p0, Ldef/vu;->aNa:B

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 235
    iget-byte v1, p0, Ldef/vu;->aNb:B

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 236
    iget-byte v1, p0, Ldef/vu;->aNc:B

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 237
    iget-byte v1, p0, Ldef/vu;->aNd:B

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 238
    iget-byte v1, p0, Ldef/vu;->aNe:B

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 239
    iget-boolean v1, p0, Ldef/vu;->aNf:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 240
    iget v1, p0, Ldef/vu;->aNg:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 200
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SampleFlags{reserved="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 201
    iget-byte v1, p0, Ldef/vu;->aMZ:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isLeading="

    .line 202
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Ldef/vu;->aNa:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", depOn="

    .line 203
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Ldef/vu;->aNb:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isDepOn="

    .line 204
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Ldef/vu;->aNc:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hasRedundancy="

    .line 205
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Ldef/vu;->aNd:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", padValue="

    .line 206
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Ldef/vu;->aNe:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isDiffSample="

    .line 207
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/vu;->aNf:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", degradPrio="

    .line 208
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/vu;->aNg:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 209
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 200
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
