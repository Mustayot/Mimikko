.class public Ldef/afy$a;
.super Ljava/lang/Object;
.source "SegmentIndexBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/afy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field bmi:B

.field bmj:I

.field bmk:J

.field bml:B

.field bmm:B

.field bmn:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IIJZII)V
    .locals 0

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    int-to-byte p1, p1

    .line 188
    iput-byte p1, p0, Ldef/afy$a;->bmi:B

    .line 189
    iput p2, p0, Ldef/afy$a;->bmj:I

    .line 190
    iput-wide p3, p0, Ldef/afy$a;->bmk:J

    int-to-byte p1, p5

    .line 191
    iput-byte p1, p0, Ldef/afy$a;->bml:B

    int-to-byte p1, p6

    .line 192
    iput-byte p1, p0, Ldef/afy$a;->bmm:B

    .line 193
    iput p7, p0, Ldef/afy$a;->bmn:I

    return-void
.end method


# virtual methods
.method public NZ()B
    .locals 1

    .line 203
    iget-byte v0, p0, Ldef/afy$a;->bmi:B

    return v0
.end method

.method public Oa()I
    .locals 1

    .line 217
    iget v0, p0, Ldef/afy$a;->bmj:I

    return v0
.end method

.method public Ob()J
    .locals 2

    .line 225
    iget-wide v0, p0, Ldef/afy$a;->bmk:J

    return-wide v0
.end method

.method public Oc()B
    .locals 1

    .line 233
    iget-byte v0, p0, Ldef/afy$a;->bml:B

    return v0
.end method

.method public Od()B
    .locals 1

    .line 241
    iget-byte v0, p0, Ldef/afy$a;->bmm:B

    return v0
.end method

.method public Oe()I
    .locals 1

    .line 249
    iget v0, p0, Ldef/afy$a;->bmn:I

    return v0
.end method

.method public bz(J)V
    .locals 0

    .line 229
    iput-wide p1, p0, Ldef/afy$a;->bmk:J

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_8

    .line 271
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 273
    :cond_1
    check-cast p1, Ldef/afy$a;

    .line 275
    iget-byte v2, p0, Ldef/afy$a;->bmi:B

    iget-byte v3, p1, Ldef/afy$a;->bmi:B

    if-eq v2, v3, :cond_2

    return v1

    .line 276
    :cond_2
    iget v2, p0, Ldef/afy$a;->bmj:I

    iget v3, p1, Ldef/afy$a;->bmj:I

    if-eq v2, v3, :cond_3

    return v1

    .line 277
    :cond_3
    iget v2, p0, Ldef/afy$a;->bmn:I

    iget v3, p1, Ldef/afy$a;->bmn:I

    if-eq v2, v3, :cond_4

    return v1

    .line 278
    :cond_4
    iget-byte v2, p0, Ldef/afy$a;->bmm:B

    iget-byte v3, p1, Ldef/afy$a;->bmm:B

    if-eq v2, v3, :cond_5

    return v1

    .line 279
    :cond_5
    iget-byte v2, p0, Ldef/afy$a;->bml:B

    iget-byte v3, p1, Ldef/afy$a;->bml:B

    if-eq v2, v3, :cond_6

    return v1

    .line 280
    :cond_6
    iget-wide v2, p0, Ldef/afy$a;->bmk:J

    iget-wide v4, p1, Ldef/afy$a;->bmk:J

    cmp-long p1, v2, v4

    if-eqz p1, :cond_7

    return v1

    :cond_7
    return v0

    :cond_8
    :goto_0
    return v1
.end method

.method public hashCode()I
    .locals 6

    .line 287
    iget-byte v0, p0, Ldef/afy$a;->bmi:B

    mul-int/lit8 v0, v0, 0x1f

    .line 288
    iget v1, p0, Ldef/afy$a;->bmj:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 289
    iget-wide v1, p0, Ldef/afy$a;->bmk:J

    iget-wide v3, p0, Ldef/afy$a;->bmk:J

    const/16 v5, 0x20

    ushr-long/2addr v3, v5

    xor-long/2addr v1, v3

    long-to-int v1, v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 290
    iget-byte v1, p0, Ldef/afy$a;->bml:B

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 291
    iget-byte v1, p0, Ldef/afy$a;->bmm:B

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 292
    iget v1, p0, Ldef/afy$a;->bmn:I

    add-int/2addr v0, v1

    return v0
.end method

.method public hf(I)V
    .locals 0

    .line 221
    iput p1, p0, Ldef/afy$a;->bmj:I

    return-void
.end method

.method public hg(I)V
    .locals 0

    .line 253
    iput p1, p0, Ldef/afy$a;->bmn:I

    return-void
.end method

.method public j(B)V
    .locals 0

    .line 213
    iput-byte p1, p0, Ldef/afy$a;->bmi:B

    return-void
.end method

.method public k(B)V
    .locals 0

    .line 237
    iput-byte p1, p0, Ldef/afy$a;->bml:B

    return-void
.end method

.method public l(B)V
    .locals 0

    .line 245
    iput-byte p1, p0, Ldef/afy$a;->bmm:B

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Entry{referenceType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 259
    iget-byte v1, p0, Ldef/afy$a;->bmi:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", referencedSize="

    .line 260
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/afy$a;->bmj:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", subsegmentDuration="

    .line 261
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/afy$a;->bmk:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", startsWithSap="

    .line 262
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Ldef/afy$a;->bml:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sapType="

    .line 263
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Ldef/afy$a;->bmm:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sapDeltaTime="

    .line 264
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/afy$a;->bmn:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 265
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 258
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
