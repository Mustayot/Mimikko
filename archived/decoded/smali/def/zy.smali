.class public final Ldef/zy;
.super Ljava/lang/Object;
.source "CodedInputByteBufferNano.java"


# static fields
.field private static final aZm:I = 0x40

.field private static final aZn:I = 0x4000000


# instance fields
.field private aZe:I

.field private aZf:I

.field private aZg:I

.field private aZh:I

.field private aZi:I

.field private aZj:I

.field private aZk:I

.field private aZl:I

.field private final buffer:[B

.field private bufferSize:I


# direct methods
.method private constructor <init>([BII)V
    .locals 1

    .line 417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7fffffff

    .line 405
    iput v0, p0, Ldef/zy;->aZi:I

    const/16 v0, 0x40

    .line 409
    iput v0, p0, Ldef/zy;->aZk:I

    const/high16 v0, 0x4000000

    .line 412
    iput v0, p0, Ldef/zy;->aZl:I

    .line 418
    iput-object p1, p0, Ldef/zy;->buffer:[B

    .line 419
    iput p2, p0, Ldef/zy;->aZe:I

    add-int/2addr p3, p2

    .line 420
    iput p3, p0, Ldef/zy;->bufferSize:I

    .line 421
    iput p2, p0, Ldef/zy;->aZg:I

    return-void
.end method

.method public static E([B)Ldef/zy;
    .locals 2

    .line 52
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Ldef/zy;->e([BII)Ldef/zy;

    move-result-object p0

    return-object p0
.end method

.method private Jk()V
    .locals 2

    .line 495
    iget v0, p0, Ldef/zy;->bufferSize:I

    iget v1, p0, Ldef/zy;->aZf:I

    add-int/2addr v0, v1

    iput v0, p0, Ldef/zy;->bufferSize:I

    .line 496
    iget v0, p0, Ldef/zy;->bufferSize:I

    .line 497
    iget v1, p0, Ldef/zy;->aZi:I

    if-le v0, v1, :cond_0

    .line 499
    iget v1, p0, Ldef/zy;->aZi:I

    sub-int/2addr v0, v1

    iput v0, p0, Ldef/zy;->aZf:I

    .line 500
    iget v0, p0, Ldef/zy;->bufferSize:I

    iget v1, p0, Ldef/zy;->aZf:I

    sub-int/2addr v0, v1

    iput v0, p0, Ldef/zy;->bufferSize:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 502
    iput v0, p0, Ldef/zy;->aZf:I

    :goto_0
    return-void
.end method

.method public static aS(J)J
    .locals 4

    const/4 v0, 0x1

    ushr-long v0, p0, v0

    const-wide/16 v2, 0x1

    and-long/2addr p0, v2

    neg-long p0, p0

    xor-long/2addr p0, v0

    return-wide p0
.end method

.method public static e([BII)Ldef/zy;
    .locals 1

    .line 60
    new-instance v0, Ldef/zy;

    invoke-direct {v0, p0, p1, p2}, Ldef/zy;-><init>([BII)V

    return-object v0
.end method

.method public static eO(I)I
    .locals 1

    ushr-int/lit8 v0, p0, 0x1

    and-int/lit8 p0, p0, 0x1

    neg-int p0, p0

    xor-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public IR()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-virtual {p0}, Ldef/zy;->Jm()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 72
    iput v0, p0, Ldef/zy;->aZh:I

    return v0

    .line 76
    :cond_0
    invoke-virtual {p0}, Ldef/zy;->Jf()I

    move-result v0

    iput v0, p0, Ldef/zy;->aZh:I

    .line 77
    iget v0, p0, Ldef/zy;->aZh:I

    if-eqz v0, :cond_1

    .line 81
    iget v0, p0, Ldef/zy;->aZh:I

    return v0

    .line 79
    :cond_1
    invoke-static {}, Ldef/aaf;->invalidTag()Ldef/aaf;

    move-result-object v0

    throw v0
.end method

.method public IS()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    :cond_0
    invoke-virtual {p0}, Ldef/zy;->IR()I

    move-result v0

    if-eqz v0, :cond_1

    .line 139
    invoke-virtual {p0, v0}, Ldef/zy;->eN(I)Z

    move-result v0

    if-nez v0, :cond_0

    :cond_1
    return-void
.end method

.method public IT()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 159
    invoke-virtual {p0}, Ldef/zy;->Jg()J

    move-result-wide v0

    return-wide v0
.end method

.method public IU()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    invoke-virtual {p0}, Ldef/zy;->Jg()J

    move-result-wide v0

    return-wide v0
.end method

.method public IV()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    invoke-virtual {p0}, Ldef/zy;->Jf()I

    move-result v0

    return v0
.end method

.method public IW()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 174
    invoke-virtual {p0}, Ldef/zy;->Ji()J

    move-result-wide v0

    return-wide v0
.end method

.method public IX()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 179
    invoke-virtual {p0}, Ldef/zy;->Jh()I

    move-result v0

    return v0
.end method

.method public IY()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 184
    invoke-virtual {p0}, Ldef/zy;->Jf()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public IZ()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 249
    invoke-virtual {p0}, Ldef/zy;->Jf()I

    move-result v0

    return v0
.end method

.method public Ja()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 257
    invoke-virtual {p0}, Ldef/zy;->Jf()I

    move-result v0

    return v0
.end method

.method public Jb()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 262
    invoke-virtual {p0}, Ldef/zy;->Jh()I

    move-result v0

    return v0
.end method

.method public Jc()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 267
    invoke-virtual {p0}, Ldef/zy;->Ji()J

    move-result-wide v0

    return-wide v0
.end method

.method public Jd()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 272
    invoke-virtual {p0}, Ldef/zy;->Jf()I

    move-result v0

    invoke-static {v0}, Ldef/zy;->eO(I)I

    move-result v0

    return v0
.end method

.method public Je()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 277
    invoke-virtual {p0}, Ldef/zy;->Jg()J

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/zy;->aS(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public Jf()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 287
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v0

    if-ltz v0, :cond_0

    return v0

    :cond_0
    and-int/lit8 v0, v0, 0x7f

    .line 292
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v1

    if-ltz v1, :cond_1

    shl-int/lit8 v1, v1, 0x7

    or-int/2addr v0, v1

    goto :goto_1

    :cond_1
    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0x7

    or-int/2addr v0, v1

    .line 296
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v1

    if-ltz v1, :cond_2

    shl-int/lit8 v1, v1, 0xe

    or-int/2addr v0, v1

    goto :goto_1

    :cond_2
    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0xe

    or-int/2addr v0, v1

    .line 300
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v1

    if-ltz v1, :cond_3

    shl-int/lit8 v1, v1, 0x15

    or-int/2addr v0, v1

    goto :goto_1

    :cond_3
    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0x15

    or-int/2addr v0, v1

    .line 304
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v1

    shl-int/lit8 v2, v1, 0x1c

    or-int/2addr v0, v2

    if-gez v1, :cond_6

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x5

    if-ge v1, v2, :cond_5

    .line 308
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v2

    if-ltz v2, :cond_4

    return v0

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 312
    :cond_5
    invoke-static {}, Ldef/aaf;->malformedVarint()Ldef/aaf;

    move-result-object v0

    throw v0

    :cond_6
    :goto_1
    return v0
.end method

.method public Jg()J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    :goto_0
    const/16 v3, 0x40

    if-ge v0, v3, :cond_1

    .line 325
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v3

    and-int/lit8 v4, v3, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v0

    or-long/2addr v1, v4

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_0

    return-wide v1

    :cond_0
    add-int/lit8 v0, v0, 0x7

    goto :goto_0

    .line 332
    :cond_1
    invoke-static {}, Ldef/aaf;->malformedVarint()Ldef/aaf;

    move-result-object v0

    throw v0
.end method

.method public Jh()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v0

    .line 338
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v1

    .line 339
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v2

    .line 340
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v3

    and-int/lit16 v0, v0, 0xff

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    and-int/lit16 v1, v2, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    and-int/lit16 v1, v3, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    return v0
.end method

.method public Ji()J
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 349
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v0

    .line 350
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v1

    .line 351
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v2

    .line 352
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v3

    .line 353
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v4

    .line 354
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v5

    .line 355
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v6

    .line 356
    invoke-virtual {p0}, Ldef/zy;->Jn()B

    move-result v7

    int-to-long v8, v0

    const-wide/16 v10, 0xff

    and-long/2addr v8, v10

    int-to-long v0, v1

    and-long/2addr v0, v10

    const/16 v12, 0x8

    shl-long/2addr v0, v12

    or-long/2addr v0, v8

    int-to-long v8, v2

    and-long/2addr v8, v10

    const/16 v2, 0x10

    shl-long/2addr v8, v2

    or-long/2addr v0, v8

    int-to-long v2, v3

    and-long/2addr v2, v10

    const/16 v8, 0x18

    shl-long/2addr v2, v8

    or-long/2addr v0, v2

    int-to-long v2, v4

    and-long/2addr v2, v10

    const/16 v4, 0x20

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    int-to-long v2, v5

    and-long/2addr v2, v10

    const/16 v4, 0x28

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    int-to-long v2, v6

    and-long/2addr v2, v10

    const/16 v4, 0x30

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    int-to-long v2, v7

    and-long/2addr v2, v10

    const/16 v4, 0x38

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method public Jj()V
    .locals 0

    return-void
.end method

.method public Jl()I
    .locals 2

    .line 521
    iget v0, p0, Ldef/zy;->aZi:I

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_0

    const/4 v0, -0x1

    return v0

    .line 525
    :cond_0
    iget v0, p0, Ldef/zy;->aZg:I

    .line 526
    iget v1, p0, Ldef/zy;->aZi:I

    sub-int/2addr v1, v0

    return v1
.end method

.method public Jm()Z
    .locals 2

    .line 535
    iget v0, p0, Ldef/zy;->aZg:I

    iget v1, p0, Ldef/zy;->bufferSize:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public Jn()B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 583
    iget v0, p0, Ldef/zy;->aZg:I

    iget v1, p0, Ldef/zy;->bufferSize:I

    if-eq v0, v1, :cond_0

    .line 586
    iget-object v0, p0, Ldef/zy;->buffer:[B

    iget v1, p0, Ldef/zy;->aZg:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ldef/zy;->aZg:I

    aget-byte v0, v0, v1

    return v0

    .line 584
    :cond_0
    invoke-static {}, Ldef/aaf;->truncatedMessage()Ldef/aaf;

    move-result-object v0

    throw v0
.end method

.method public a(Ldef/aah;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 217
    invoke-virtual {p0}, Ldef/zy;->Jf()I

    move-result v0

    .line 218
    iget v1, p0, Ldef/zy;->aZj:I

    iget v2, p0, Ldef/zy;->aZk:I

    if-ge v1, v2, :cond_0

    .line 221
    invoke-virtual {p0, v0}, Ldef/zy;->eR(I)I

    move-result v0

    .line 222
    iget v1, p0, Ldef/zy;->aZj:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ldef/zy;->aZj:I

    .line 223
    invoke-virtual {p1, p0}, Ldef/aah;->c(Ldef/zy;)Ldef/aah;

    const/4 p1, 0x0

    .line 224
    invoke-virtual {p0, p1}, Ldef/zy;->eM(I)V

    .line 225
    iget p1, p0, Ldef/zy;->aZj:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Ldef/zy;->aZj:I

    .line 226
    invoke-virtual {p0, v0}, Ldef/zy;->eS(I)V

    return-void

    .line 219
    :cond_0
    invoke-static {}, Ldef/aaf;->recursionLimitExceeded()Ldef/aaf;

    move-result-object p1

    throw p1
.end method

.method public a(Ldef/aah;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    iget v0, p0, Ldef/zy;->aZj:I

    iget v1, p0, Ldef/zy;->aZk:I

    if-ge v0, v1, :cond_0

    .line 208
    iget v0, p0, Ldef/zy;->aZj:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/zy;->aZj:I

    .line 209
    invoke-virtual {p1, p0}, Ldef/aah;->c(Ldef/zy;)Ldef/aah;

    const/4 p1, 0x4

    .line 211
    invoke-static {p2, p1}, Ldef/aak;->aQ(II)I

    move-result p1

    .line 210
    invoke-virtual {p0, p1}, Ldef/zy;->eM(I)V

    .line 212
    iget p1, p0, Ldef/zy;->aZj:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Ldef/zy;->aZj:I

    return-void

    .line 206
    :cond_0
    invoke-static {}, Ldef/aaf;->recursionLimitExceeded()Ldef/aaf;

    move-result-object p1

    throw p1
.end method

.method public aC(II)[B
    .locals 3

    if-nez p2, :cond_0

    .line 554
    sget-object p1, Ldef/aak;->bah:[B

    return-object p1

    .line 556
    :cond_0
    new-array v0, p2, [B

    .line 557
    iget v1, p0, Ldef/zy;->aZe:I

    add-int/2addr v1, p1

    .line 558
    iget-object p1, p0, Ldef/zy;->buffer:[B

    const/4 v2, 0x0

    invoke-static {p1, v1, v0, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method public eM(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/aaf;
        }
    .end annotation

    .line 94
    iget v0, p0, Ldef/zy;->aZh:I

    if-ne v0, p1, :cond_0

    return-void

    .line 95
    :cond_0
    invoke-static {}, Ldef/aaf;->invalidEndTag()Ldef/aaf;

    move-result-object p1

    throw p1
.end method

.method public eN(I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-static {p1}, Ldef/aak;->fu(I)I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    .line 128
    invoke-static {}, Ldef/aaf;->invalidWireType()Ldef/aaf;

    move-result-object p1

    throw p1

    .line 125
    :pswitch_0
    invoke-virtual {p0}, Ldef/zy;->Jh()I

    return v1

    :pswitch_1
    const/4 p1, 0x0

    return p1

    .line 117
    :pswitch_2
    invoke-virtual {p0}, Ldef/zy;->IS()V

    .line 119
    invoke-static {p1}, Ldef/aak;->fv(I)I

    move-result p1

    const/4 v0, 0x4

    invoke-static {p1, v0}, Ldef/aak;->aQ(II)I

    move-result p1

    .line 118
    invoke-virtual {p0, p1}, Ldef/zy;->eM(I)V

    return v1

    .line 114
    :pswitch_3
    invoke-virtual {p0}, Ldef/zy;->Jf()I

    move-result p1

    invoke-virtual {p0, p1}, Ldef/zy;->eV(I)V

    return v1

    .line 111
    :pswitch_4
    invoke-virtual {p0}, Ldef/zy;->Ji()J

    return v1

    .line 108
    :pswitch_5
    invoke-virtual {p0}, Ldef/zy;->IV()I

    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public eP(I)I
    .locals 3

    if-ltz p1, :cond_0

    .line 436
    iget v0, p0, Ldef/zy;->aZk:I

    .line 437
    iput p1, p0, Ldef/zy;->aZk:I

    return v0

    .line 433
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Recursion limit cannot be negative: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public eQ(I)I
    .locals 3

    if-ltz p1, :cond_0

    .line 461
    iget v0, p0, Ldef/zy;->aZl:I

    .line 462
    iput p1, p0, Ldef/zy;->aZl:I

    return v0

    .line 458
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Size limit cannot be negative: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public eR(I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/aaf;
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 482
    iget v0, p0, Ldef/zy;->aZg:I

    add-int/2addr p1, v0

    .line 483
    iget v0, p0, Ldef/zy;->aZi:I

    if-gt p1, v0, :cond_0

    .line 487
    iput p1, p0, Ldef/zy;->aZi:I

    .line 489
    invoke-direct {p0}, Ldef/zy;->Jk()V

    return v0

    .line 485
    :cond_0
    invoke-static {}, Ldef/aaf;->truncatedMessage()Ldef/aaf;

    move-result-object p1

    throw p1

    .line 480
    :cond_1
    invoke-static {}, Ldef/aaf;->negativeSize()Ldef/aaf;

    move-result-object p1

    throw p1
.end method

.method public eS(I)V
    .locals 0

    .line 512
    iput p1, p0, Ldef/zy;->aZi:I

    .line 513
    invoke-direct {p0}, Ldef/zy;->Jk()V

    return-void
.end method

.method public eT(I)V
    .locals 3

    .line 566
    iget v0, p0, Ldef/zy;->aZg:I

    iget v1, p0, Ldef/zy;->aZe:I

    sub-int/2addr v0, v1

    if-gt p1, v0, :cond_1

    if-ltz p1, :cond_0

    .line 573
    iget v0, p0, Ldef/zy;->aZe:I

    add-int/2addr v0, p1

    iput v0, p0, Ldef/zy;->aZg:I

    return-void

    .line 571
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad position "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 567
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Position "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is beyond current "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Ldef/zy;->aZg:I

    iget v2, p0, Ldef/zy;->aZe:I

    sub-int/2addr p1, v2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public eU(I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_2

    .line 600
    iget v0, p0, Ldef/zy;->aZg:I

    add-int/2addr v0, p1

    iget v1, p0, Ldef/zy;->aZi:I

    if-gt v0, v1, :cond_1

    .line 607
    iget v0, p0, Ldef/zy;->bufferSize:I

    iget v1, p0, Ldef/zy;->aZg:I

    sub-int/2addr v0, v1

    if-gt p1, v0, :cond_0

    .line 609
    new-array v0, p1, [B

    .line 610
    iget-object v1, p0, Ldef/zy;->buffer:[B

    iget v2, p0, Ldef/zy;->aZg:I

    const/4 v3, 0x0

    invoke-static {v1, v2, v0, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 611
    iget v1, p0, Ldef/zy;->aZg:I

    add-int/2addr v1, p1

    iput v1, p0, Ldef/zy;->aZg:I

    return-object v0

    .line 614
    :cond_0
    invoke-static {}, Ldef/aaf;->truncatedMessage()Ldef/aaf;

    move-result-object p1

    throw p1

    .line 602
    :cond_1
    iget p1, p0, Ldef/zy;->aZi:I

    iget v0, p0, Ldef/zy;->aZg:I

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Ldef/zy;->eV(I)V

    .line 604
    invoke-static {}, Ldef/aaf;->truncatedMessage()Ldef/aaf;

    move-result-object p1

    throw p1

    .line 597
    :cond_2
    invoke-static {}, Ldef/aaf;->negativeSize()Ldef/aaf;

    move-result-object p1

    throw p1
.end method

.method public eV(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_2

    .line 629
    iget v0, p0, Ldef/zy;->aZg:I

    add-int/2addr v0, p1

    iget v1, p0, Ldef/zy;->aZi:I

    if-gt v0, v1, :cond_1

    .line 636
    iget v0, p0, Ldef/zy;->bufferSize:I

    iget v1, p0, Ldef/zy;->aZg:I

    sub-int/2addr v0, v1

    if-gt p1, v0, :cond_0

    .line 638
    iget v0, p0, Ldef/zy;->aZg:I

    add-int/2addr v0, p1

    iput v0, p0, Ldef/zy;->aZg:I

    return-void

    .line 640
    :cond_0
    invoke-static {}, Ldef/aaf;->truncatedMessage()Ldef/aaf;

    move-result-object p1

    throw p1

    .line 631
    :cond_1
    iget p1, p0, Ldef/zy;->aZi:I

    iget v0, p0, Ldef/zy;->aZg:I

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Ldef/zy;->eV(I)V

    .line 633
    invoke-static {}, Ldef/aaf;->truncatedMessage()Ldef/aaf;

    move-result-object p1

    throw p1

    .line 626
    :cond_2
    invoke-static {}, Ldef/aaf;->negativeSize()Ldef/aaf;

    move-result-object p1

    throw p1
.end method

.method eW(I)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    packed-switch p1, :pswitch_data_0

    .line 680
    :pswitch_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 678
    :pswitch_1
    invoke-virtual {p0}, Ldef/zy;->Je()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    .line 676
    :pswitch_2
    invoke-virtual {p0}, Ldef/zy;->Jd()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 674
    :pswitch_3
    invoke-virtual {p0}, Ldef/zy;->Jc()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    .line 672
    :pswitch_4
    invoke-virtual {p0}, Ldef/zy;->Jb()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 670
    :pswitch_5
    invoke-virtual {p0}, Ldef/zy;->Ja()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 668
    :pswitch_6
    invoke-virtual {p0}, Ldef/zy;->IZ()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 666
    :pswitch_7
    invoke-virtual {p0}, Ldef/zy;->readBytes()[B

    move-result-object p1

    return-object p1

    .line 664
    :pswitch_8
    invoke-virtual {p0}, Ldef/zy;->readString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 662
    :pswitch_9
    invoke-virtual {p0}, Ldef/zy;->IY()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 660
    :pswitch_a
    invoke-virtual {p0}, Ldef/zy;->IX()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 658
    :pswitch_b
    invoke-virtual {p0}, Ldef/zy;->IW()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    .line 656
    :pswitch_c
    invoke-virtual {p0}, Ldef/zy;->IV()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 654
    :pswitch_d
    invoke-virtual {p0}, Ldef/zy;->IT()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    .line 652
    :pswitch_e
    invoke-virtual {p0}, Ldef/zy;->IU()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    .line 650
    :pswitch_f
    invoke-virtual {p0}, Ldef/zy;->readFloat()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1

    .line 648
    :pswitch_10
    invoke-virtual {p0}, Ldef/zy;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public getPosition()I
    .locals 2

    .line 542
    iget v0, p0, Ldef/zy;->aZg:I

    iget v1, p0, Ldef/zy;->aZe:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public readBytes()[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    invoke-virtual {p0}, Ldef/zy;->Jf()I

    move-result v0

    .line 232
    iget v1, p0, Ldef/zy;->bufferSize:I

    iget v2, p0, Ldef/zy;->aZg:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_0

    if-lez v0, :cond_0

    .line 235
    new-array v1, v0, [B

    .line 236
    iget-object v2, p0, Ldef/zy;->buffer:[B

    iget v3, p0, Ldef/zy;->aZg:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 237
    iget v2, p0, Ldef/zy;->aZg:I

    add-int/2addr v2, v0

    iput v2, p0, Ldef/zy;->aZg:I

    return-object v1

    :cond_0
    if-nez v0, :cond_1

    .line 240
    sget-object v0, Ldef/aak;->bah:[B

    return-object v0

    .line 243
    :cond_1
    invoke-virtual {p0, v0}, Ldef/zy;->eU(I)[B

    move-result-object v0

    return-object v0
.end method

.method public readDouble()D
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 149
    invoke-virtual {p0}, Ldef/zy;->Ji()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public readFloat()F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 154
    invoke-virtual {p0}, Ldef/zy;->Jh()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public readString()Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    invoke-virtual {p0}, Ldef/zy;->Jf()I

    move-result v0

    .line 190
    iget v1, p0, Ldef/zy;->bufferSize:I

    iget v2, p0, Ldef/zy;->aZg:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_0

    if-lez v0, :cond_0

    .line 193
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Ldef/zy;->buffer:[B

    iget v3, p0, Ldef/zy;->aZg:I

    sget-object v4, Ldef/aae;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 194
    iget v2, p0, Ldef/zy;->aZg:I

    add-int/2addr v2, v0

    iput v2, p0, Ldef/zy;->aZg:I

    return-object v1

    .line 198
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-virtual {p0, v0}, Ldef/zy;->eU(I)[B

    move-result-object v0

    sget-object v2, Ldef/aae;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v1
.end method
