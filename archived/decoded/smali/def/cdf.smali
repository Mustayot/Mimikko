.class public final Ldef/cdf;
.super Ljava/lang/Object;
.source "Buffer.java"

# interfaces
.implements Ldef/cdg;
.implements Ldef/cdh;
.implements Ljava/lang/Cloneable;
.implements Ljava/nio/channels/ByteChannel;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/cdf$a;
    }
.end annotation


# static fields
.field private static final dYs:[B

.field static final dYt:I = 0xfffd


# instance fields
.field dYu:Ldef/cdx;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field size:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    .line 55
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Ldef/cdf;->dYs:[B

    return-void

    :array_0
    .array-data 1
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x61t
        0x62t
        0x63t
        0x64t
        0x65t
        0x66t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Ljava/lang/String;Ldef/cdi;)Ldef/cdi;
    .locals 4

    .line 1652
    :try_start_0
    invoke-static {p1}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v0

    .line 1653
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {p2}, Ldef/cdi;->toByteArray()[B

    move-result-object p2

    invoke-direct {v1, p2, p1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v0, v1}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 1654
    iget-object p1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-eqz p1, :cond_0

    .line 1655
    iget-object p1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object p1, p1, Ldef/cdx;->data:[B

    iget-object p2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget p2, p2, Ldef/cdx;->pos:I

    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget v1, v1, Ldef/cdx;->limit:I

    iget-object v2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget v2, v2, Ldef/cdx;->pos:I

    sub-int/2addr v1, v2

    invoke-virtual {v0, p1, p2, v1}, Ljavax/crypto/Mac;->update([BII)V

    .line 1656
    iget-object p1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    :goto_0
    iget-object p1, p1, Ldef/cdx;->dZd:Ldef/cdx;

    iget-object p2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-eq p1, p2, :cond_0

    .line 1657
    iget-object p2, p1, Ldef/cdx;->data:[B

    iget v1, p1, Ldef/cdx;->pos:I

    iget v2, p1, Ldef/cdx;->limit:I

    iget v3, p1, Ldef/cdx;->pos:I

    sub-int/2addr v2, v3

    invoke-virtual {v0, p2, v1, v2}, Ljavax/crypto/Mac;->update([BII)V

    goto :goto_0

    .line 1660
    :cond_0
    invoke-virtual {v0}, Ljavax/crypto/Mac;->doFinal()[B

    move-result-object p1

    invoke-static {p1}, Ldef/cdi;->of([B)Ldef/cdi;

    move-result-object p1
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 1664
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 1662
    :catch_1
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1
.end method

.method private a(Ljava/io/InputStream;JZ)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_4

    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-gtz v2, :cond_1

    if-eqz p4, :cond_0

    goto :goto_1

    :cond_0
    return-void

    :cond_1
    :goto_1
    const/4 v0, 0x1

    .line 248
    invoke-virtual {p0, v0}, Ldef/cdf;->sw(I)Ldef/cdx;

    move-result-object v0

    .line 249
    iget v1, v0, Ldef/cdx;->limit:I

    rsub-int v1, v1, 0x2000

    int-to-long v1, v1

    invoke-static {p2, p3, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 250
    iget-object v2, v0, Ldef/cdx;->data:[B

    iget v3, v0, Ldef/cdx;->limit:I

    invoke-virtual {p1, v2, v3, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_3

    if-eqz p4, :cond_2

    return-void

    .line 253
    :cond_2
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    .line 255
    :cond_3
    iget v2, v0, Ldef/cdx;->limit:I

    add-int/2addr v2, v1

    iput v2, v0, Ldef/cdx;->limit:I

    .line 256
    iget-wide v2, p0, Ldef/cdf;->size:J

    int-to-long v0, v1

    add-long/2addr v2, v0

    iput-wide v2, p0, Ldef/cdf;->size:J

    sub-long/2addr p2, v0

    goto :goto_0

    .line 246
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "in == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a(Ldef/cdx;ILdef/cdi;II)Z
    .locals 5

    .line 1553
    iget v0, p1, Ldef/cdx;->limit:I

    .line 1554
    iget-object v1, p1, Ldef/cdx;->data:[B

    :goto_0
    if-ge p4, p5, :cond_2

    if-ne p2, v0, :cond_0

    .line 1558
    iget-object p1, p1, Ldef/cdx;->dZd:Ldef/cdx;

    .line 1559
    iget-object p2, p1, Ldef/cdx;->data:[B

    .line 1560
    iget v0, p1, Ldef/cdx;->pos:I

    .line 1561
    iget v1, p1, Ldef/cdx;->limit:I

    move v4, v1

    move-object v1, p2

    move p2, v0

    move v0, v4

    .line 1564
    :cond_0
    aget-byte v2, v1, p2

    invoke-virtual {p3, p4}, Ldef/cdi;->getByte(I)B

    move-result v3

    if-eq v2, v3, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    add-int/lit8 p2, p2, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method private oV(Ljava/lang/String;)Ldef/cdi;
    .locals 5

    .line 1622
    :try_start_0
    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    .line 1623
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-eqz v0, :cond_0

    .line 1624
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object v0, v0, Ldef/cdx;->data:[B

    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget v1, v1, Ldef/cdx;->pos:I

    iget-object v2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget v2, v2, Ldef/cdx;->limit:I

    iget-object v3, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget v3, v3, Ldef/cdx;->pos:I

    sub-int/2addr v2, v3

    invoke-virtual {p1, v0, v1, v2}, Ljava/security/MessageDigest;->update([BII)V

    .line 1625
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    :goto_0
    iget-object v0, v0, Ldef/cdx;->dZd:Ldef/cdx;

    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-eq v0, v1, :cond_0

    .line 1626
    iget-object v1, v0, Ldef/cdx;->data:[B

    iget v2, v0, Ldef/cdx;->pos:I

    iget v3, v0, Ldef/cdx;->limit:I

    iget v4, v0, Ldef/cdx;->pos:I

    sub-int/2addr v3, v4

    invoke-virtual {p1, v1, v2, v3}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_0

    .line 1629
    :cond_0
    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    invoke-static {p1}, Ldef/cdi;->of([B)Ldef/cdi;

    move-result-object p1
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 1631
    :catch_0
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1
.end method


# virtual methods
.method public J(Ljava/io/InputStream;)Ldef/cdf;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide v0, 0x7fffffffffffffffL

    const/4 v2, 0x1

    .line 234
    invoke-direct {p0, p1, v0, v1, v2}, Ldef/cdf;->a(Ljava/io/InputStream;JZ)V

    return-object p0
.end method

.method public a(Ldef/cdt;)I
    .locals 10

    .line 548
    iget-object v6, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-nez v6, :cond_0

    .line 549
    sget-object v0, Ldef/cdi;->EMPTY:Ldef/cdi;

    invoke-virtual {p1, v0}, Ldef/cdt;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 551
    :cond_0
    iget-object p1, p1, Ldef/cdt;->dYR:[Ldef/cdi;

    const/4 v0, 0x0

    .line 552
    array-length v7, p1

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v7, :cond_2

    .line 553
    aget-object v9, p1, v8

    .line 554
    iget-wide v0, p0, Ldef/cdf;->size:J

    invoke-virtual {v9}, Ldef/cdi;->size()I

    move-result v2

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    iget v2, v6, Ldef/cdx;->pos:I

    const/4 v4, 0x0

    invoke-virtual {v9}, Ldef/cdi;->size()I

    move-result v5

    move-object v0, p0

    move-object v1, v6

    move-object v3, v9

    invoke-direct/range {v0 .. v5}, Ldef/cdf;->a(Ldef/cdx;ILdef/cdi;II)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 556
    :try_start_0
    invoke-virtual {v9}, Ldef/cdi;->size()I

    move-result p1

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Ldef/cdf;->dI(J)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    return v8

    :catch_0
    move-exception p1

    .line 559
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    return p1
.end method

.method public a(BJJ)J
    .locals 10

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_8

    cmp-long v2, p4, p2

    if-ltz v2, :cond_8

    .line 1340
    iget-wide v2, p0, Ldef/cdf;->size:J

    cmp-long v4, p4, v2

    if-lez v4, :cond_0

    iget-wide p4, p0, Ldef/cdf;->size:J

    :cond_0
    const-wide/16 v2, -0x1

    cmp-long v4, p2, p4

    if-nez v4, :cond_1

    return-wide v2

    .line 1349
    :cond_1
    iget-object v4, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-nez v4, :cond_2

    return-wide v2

    .line 1353
    :cond_2
    iget-wide v5, p0, Ldef/cdf;->size:J

    sub-long/2addr v5, p2

    cmp-long v7, v5, p2

    if-gez v7, :cond_3

    .line 1355
    iget-wide v0, p0, Ldef/cdf;->size:J

    :goto_0
    cmp-long v5, v0, p2

    if-lez v5, :cond_4

    .line 1357
    iget-object v4, v4, Ldef/cdx;->dZe:Ldef/cdx;

    .line 1358
    iget v5, v4, Ldef/cdx;->limit:I

    iget v6, v4, Ldef/cdx;->pos:I

    sub-int/2addr v5, v6

    int-to-long v5, v5

    sub-long/2addr v0, v5

    goto :goto_0

    .line 1363
    :cond_3
    :goto_1
    iget v5, v4, Ldef/cdx;->limit:I

    iget v6, v4, Ldef/cdx;->pos:I

    sub-int/2addr v5, v6

    int-to-long v5, v5

    add-long/2addr v5, v0

    cmp-long v7, v5, p2

    if-gez v7, :cond_4

    .line 1364
    iget-object v4, v4, Ldef/cdx;->dZd:Ldef/cdx;

    move-wide v0, v5

    goto :goto_1

    :cond_4
    :goto_2
    cmp-long v5, v0, p4

    if-gez v5, :cond_7

    .line 1372
    iget-object v5, v4, Ldef/cdx;->data:[B

    .line 1373
    iget v6, v4, Ldef/cdx;->limit:I

    int-to-long v6, v6

    iget v8, v4, Ldef/cdx;->pos:I

    int-to-long v8, v8

    add-long/2addr v8, p4

    sub-long/2addr v8, v0

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    .line 1374
    iget v7, v4, Ldef/cdx;->pos:I

    int-to-long v7, v7

    add-long/2addr v7, p2

    sub-long/2addr v7, v0

    long-to-int p2, v7

    :goto_3
    if-ge p2, v6, :cond_6

    .line 1376
    aget-byte p3, v5, p2

    if-ne p3, p1, :cond_5

    .line 1377
    iget p1, v4, Ldef/cdx;->pos:I

    sub-int/2addr p2, p1

    int-to-long p1, p2

    add-long/2addr p1, v0

    return-wide p1

    :cond_5
    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    .line 1382
    :cond_6
    iget p2, v4, Ldef/cdx;->limit:I

    iget p3, v4, Ldef/cdx;->pos:I

    sub-int/2addr p2, p3

    int-to-long p2, p2

    add-long/2addr p2, v0

    .line 1384
    iget-object v4, v4, Ldef/cdx;->dZd:Ldef/cdx;

    move-wide v0, p2

    goto :goto_2

    :cond_7
    return-wide v2

    .line 1336
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    iget-wide v2, p0, Ldef/cdf;->size:J

    .line 1337
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const/4 p3, 0x1

    aput-object p2, v0, p3

    const/4 p2, 0x2

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    aput-object p3, v0, p2

    const-string p2, "size=%s fromIndex=%s toIndex=%s"

    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ldef/cdi;J)J
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v6, p0

    .line 1395
    invoke-virtual/range {p1 .. p1}, Ldef/cdi;->size()I

    move-result v2

    if-eqz v2, :cond_8

    const-wide/16 v2, 0x0

    cmp-long v4, p2, v2

    if-ltz v4, :cond_7

    .line 1404
    iget-object v4, v6, Ldef/cdf;->dYu:Ldef/cdx;

    const-wide/16 v7, -0x1

    if-nez v4, :cond_0

    return-wide v7

    .line 1408
    :cond_0
    iget-wide v9, v6, Ldef/cdf;->size:J

    sub-long v9, v9, p2

    cmp-long v5, v9, p2

    if-gez v5, :cond_1

    .line 1410
    iget-wide v2, v6, Ldef/cdf;->size:J

    :goto_0
    cmp-long v5, v2, p2

    if-lez v5, :cond_2

    .line 1412
    iget-object v4, v4, Ldef/cdx;->dZe:Ldef/cdx;

    .line 1413
    iget v5, v4, Ldef/cdx;->limit:I

    iget v9, v4, Ldef/cdx;->pos:I

    sub-int/2addr v5, v9

    int-to-long v9, v5

    sub-long/2addr v2, v9

    goto :goto_0

    .line 1418
    :cond_1
    :goto_1
    iget v5, v4, Ldef/cdx;->limit:I

    iget v9, v4, Ldef/cdx;->pos:I

    sub-int/2addr v5, v9

    int-to-long v9, v5

    add-long/2addr v9, v2

    cmp-long v5, v9, p2

    if-gez v5, :cond_2

    .line 1419
    iget-object v4, v4, Ldef/cdx;->dZd:Ldef/cdx;

    move-wide v2, v9

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    move-object/from16 v9, p1

    .line 1427
    invoke-virtual {v9, v5}, Ldef/cdi;->getByte(I)B

    move-result v10

    .line 1428
    invoke-virtual/range {p1 .. p1}, Ldef/cdi;->size()I

    move-result v11

    .line 1429
    iget-wide v12, v6, Ldef/cdf;->size:J

    int-to-long v14, v11

    sub-long/2addr v12, v14

    const-wide/16 v14, 0x1

    add-long/2addr v12, v14

    move-wide/from16 v0, p2

    move-wide v14, v2

    move-object v5, v4

    :goto_2
    cmp-long v2, v14, v12

    if-gez v2, :cond_6

    .line 1432
    iget-object v4, v5, Ldef/cdx;->data:[B

    .line 1433
    iget v2, v5, Ldef/cdx;->limit:I

    int-to-long v2, v2

    iget v7, v5, Ldef/cdx;->pos:I

    int-to-long v7, v7

    add-long/2addr v7, v12

    sub-long/2addr v7, v14

    invoke-static {v2, v3, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v7, v2

    .line 1434
    iget v2, v5, Ldef/cdx;->pos:I

    int-to-long v2, v2

    add-long/2addr v2, v0

    sub-long/2addr v2, v14

    long-to-int v0, v2

    move v8, v0

    :goto_3
    if-ge v8, v7, :cond_5

    .line 1435
    aget-byte v0, v4, v8

    if-ne v0, v10, :cond_3

    add-int/lit8 v2, v8, 0x1

    const/16 v16, 0x1

    move-object/from16 v0, p0

    move-object v1, v5

    move-object/from16 v3, p1

    move-object/from16 v17, v4

    move/from16 v4, v16

    move-object v6, v5

    move v5, v11

    invoke-direct/range {v0 .. v5}, Ldef/cdf;->a(Ldef/cdx;ILdef/cdi;II)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1436
    iget v0, v6, Ldef/cdx;->pos:I

    sub-int/2addr v8, v0

    int-to-long v0, v8

    add-long/2addr v0, v14

    return-wide v0

    :cond_3
    move-object/from16 v17, v4

    move-object v6, v5

    :cond_4
    add-int/lit8 v8, v8, 0x1

    move-object v5, v6

    move-object/from16 v4, v17

    move-object/from16 v6, p0

    goto :goto_3

    :cond_5
    move-object v6, v5

    .line 1441
    iget v0, v6, Ldef/cdx;->limit:I

    iget v1, v6, Ldef/cdx;->pos:I

    sub-int/2addr v0, v1

    int-to-long v0, v0

    add-long/2addr v0, v14

    .line 1443
    iget-object v5, v6, Ldef/cdx;->dZd:Ldef/cdx;

    move-wide v14, v0

    move-object/from16 v6, p0

    const-wide/16 v7, -0x1

    goto :goto_2

    :cond_6
    move-wide v0, v7

    return-wide v0

    .line 1396
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "fromIndex < 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1395
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "bytes is empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public a(Ldef/cea;)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 593
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 595
    invoke-interface {p1, p0, v0, v1}, Ldef/cea;->write(Ldef/cdf;J)V

    :cond_0
    return-wide v0
.end method

.method public a(Ldef/ceb;)J
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_1

    const-wide/16 v0, 0x0

    :goto_0
    const-wide/16 v2, 0x2000

    .line 1053
    invoke-interface {p1, p0, v2, v3}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_0

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0

    .line 1051
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "source == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ldef/cdf$a;)Ldef/cdf$a;
    .locals 1

    .line 1757
    iget-object v0, p1, Ldef/cdf$a;->buffer:Ldef/cdf;

    if-nez v0, :cond_0

    .line 1761
    iput-object p0, p1, Ldef/cdf$a;->buffer:Ldef/cdf;

    const/4 v0, 0x0

    .line 1762
    iput-boolean v0, p1, Ldef/cdf$a;->dYw:Z

    return-object p1

    .line 1758
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "already attached to a buffer"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ldef/cdf;JJ)Ldef/cdf;
    .locals 6

    if-eqz p1, :cond_4

    .line 175
    iget-wide v0, p0, Ldef/cdf;->size:J

    move-wide v2, p2

    move-wide v4, p4

    invoke-static/range {v0 .. v5}, Ldef/cee;->checkOffsetAndCount(JJJ)V

    const-wide/16 v0, 0x0

    cmp-long v2, p4, v0

    if-nez v2, :cond_0

    return-object p0

    .line 178
    :cond_0
    iget-wide v2, p1, Ldef/cdf;->size:J

    add-long/2addr v2, p4

    iput-wide v2, p1, Ldef/cdf;->size:J

    .line 181
    iget-object v2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 182
    :goto_0
    iget v3, v2, Ldef/cdx;->limit:I

    iget v4, v2, Ldef/cdx;->pos:I

    sub-int/2addr v3, v4

    int-to-long v3, v3

    cmp-long v5, p2, v3

    if-ltz v5, :cond_1

    .line 183
    iget v3, v2, Ldef/cdx;->limit:I

    iget v4, v2, Ldef/cdx;->pos:I

    sub-int/2addr v3, v4

    int-to-long v3, v3

    sub-long/2addr p2, v3

    .line 182
    iget-object v2, v2, Ldef/cdx;->dZd:Ldef/cdx;

    goto :goto_0

    :cond_1
    :goto_1
    cmp-long v3, p4, v0

    if-lez v3, :cond_3

    .line 188
    invoke-virtual {v2}, Ldef/cdx;->aUF()Ldef/cdx;

    move-result-object v3

    .line 189
    iget v4, v3, Ldef/cdx;->pos:I

    int-to-long v4, v4

    add-long/2addr v4, p2

    long-to-int p2, v4

    iput p2, v3, Ldef/cdx;->pos:I

    .line 190
    iget p2, v3, Ldef/cdx;->pos:I

    long-to-int p3, p4

    add-int/2addr p2, p3

    iget p3, v3, Ldef/cdx;->limit:I

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, v3, Ldef/cdx;->limit:I

    .line 191
    iget-object p2, p1, Ldef/cdf;->dYu:Ldef/cdx;

    if-nez p2, :cond_2

    .line 192
    iput-object v3, v3, Ldef/cdx;->dZe:Ldef/cdx;

    iput-object v3, v3, Ldef/cdx;->dZd:Ldef/cdx;

    iput-object v3, p1, Ldef/cdf;->dYu:Ldef/cdx;

    goto :goto_2

    .line 194
    :cond_2
    iget-object p2, p1, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object p2, p2, Ldef/cdx;->dZe:Ldef/cdx;

    invoke-virtual {p2, v3}, Ldef/cdx;->a(Ldef/cdx;)Ldef/cdx;

    .line 196
    :goto_2
    iget p2, v3, Ldef/cdx;->limit:I

    iget p3, v3, Ldef/cdx;->pos:I

    sub-int/2addr p2, p3

    int-to-long p2, p2

    sub-long/2addr p4, p2

    .line 187
    iget-object v2, v2, Ldef/cdx;->dZd:Ldef/cdx;

    move-wide p2, v0

    goto :goto_1

    :cond_3
    return-object p0

    .line 174
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "out == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ldef/cdi;)Ldef/cdf;
    .locals 1

    if-eqz p1, :cond_0

    .line 866
    invoke-virtual {p1, p0}, Ldef/cdi;->write(Ldef/cdf;)V

    return-object p0

    .line 865
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "byteString == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ljava/io/OutputStream;)Ldef/cdf;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    iget-wide v4, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Ldef/cdf;->a(Ljava/io/OutputStream;JJ)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/io/OutputStream;JJ)Ldef/cdf;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 151
    iget-wide v0, p0, Ldef/cdf;->size:J

    move-wide v2, p2

    move-wide v4, p4

    invoke-static/range {v0 .. v5}, Ldef/cee;->checkOffsetAndCount(JJJ)V

    const-wide/16 v0, 0x0

    cmp-long v2, p4, v0

    if-nez v2, :cond_0

    return-object p0

    .line 155
    :cond_0
    iget-object v2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 156
    :goto_0
    iget v3, v2, Ldef/cdx;->limit:I

    iget v4, v2, Ldef/cdx;->pos:I

    sub-int/2addr v3, v4

    int-to-long v3, v3

    cmp-long v5, p2, v3

    if-ltz v5, :cond_1

    .line 157
    iget v3, v2, Ldef/cdx;->limit:I

    iget v4, v2, Ldef/cdx;->pos:I

    sub-int/2addr v3, v4

    int-to-long v3, v3

    sub-long/2addr p2, v3

    .line 156
    iget-object v2, v2, Ldef/cdx;->dZd:Ldef/cdx;

    goto :goto_0

    :cond_1
    :goto_1
    cmp-long v3, p4, v0

    if-lez v3, :cond_2

    .line 162
    iget v3, v2, Ldef/cdx;->pos:I

    int-to-long v3, v3

    add-long/2addr v3, p2

    long-to-int p2, v3

    .line 163
    iget p3, v2, Ldef/cdx;->limit:I

    sub-int/2addr p3, p2

    int-to-long v3, p3

    invoke-static {v3, v4, p4, p5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int p3, v3

    .line 164
    iget-object v3, v2, Ldef/cdx;->data:[B

    invoke-virtual {p1, v3, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    int-to-long p2, p3

    sub-long/2addr p4, p2

    .line 161
    iget-object v2, v2, Ldef/cdx;->dZd:Ldef/cdx;

    move-wide p2, v0

    goto :goto_1

    :cond_2
    return-object p0

    .line 150
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "out == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ljava/lang/String;IILjava/nio/charset/Charset;)Ldef/cdf;
    .locals 1

    if-eqz p1, :cond_5

    if-ltz p2, :cond_4

    if-lt p3, p2, :cond_3

    .line 997
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gt p3, v0, :cond_2

    if-eqz p4, :cond_1

    .line 1002
    sget-object v0, Ldef/cee;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p4, v0}, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2, p3}, Ldef/cdf;->y(Ljava/lang/String;II)Ldef/cdf;

    move-result-object p1

    return-object p1

    .line 1003
    :cond_0
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/4 p2, 0x0

    .line 1004
    array-length p3, p1

    invoke-virtual {p0, p1, p2, p3}, Ldef/cdf;->l([BII)Ldef/cdf;

    move-result-object p1

    return-object p1

    .line 1001
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "charset == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 998
    :cond_2
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "endIndex > string.length: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " > "

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 999
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 995
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "endIndex < beginIndex: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " < "

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 993
    :cond_4
    new-instance p1, Ljava/lang/IllegalAccessError;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "beginIndex < 0: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalAccessError;-><init>(Ljava/lang/String;)V

    throw p1

    .line 992
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "string == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ldef/ceb;J)Ldef/cdg;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_1

    .line 1061
    invoke-interface {p1, p0, p2, p3}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    sub-long/2addr p2, v0

    goto :goto_0

    .line 1062
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_1
    return-object p0
.end method

.method public a(JLjava/nio/charset/Charset;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    .line 621
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    move-wide v4, p1

    invoke-static/range {v0 .. v5}, Ldef/cee;->checkOffsetAndCount(JJJ)V

    if-eqz p3, :cond_4

    const-wide/32 v0, 0x7fffffff

    cmp-long v2, p1, v0

    if-gtz v2, :cond_3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    const-string p1, ""

    return-object p1

    .line 628
    :cond_0
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 629
    iget v1, v0, Ldef/cdx;->pos:I

    int-to-long v1, v1

    add-long/2addr v1, p1

    iget v3, v0, Ldef/cdx;->limit:I

    int-to-long v3, v3

    cmp-long v5, v1, v3

    if-lez v5, :cond_1

    .line 631
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ldef/cdf;->dH(J)[B

    move-result-object p1

    invoke-direct {v0, p1, p3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    .line 634
    :cond_1
    new-instance v1, Ljava/lang/String;

    iget-object v2, v0, Ldef/cdx;->data:[B

    iget v3, v0, Ldef/cdx;->pos:I

    long-to-int v4, p1

    invoke-direct {v1, v2, v3, v4, p3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 635
    iget p3, v0, Ldef/cdx;->pos:I

    int-to-long v2, p3

    add-long/2addr v2, p1

    long-to-int p3, v2

    iput p3, v0, Ldef/cdx;->pos:I

    .line 636
    iget-wide v2, p0, Ldef/cdf;->size:J

    sub-long/2addr v2, p1

    iput-wide v2, p0, Ldef/cdf;->size:J

    .line 638
    iget p1, v0, Ldef/cdx;->pos:I

    iget p2, v0, Ldef/cdx;->limit:I

    if-ne p1, p2, :cond_2

    .line 639
    invoke-virtual {v0}, Ldef/cdx;->aUH()Ldef/cdx;

    move-result-object p1

    iput-object p1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 640
    invoke-static {v0}, Ldef/cdy;->b(Ldef/cdx;)V

    :cond_2
    return-object v1

    .line 624
    :cond_3
    new-instance p3, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "byteCount > Integer.MAX_VALUE: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p3

    .line 622
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "charset == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ldef/cdf;J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    .line 585
    iget-wide v0, p0, Ldef/cdf;->size:J

    cmp-long v2, v0, p2

    if-ltz v2, :cond_0

    .line 589
    invoke-virtual {p1, p0, p2, p3}, Ldef/cdf;->write(Ldef/cdf;J)V

    return-void

    .line 586
    :cond_0
    iget-wide p2, p0, Ldef/cdf;->size:J

    invoke-virtual {p1, p0, p2, p3}, Ldef/cdf;->write(Ldef/cdf;J)V

    .line 587
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method public a(JLdef/cdi;)Z
    .locals 6

    .line 1527
    invoke-virtual {p3}, Ldef/cdi;->size()I

    move-result v5

    const/4 v4, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Ldef/cdf;->a(JLdef/cdi;II)Z

    move-result p1

    return p1
.end method

.method public a(JLdef/cdi;II)Z
    .locals 6

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-ltz v3, :cond_3

    if-ltz p4, :cond_3

    if-ltz p5, :cond_3

    .line 1532
    iget-wide v1, p0, Ldef/cdf;->size:J

    sub-long/2addr v1, p1

    int-to-long v3, p5

    cmp-long v5, v1, v3

    if-ltz v5, :cond_3

    .line 1536
    invoke-virtual {p3}, Ldef/cdi;->size()I

    move-result v1

    sub-int/2addr v1, p4

    if-ge v1, p5, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ge v1, p5, :cond_2

    int-to-long v2, v1

    add-long/2addr v2, p1

    .line 1540
    invoke-virtual {p0, v2, v3}, Ldef/cdf;->dC(J)B

    move-result v2

    add-int v3, p4, v1

    invoke-virtual {p3, v3}, Ldef/cdi;->getByte(I)B

    move-result v3

    if-eq v2, v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    return p1

    :cond_3
    :goto_1
    return v0
.end method

.method public aTW()Ldef/cdf;
    .locals 0

    return-object p0
.end method

.method public aTX()Ljava/io/OutputStream;
    .locals 1

    .line 75
    new-instance v0, Ldef/cdf$1;

    invoke-direct {v0, p0}, Ldef/cdf$1;-><init>(Ldef/cdf;)V

    return-object v0
.end method

.method public aTY()Ldef/cdf;
    .locals 0

    return-object p0
.end method

.method public aTZ()Ldef/cdg;
    .locals 0

    return-object p0
.end method

.method public aUa()Z
    .locals 5

    .line 105
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aUb()Ljava/io/InputStream;
    .locals 1

    .line 117
    new-instance v0, Ldef/cdf$2;

    invoke-direct {v0, p0}, Ldef/cdf$2;-><init>(Ldef/cdf;)V

    return-object v0
.end method

.method public aUc()J
    .locals 5

    .line 267
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-wide v2

    .line 271
    :cond_0
    iget-object v2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object v2, v2, Ldef/cdx;->dZe:Ldef/cdx;

    .line 272
    iget v3, v2, Ldef/cdx;->limit:I

    const/16 v4, 0x2000

    if-ge v3, v4, :cond_1

    iget-boolean v3, v2, Ldef/cdx;->dZc:Z

    if-eqz v3, :cond_1

    .line 273
    iget v3, v2, Ldef/cdx;->limit:I

    iget v2, v2, Ldef/cdx;->pos:I

    sub-int/2addr v3, v2

    int-to-long v2, v3

    sub-long/2addr v0, v2

    :cond_1
    return-wide v0
.end method

.method public aUd()S
    .locals 1

    .line 414
    invoke-virtual {p0}, Ldef/cdf;->readShort()S

    move-result v0

    invoke-static {v0}, Ldef/cee;->v(S)S

    move-result v0

    return v0
.end method

.method public aUe()I
    .locals 1

    .line 418
    invoke-virtual {p0}, Ldef/cdf;->readInt()I

    move-result v0

    invoke-static {v0}, Ldef/cee;->sI(I)I

    move-result v0

    return v0
.end method

.method public aUf()J
    .locals 2

    .line 422
    invoke-virtual {p0}, Ldef/cdf;->readLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/cee;->dT(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public aUg()J
    .locals 17

    move-object/from16 v0, p0

    .line 426
    iget-wide v1, v0, Ldef/cdf;->size:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_b

    const-wide/16 v5, -0x7

    const/4 v7, 0x0

    move-wide v8, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 438
    :cond_0
    iget-object v10, v0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 440
    iget-object v11, v10, Ldef/cdx;->data:[B

    .line 441
    iget v12, v10, Ldef/cdx;->pos:I

    .line 442
    iget v13, v10, Ldef/cdx;->limit:I

    :goto_0
    if-ge v12, v13, :cond_7

    .line 445
    aget-byte v15, v11, v12

    const/16 v14, 0x30

    if-lt v15, v14, :cond_4

    const/16 v1, 0x39

    if-gt v15, v1, :cond_4

    sub-int/2addr v14, v15

    const-wide v1, -0xcccccccccccccccL

    cmp-long v16, v3, v1

    if-ltz v16, :cond_2

    cmp-long v16, v3, v1

    if-nez v16, :cond_1

    int-to-long v1, v14

    cmp-long v16, v1, v8

    if-gez v16, :cond_1

    goto :goto_1

    :cond_1
    const-wide/16 v1, 0xa

    mul-long v3, v3, v1

    int-to-long v1, v14

    add-long/2addr v3, v1

    goto :goto_2

    .line 451
    :cond_2
    :goto_1
    new-instance v1, Ldef/cdf;

    invoke-direct {v1}, Ldef/cdf;-><init>()V

    invoke-virtual {v1, v3, v4}, Ldef/cdf;->dL(J)Ldef/cdf;

    move-result-object v1

    invoke-virtual {v1, v15}, Ldef/cdf;->sr(I)Ldef/cdf;

    move-result-object v1

    if-nez v5, :cond_3

    .line 452
    invoke-virtual {v1}, Ldef/cdf;->readByte()B

    .line 453
    :cond_3
    new-instance v2, Ljava/lang/NumberFormatException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Number too large: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ldef/cdf;->aUi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_4
    const/16 v1, 0x2d

    if-ne v15, v1, :cond_5

    if-nez v7, :cond_5

    const-wide/16 v1, 0x1

    sub-long/2addr v8, v1

    const/4 v5, 0x1

    :goto_2
    add-int/lit8 v12, v12, 0x1

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_5
    if-eqz v7, :cond_6

    const/4 v6, 0x1

    goto :goto_3

    .line 462
    :cond_6
    new-instance v1, Ljava/lang/NumberFormatException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expected leading [0-9] or \'-\' character but was 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 463
    invoke-static {v15}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_7
    :goto_3
    if-ne v12, v13, :cond_8

    .line 472
    invoke-virtual {v10}, Ldef/cdx;->aUH()Ldef/cdx;

    move-result-object v1

    iput-object v1, v0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 473
    invoke-static {v10}, Ldef/cdy;->b(Ldef/cdx;)V

    goto :goto_4

    .line 475
    :cond_8
    iput v12, v10, Ldef/cdx;->pos:I

    :goto_4
    if-nez v6, :cond_9

    .line 477
    iget-object v1, v0, Ldef/cdf;->dYu:Ldef/cdx;

    if-nez v1, :cond_0

    .line 479
    :cond_9
    iget-wide v1, v0, Ldef/cdf;->size:J

    int-to-long v6, v7

    sub-long/2addr v1, v6

    iput-wide v1, v0, Ldef/cdf;->size:J

    if-eqz v5, :cond_a

    goto :goto_5

    :cond_a
    neg-long v3, v3

    :goto_5
    return-wide v3

    .line 426
    :cond_b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "size == 0"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public aUh()J
    .locals 15

    .line 484
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_9

    const/4 v0, 0x0

    move-wide v4, v2

    const/4 v1, 0x0

    .line 491
    :cond_0
    iget-object v6, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 493
    iget-object v7, v6, Ldef/cdx;->data:[B

    .line 494
    iget v8, v6, Ldef/cdx;->pos:I

    .line 495
    iget v9, v6, Ldef/cdx;->limit:I

    :goto_0
    if-ge v8, v9, :cond_6

    .line 500
    aget-byte v10, v7, v8

    const/16 v11, 0x30

    if-lt v10, v11, :cond_1

    const/16 v11, 0x39

    if-gt v10, v11, :cond_1

    add-int/lit8 v11, v10, -0x30

    goto :goto_1

    :cond_1
    const/16 v11, 0x61

    if-lt v10, v11, :cond_2

    const/16 v11, 0x66

    if-gt v10, v11, :cond_2

    add-int/lit8 v11, v10, -0x61

    add-int/lit8 v11, v11, 0xa

    goto :goto_1

    :cond_2
    const/16 v11, 0x41

    if-lt v10, v11, :cond_4

    const/16 v11, 0x46

    if-gt v10, v11, :cond_4

    add-int/lit8 v11, v10, -0x41

    add-int/lit8 v11, v11, 0xa

    :goto_1
    const-wide/high16 v12, -0x1000000000000000L    # -3.105036184601418E231

    and-long/2addr v12, v4

    cmp-long v14, v12, v2

    if-nez v14, :cond_3

    const/4 v10, 0x4

    shl-long/2addr v4, v10

    int-to-long v10, v11

    or-long/2addr v4, v10

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 519
    :cond_3
    new-instance v0, Ldef/cdf;

    invoke-direct {v0}, Ldef/cdf;-><init>()V

    invoke-virtual {v0, v4, v5}, Ldef/cdf;->dM(J)Ldef/cdf;

    move-result-object v0

    invoke-virtual {v0, v10}, Ldef/cdf;->sr(I)Ldef/cdf;

    move-result-object v0

    .line 520
    new-instance v1, Ljava/lang/NumberFormatException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Number too large: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ldef/cdf;->aUi()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    if-eqz v0, :cond_5

    const/4 v1, 0x1

    goto :goto_2

    .line 509
    :cond_5
    new-instance v0, Ljava/lang/NumberFormatException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Expected leading [0-9a-fA-F] character but was 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 510
    invoke-static {v10}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    :goto_2
    if-ne v8, v9, :cond_7

    .line 528
    invoke-virtual {v6}, Ldef/cdx;->aUH()Ldef/cdx;

    move-result-object v7

    iput-object v7, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 529
    invoke-static {v6}, Ldef/cdy;->b(Ldef/cdx;)V

    goto :goto_3

    .line 531
    :cond_7
    iput v8, v6, Ldef/cdx;->pos:I

    :goto_3
    if-nez v1, :cond_8

    .line 533
    iget-object v6, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-nez v6, :cond_0

    .line 535
    :cond_8
    iget-wide v1, p0, Ldef/cdf;->size:J

    int-to-long v6, v0

    sub-long/2addr v1, v6

    iput-wide v1, p0, Ldef/cdf;->size:J

    return-wide v4

    .line 484
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "size == 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public aUi()Ljava/lang/String;
    .locals 3

    .line 602
    :try_start_0
    iget-wide v0, p0, Ldef/cdf;->size:J

    sget-object v2, Ldef/cee;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0, v1, v2}, Ldef/cdf;->a(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 604
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method public aUj()Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    const/16 v0, 0xa

    .line 647
    invoke-virtual {p0, v0}, Ldef/cdf;->v(B)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    .line 650
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget-wide v0, p0, Ldef/cdf;->size:J

    invoke-virtual {p0, v0, v1}, Ldef/cdf;->dE(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 653
    :cond_1
    invoke-virtual {p0, v0, v1}, Ldef/cdf;->dG(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public aUk()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const-wide v0, 0x7fffffffffffffffL

    .line 657
    invoke-virtual {p0, v0, v1}, Ldef/cdf;->dF(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public aUl()I
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    .line 691
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_a

    .line 693
    invoke-virtual {p0, v2, v3}, Ldef/cdf;->dC(J)B

    move-result v0

    and-int/lit16 v1, v0, 0x80

    const/4 v2, 0x1

    const/16 v3, 0x80

    const v4, 0xfffd

    if-nez v1, :cond_0

    and-int/lit8 v1, v0, 0x7f

    const/4 v5, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    goto :goto_0

    :cond_0
    and-int/lit16 v1, v0, 0xe0

    const/16 v5, 0xc0

    if-ne v1, v5, :cond_1

    and-int/lit8 v1, v0, 0x1f

    const/4 v5, 0x2

    const/16 v6, 0x80

    goto :goto_0

    :cond_1
    and-int/lit16 v1, v0, 0xf0

    const/16 v5, 0xe0

    if-ne v1, v5, :cond_2

    and-int/lit8 v1, v0, 0xf

    const/4 v5, 0x3

    const/16 v6, 0x800

    goto :goto_0

    :cond_2
    and-int/lit16 v1, v0, 0xf8

    const/16 v5, 0xf0

    if-ne v1, v5, :cond_9

    and-int/lit8 v1, v0, 0x7

    const/4 v5, 0x4

    const/high16 v6, 0x10000

    .line 728
    :goto_0
    iget-wide v7, p0, Ldef/cdf;->size:J

    int-to-long v9, v5

    cmp-long v11, v7, v9

    if-ltz v11, :cond_8

    :goto_1
    if-ge v2, v5, :cond_4

    int-to-long v7, v2

    .line 737
    invoke-virtual {p0, v7, v8}, Ldef/cdf;->dC(J)B

    move-result v0

    and-int/lit16 v11, v0, 0xc0

    if-ne v11, v3, :cond_3

    shl-int/lit8 v1, v1, 0x6

    and-int/lit8 v0, v0, 0x3f

    or-int/2addr v1, v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 743
    :cond_3
    invoke-virtual {p0, v7, v8}, Ldef/cdf;->dI(J)V

    return v4

    .line 748
    :cond_4
    invoke-virtual {p0, v9, v10}, Ldef/cdf;->dI(J)V

    const v0, 0x10ffff

    if-le v1, v0, :cond_5

    return v4

    :cond_5
    const v0, 0xd800

    if-lt v1, v0, :cond_6

    const v0, 0xdfff

    if-gt v1, v0, :cond_6

    return v4

    :cond_6
    if-ge v1, v6, :cond_7

    return v4

    :cond_7
    return v1

    .line 729
    :cond_8
    new-instance v1, Ljava/io/EOFException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "size < "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Ldef/cdf;->size:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " (to read code point prefixed 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 730
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_9
    const-wide/16 v0, 0x1

    .line 724
    invoke-virtual {p0, v0, v1}, Ldef/cdf;->dI(J)V

    return v4

    .line 691
    :cond_a
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method aUm()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1591
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 1592
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1593
    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget v1, v1, Ldef/cdx;->limit:I

    iget-object v2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget v2, v2, Ldef/cdx;->pos:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1594
    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    :goto_0
    iget-object v1, v1, Ldef/cdx;->dZd:Ldef/cdx;

    iget-object v2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-eq v1, v2, :cond_1

    .line 1595
    iget v2, v1, Ldef/cdx;->limit:I

    iget v3, v1, Ldef/cdx;->pos:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public aUn()Ldef/cdf;
    .locals 6

    .line 1724
    new-instance v0, Ldef/cdf;

    invoke-direct {v0}, Ldef/cdf;-><init>()V

    .line 1725
    iget-wide v1, p0, Ldef/cdf;->size:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    return-object v0

    .line 1727
    :cond_0
    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    invoke-virtual {v1}, Ldef/cdx;->aUF()Ldef/cdx;

    move-result-object v1

    iput-object v1, v0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 1728
    iget-object v1, v0, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object v2, v0, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object v3, v0, Ldef/cdf;->dYu:Ldef/cdx;

    iput-object v3, v2, Ldef/cdx;->dZe:Ldef/cdx;

    iput-object v3, v1, Ldef/cdx;->dZd:Ldef/cdx;

    .line 1729
    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    :goto_0
    iget-object v1, v1, Ldef/cdx;->dZd:Ldef/cdx;

    iget-object v2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-eq v1, v2, :cond_1

    .line 1730
    iget-object v2, v0, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object v2, v2, Ldef/cdx;->dZe:Ldef/cdx;

    invoke-virtual {v1}, Ldef/cdx;->aUF()Ldef/cdx;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldef/cdx;->a(Ldef/cdx;)Ldef/cdx;

    goto :goto_0

    .line 1732
    :cond_1
    iget-wide v1, p0, Ldef/cdf;->size:J

    iput-wide v1, v0, Ldef/cdf;->size:J

    return-object v0
.end method

.method public aUo()Ldef/cdi;
    .locals 5

    .line 1738
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/32 v2, 0x7fffffff

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    .line 1741
    iget-wide v0, p0, Ldef/cdf;->size:J

    long-to-int v0, v0

    invoke-virtual {p0, v0}, Ldef/cdf;->sx(I)Ldef/cdi;

    move-result-object v0

    return-object v0

    .line 1739
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "size > Integer.MAX_VALUE: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Ldef/cdf;->size:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public aUp()Ldef/cdf$a;
    .locals 1

    .line 1753
    new-instance v0, Ldef/cdf$a;

    invoke-direct {v0}, Ldef/cdf$a;-><init>()V

    invoke-virtual {p0, v0}, Ldef/cdf;->a(Ldef/cdf$a;)Ldef/cdf$a;

    move-result-object v0

    return-object v0
.end method

.method public aUq()Ldef/cdf$a;
    .locals 1

    .line 1767
    new-instance v0, Ldef/cdf$a;

    invoke-direct {v0}, Ldef/cdf$a;-><init>()V

    invoke-virtual {p0, v0}, Ldef/cdf;->b(Ldef/cdf$a;)Ldef/cdf$a;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aUr()Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Ldef/cdf;->aTY()Ldef/cdf;

    move-result-object v0

    return-object v0
.end method

.method public ap()[B
    .locals 2

    .line 767
    :try_start_0
    iget-wide v0, p0, Ldef/cdf;->size:J

    invoke-virtual {p0, v0, v1}, Ldef/cdf;->dH(J)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 769
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method b(Ldef/cdt;)I
    .locals 9

    .line 572
    iget-object v6, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 573
    iget-object p1, p1, Ldef/cdt;->dYR:[Ldef/cdi;

    .line 574
    array-length v7, p1

    const/4 v0, 0x0

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v7, :cond_2

    .line 575
    aget-object v3, p1, v8

    .line 576
    iget-wide v0, p0, Ldef/cdf;->size:J

    invoke-virtual {v3}, Ldef/cdi;->size()I

    move-result v2

    int-to-long v4, v2

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v5, v0

    if-eqz v5, :cond_1

    .line 577
    iget v2, v6, Ldef/cdx;->pos:I

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Ldef/cdf;->a(Ldef/cdx;ILdef/cdi;II)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v8

    :cond_2
    const/4 p1, -0x1

    return p1
.end method

.method public b(Ldef/cdi;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 1391
    invoke-virtual {p0, p1, v0, v1}, Ldef/cdf;->a(Ldef/cdi;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public b(Ldef/cdi;J)J
    .locals 11

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_b

    .line 1462
    iget-object v2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    const-wide/16 v3, -0x1

    if-nez v2, :cond_0

    return-wide v3

    .line 1466
    :cond_0
    iget-wide v5, p0, Ldef/cdf;->size:J

    sub-long/2addr v5, p2

    cmp-long v7, v5, p2

    if-gez v7, :cond_1

    .line 1468
    iget-wide v0, p0, Ldef/cdf;->size:J

    :goto_0
    cmp-long v5, v0, p2

    if-lez v5, :cond_2

    .line 1470
    iget-object v2, v2, Ldef/cdx;->dZe:Ldef/cdx;

    .line 1471
    iget v5, v2, Ldef/cdx;->limit:I

    iget v6, v2, Ldef/cdx;->pos:I

    sub-int/2addr v5, v6

    int-to-long v5, v5

    sub-long/2addr v0, v5

    goto :goto_0

    .line 1476
    :cond_1
    :goto_1
    iget v5, v2, Ldef/cdx;->limit:I

    iget v6, v2, Ldef/cdx;->pos:I

    sub-int/2addr v5, v6

    int-to-long v5, v5

    add-long/2addr v5, v0

    cmp-long v7, v5, p2

    if-gez v7, :cond_2

    .line 1477
    iget-object v2, v2, Ldef/cdx;->dZd:Ldef/cdx;

    move-wide v0, v5

    goto :goto_1

    .line 1486
    :cond_2
    invoke-virtual {p1}, Ldef/cdi;->size()I

    move-result v5

    const/4 v6, 0x2

    const/4 v7, 0x0

    if-ne v5, v6, :cond_6

    .line 1488
    invoke-virtual {p1, v7}, Ldef/cdi;->getByte(I)B

    move-result v5

    const/4 v6, 0x1

    .line 1489
    invoke-virtual {p1, v6}, Ldef/cdi;->getByte(I)B

    move-result p1

    .line 1490
    :goto_2
    iget-wide v6, p0, Ldef/cdf;->size:J

    cmp-long v8, v0, v6

    if-gez v8, :cond_a

    .line 1491
    iget-object v6, v2, Ldef/cdx;->data:[B

    .line 1492
    iget v7, v2, Ldef/cdx;->pos:I

    int-to-long v7, v7

    add-long/2addr v7, p2

    sub-long/2addr v7, v0

    long-to-int p2, v7

    iget p3, v2, Ldef/cdx;->limit:I

    :goto_3
    if-ge p2, p3, :cond_5

    .line 1493
    aget-byte v7, v6, p2

    if-eq v7, v5, :cond_4

    if-ne v7, p1, :cond_3

    goto :goto_4

    :cond_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    .line 1495
    :cond_4
    :goto_4
    iget p1, v2, Ldef/cdx;->pos:I

    sub-int/2addr p2, p1

    int-to-long p1, p2

    add-long/2addr p1, v0

    return-wide p1

    .line 1500
    :cond_5
    iget p2, v2, Ldef/cdx;->limit:I

    iget p3, v2, Ldef/cdx;->pos:I

    sub-int/2addr p2, p3

    int-to-long p2, p2

    add-long/2addr p2, v0

    .line 1502
    iget-object v2, v2, Ldef/cdx;->dZd:Ldef/cdx;

    move-wide v0, p2

    goto :goto_2

    .line 1506
    :cond_6
    invoke-virtual {p1}, Ldef/cdi;->internalArray()[B

    move-result-object p1

    .line 1507
    :goto_5
    iget-wide v5, p0, Ldef/cdf;->size:J

    cmp-long v8, v0, v5

    if-gez v8, :cond_a

    .line 1508
    iget-object v5, v2, Ldef/cdx;->data:[B

    .line 1509
    iget v6, v2, Ldef/cdx;->pos:I

    int-to-long v8, v6

    add-long/2addr v8, p2

    sub-long/2addr v8, v0

    long-to-int p2, v8

    iget p3, v2, Ldef/cdx;->limit:I

    :goto_6
    if-ge p2, p3, :cond_9

    .line 1510
    aget-byte v6, v5, p2

    .line 1511
    array-length v8, p1

    const/4 v9, 0x0

    :goto_7
    if-ge v9, v8, :cond_8

    aget-byte v10, p1, v9

    if-ne v6, v10, :cond_7

    .line 1512
    iget p1, v2, Ldef/cdx;->pos:I

    sub-int/2addr p2, p1

    int-to-long p1, p2

    add-long/2addr p1, v0

    return-wide p1

    :cond_7
    add-int/lit8 v9, v9, 0x1

    goto :goto_7

    :cond_8
    add-int/lit8 p2, p2, 0x1

    goto :goto_6

    .line 1517
    :cond_9
    iget p2, v2, Ldef/cdx;->limit:I

    iget p3, v2, Ldef/cdx;->pos:I

    sub-int/2addr p2, p3

    int-to-long p2, p2

    add-long/2addr p2, v0

    .line 1519
    iget-object v2, v2, Ldef/cdx;->dZd:Ldef/cdx;

    move-wide v0, p2

    goto :goto_5

    :cond_a
    return-wide v3

    .line 1454
    :cond_b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "fromIndex < 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Ldef/cdf$a;)Ldef/cdf$a;
    .locals 1

    .line 1771
    iget-object v0, p1, Ldef/cdf$a;->buffer:Ldef/cdf;

    if-nez v0, :cond_0

    .line 1775
    iput-object p0, p1, Ldef/cdf$a;->buffer:Ldef/cdf;

    const/4 v0, 0x1

    .line 1776
    iput-boolean v0, p1, Ldef/cdf$a;->dYw:Z

    return-object p1

    .line 1772
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "already attached to a buffer"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Ljava/io/InputStream;J)Ldef/cdf;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_0

    const/4 v0, 0x0

    .line 241
    invoke-direct {p0, p1, p2, p3, v0}, Ldef/cdf;->a(Ljava/io/InputStream;JZ)V

    return-object p0

    .line 240
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "byteCount < 0: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Ljava/io/OutputStream;)Ldef/cdf;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    iget-wide v0, p0, Ldef/cdf;->size:J

    invoke-virtual {p0, p1, v0, v1}, Ldef/cdf;->c(Ljava/io/OutputStream;J)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/String;IILjava/nio/charset/Charset;)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1, p2, p3, p4}, Ldef/cdf;->a(Ljava/lang/String;IILjava/nio/charset/Charset;)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public bj([B)Ldef/cdf;
    .locals 2

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 1009
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Ldef/cdf;->l([BII)Ldef/cdf;

    move-result-object p1

    return-object p1

    .line 1008
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "source == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public synthetic bk([B)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1}, Ldef/cdf;->bj([B)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public c(BJ)J
    .locals 6

    const-wide v4, 0x7fffffffffffffffL

    move-object v0, p0

    move v1, p1

    move-wide v2, p2

    .line 1331
    invoke-virtual/range {v0 .. v5}, Ldef/cdf;->a(BJJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public c(Ldef/cdi;)J
    .locals 2

    const-wide/16 v0, 0x0

    .line 1450
    invoke-virtual {p0, p1, v0, v1}, Ldef/cdf;->b(Ldef/cdi;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public c(Ljava/io/OutputStream;J)Ldef/cdf;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 211
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Ldef/cee;->checkOffsetAndCount(JJJ)V

    .line 213
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    :cond_0
    :goto_0
    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-lez v3, :cond_1

    .line 215
    iget v1, v0, Ldef/cdx;->limit:I

    iget v2, v0, Ldef/cdx;->pos:I

    sub-int/2addr v1, v2

    int-to-long v1, v1

    invoke-static {p2, p3, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 216
    iget-object v2, v0, Ldef/cdx;->data:[B

    iget v3, v0, Ldef/cdx;->pos:I

    invoke-virtual {p1, v2, v3, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 218
    iget v2, v0, Ldef/cdx;->pos:I

    add-int/2addr v2, v1

    iput v2, v0, Ldef/cdx;->pos:I

    .line 219
    iget-wide v2, p0, Ldef/cdf;->size:J

    int-to-long v4, v1

    sub-long/2addr v2, v4

    iput-wide v2, p0, Ldef/cdf;->size:J

    sub-long/2addr p2, v4

    .line 222
    iget v1, v0, Ldef/cdx;->pos:I

    iget v2, v0, Ldef/cdx;->limit:I

    if-ne v1, v2, :cond_0

    .line 224
    invoke-virtual {v0}, Ldef/cdx;->aUH()Ldef/cdx;

    move-result-object v1

    iput-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 225
    invoke-static {v0}, Ldef/cdy;->b(Ldef/cdx;)V

    move-object v0, v1

    goto :goto_0

    :cond_1
    return-object p0

    .line 210
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "out == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public c(Ljava/lang/String;Ljava/nio/charset/Charset;)Ldef/cdf;
    .locals 2

    .line 987
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0, p2}, Ldef/cdf;->a(Ljava/lang/String;IILjava/nio/charset/Charset;)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 2

    .line 614
    :try_start_0
    iget-wide v0, p0, Ldef/cdf;->size:J

    invoke-virtual {p0, v0, v1, p1}, Ldef/cdf;->a(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 616
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public clear()V
    .locals 2

    .line 840
    :try_start_0
    iget-wide v0, p0, Ldef/cdf;->size:J

    invoke-virtual {p0, v0, v1}, Ldef/cdf;->dI(J)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 842
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Ldef/cdf;->aUn()Ldef/cdf;

    move-result-object v0

    return-object v0
.end method

.method public close()V
    .locals 0

    return-void
.end method

.method public synthetic d(Ldef/cdi;)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1}, Ldef/cdf;->a(Ldef/cdi;)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public synthetic d(Ljava/lang/String;Ljava/nio/charset/Charset;)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1, p2}, Ldef/cdf;->c(Ljava/lang/String;Ljava/nio/charset/Charset;)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public dA(J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    .line 109
    iget-wide v0, p0, Ldef/cdf;->size:J

    cmp-long v2, v0, p1

    if-ltz v2, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method public dB(J)Z
    .locals 3

    .line 113
    iget-wide v0, p0, Ldef/cdf;->size:J

    cmp-long v2, v0, p1

    if-ltz v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public dC(J)B
    .locals 6

    .line 302
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v4, 0x1

    move-wide v2, p1

    invoke-static/range {v0 .. v5}, Ldef/cee;->checkOffsetAndCount(JJJ)V

    .line 303
    iget-wide v0, p0, Ldef/cdf;->size:J

    sub-long/2addr v0, p1

    cmp-long v2, v0, p1

    if-lez v2, :cond_1

    .line 304
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 305
    :goto_0
    iget v1, v0, Ldef/cdx;->limit:I

    iget v2, v0, Ldef/cdx;->pos:I

    sub-int/2addr v1, v2

    int-to-long v1, v1

    cmp-long v3, p1, v1

    if-gez v3, :cond_0

    .line 306
    iget-object v1, v0, Ldef/cdx;->data:[B

    iget v0, v0, Ldef/cdx;->pos:I

    long-to-int p1, p1

    add-int/2addr v0, p1

    aget-byte p1, v1, v0

    return p1

    :cond_0
    const/4 v3, 0x0

    sub-long/2addr p1, v1

    .line 304
    iget-object v0, v0, Ldef/cdx;->dZd:Ldef/cdx;

    goto :goto_0

    .line 310
    :cond_1
    iget-wide v0, p0, Ldef/cdf;->size:J

    sub-long/2addr p1, v0

    .line 311
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    :cond_2
    iget-object v0, v0, Ldef/cdx;->dZe:Ldef/cdx;

    .line 312
    iget v1, v0, Ldef/cdx;->limit:I

    iget v2, v0, Ldef/cdx;->pos:I

    sub-int/2addr v1, v2

    int-to-long v1, v1

    add-long/2addr p1, v1

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-ltz v3, :cond_2

    .line 313
    iget-object v1, v0, Ldef/cdx;->data:[B

    iget v0, v0, Ldef/cdx;->pos:I

    long-to-int p1, p1

    add-int/2addr v0, p1

    aget-byte p1, v1, v0

    return p1
.end method

.method public dD(J)Ldef/cdi;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    .line 544
    new-instance v0, Ldef/cdi;

    invoke-virtual {p0, p1, p2}, Ldef/cdf;->dH(J)[B

    move-result-object p1

    invoke-direct {v0, p1}, Ldef/cdi;-><init>([B)V

    return-object v0
.end method

.method public dE(J)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    .line 609
    sget-object v0, Ldef/cee;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1, p2, v0}, Ldef/cdf;->a(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public dF(J)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_3

    const-wide/16 v0, 0x1

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v4, p1, v2

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    add-long v2, p1, v0

    :goto_0
    const/16 v5, 0xa

    const-wide/16 v6, 0x0

    move-object v4, p0

    move-wide v8, v2

    .line 663
    invoke-virtual/range {v4 .. v9}, Ldef/cdf;->a(BJJ)J

    move-result-wide v4

    const-wide/16 v6, -0x1

    cmp-long v8, v4, v6

    if-eqz v8, :cond_1

    .line 664
    invoke-virtual {p0, v4, v5}, Ldef/cdf;->dG(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 665
    :cond_1
    invoke-virtual {p0}, Ldef/cdf;->size()J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-gez v6, :cond_2

    sub-long v0, v2, v0

    .line 666
    invoke-virtual {p0, v0, v1}, Ldef/cdf;->dC(J)B

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_2

    invoke-virtual {p0, v2, v3}, Ldef/cdf;->dC(J)B

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_2

    .line 667
    invoke-virtual {p0, v2, v3}, Ldef/cdf;->dG(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 669
    :cond_2
    new-instance v6, Ldef/cdf;

    invoke-direct {v6}, Ldef/cdf;-><init>()V

    const-wide/16 v2, 0x0

    const-wide/16 v0, 0x20

    .line 670
    invoke-virtual {p0}, Ldef/cdf;->size()J

    move-result-wide v4

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    move-object v0, p0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Ldef/cdf;->a(Ldef/cdf;JJ)Ldef/cdf;

    .line 671
    new-instance v0, Ljava/io/EOFException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\\n not found: limit="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/cdf;->size()J

    move-result-wide v2

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " content="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 672
    invoke-virtual {v6}, Ldef/cdf;->readByteString()Ldef/cdi;

    move-result-object p1

    invoke-virtual {p1}, Ldef/cdi;->hex()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x2026

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 661
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "limit < 0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method dG(J)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const-wide/16 v0, 0x1

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-lez v4, :cond_0

    sub-long v2, p1, v0

    .line 676
    invoke-virtual {p0, v2, v3}, Ldef/cdf;->dC(J)B

    move-result v4

    const/16 v5, 0xd

    if-ne v4, v5, :cond_0

    .line 678
    invoke-virtual {p0, v2, v3}, Ldef/cdf;->dE(J)Ljava/lang/String;

    move-result-object p1

    const-wide/16 v0, 0x2

    .line 679
    invoke-virtual {p0, v0, v1}, Ldef/cdf;->dI(J)V

    return-object p1

    .line 684
    :cond_0
    invoke-virtual {p0, p1, p2}, Ldef/cdf;->dE(J)Ljava/lang/String;

    move-result-object p1

    .line 685
    invoke-virtual {p0, v0, v1}, Ldef/cdf;->dI(J)V

    return-object p1
.end method

.method public dH(J)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    .line 774
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    move-wide v4, p1

    invoke-static/range {v0 .. v5}, Ldef/cee;->checkOffsetAndCount(JJJ)V

    const-wide/32 v0, 0x7fffffff

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    long-to-int p1, p1

    .line 779
    new-array p1, p1, [B

    .line 780
    invoke-virtual {p0, p1}, Ldef/cdf;->readFully([B)V

    return-object p1

    .line 776
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "byteCount > Integer.MAX_VALUE: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public dI(J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    :cond_0
    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_2

    .line 849
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-eqz v0, :cond_1

    .line 851
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget v0, v0, Ldef/cdx;->limit:I

    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget v1, v1, Ldef/cdx;->pos:I

    sub-int/2addr v0, v1

    int-to-long v0, v0

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 852
    iget-wide v1, p0, Ldef/cdf;->size:J

    int-to-long v3, v0

    sub-long/2addr v1, v3

    iput-wide v1, p0, Ldef/cdf;->size:J

    sub-long/2addr p1, v3

    .line 854
    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget v2, v1, Ldef/cdx;->pos:I

    add-int/2addr v2, v0

    iput v2, v1, Ldef/cdx;->pos:I

    .line 856
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget v0, v0, Ldef/cdx;->pos:I

    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget v1, v1, Ldef/cdx;->limit:I

    if-ne v0, v1, :cond_0

    .line 857
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 858
    invoke-virtual {v0}, Ldef/cdx;->aUH()Ldef/cdx;

    move-result-object v1

    iput-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 859
    invoke-static {v0}, Ldef/cdy;->b(Ldef/cdx;)V

    goto :goto_0

    .line 849
    :cond_1
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_2
    return-void
.end method

.method public dJ(J)Ldef/cdf;
    .locals 9

    const/16 v0, 0x8

    .line 1108
    invoke-virtual {p0, v0}, Ldef/cdf;->sw(I)Ldef/cdx;

    move-result-object v1

    .line 1109
    iget-object v2, v1, Ldef/cdx;->data:[B

    .line 1110
    iget v3, v1, Ldef/cdx;->limit:I

    add-int/lit8 v4, v3, 0x1

    const/16 v5, 0x38

    ushr-long v5, p1, v5

    const-wide/16 v7, 0xff

    and-long/2addr v5, v7

    long-to-int v5, v5

    int-to-byte v5, v5

    .line 1111
    aput-byte v5, v2, v3

    add-int/lit8 v3, v4, 0x1

    const/16 v5, 0x30

    ushr-long v5, p1, v5

    and-long/2addr v5, v7

    long-to-int v5, v5

    int-to-byte v5, v5

    .line 1112
    aput-byte v5, v2, v4

    add-int/lit8 v4, v3, 0x1

    const/16 v5, 0x28

    ushr-long v5, p1, v5

    and-long/2addr v5, v7

    long-to-int v5, v5

    int-to-byte v5, v5

    .line 1113
    aput-byte v5, v2, v3

    add-int/lit8 v3, v4, 0x1

    const/16 v5, 0x20

    ushr-long v5, p1, v5

    and-long/2addr v5, v7

    long-to-int v5, v5

    int-to-byte v5, v5

    .line 1114
    aput-byte v5, v2, v4

    add-int/lit8 v4, v3, 0x1

    const/16 v5, 0x18

    ushr-long v5, p1, v5

    and-long/2addr v5, v7

    long-to-int v5, v5

    int-to-byte v5, v5

    .line 1115
    aput-byte v5, v2, v3

    add-int/lit8 v3, v4, 0x1

    const/16 v5, 0x10

    ushr-long v5, p1, v5

    and-long/2addr v5, v7

    long-to-int v5, v5

    int-to-byte v5, v5

    .line 1116
    aput-byte v5, v2, v4

    add-int/lit8 v4, v3, 0x1

    ushr-long v5, p1, v0

    and-long/2addr v5, v7

    long-to-int v0, v5

    int-to-byte v0, v0

    .line 1117
    aput-byte v0, v2, v3

    add-int/lit8 v0, v4, 0x1

    and-long/2addr p1, v7

    long-to-int p1, p1

    int-to-byte p1, p1

    .line 1118
    aput-byte p1, v2, v4

    .line 1119
    iput v0, v1, Ldef/cdx;->limit:I

    .line 1120
    iget-wide p1, p0, Ldef/cdf;->size:J

    const-wide/16 v0, 0x8

    add-long/2addr p1, v0

    iput-wide p1, p0, Ldef/cdf;->size:J

    return-object p0
.end method

.method public dK(J)Ldef/cdf;
    .locals 0

    .line 1125
    invoke-static {p1, p2}, Ldef/cee;->dT(J)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ldef/cdf;->dJ(J)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public dL(J)Ldef/cdf;
    .locals 11

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    const/16 p1, 0x30

    .line 1131
    invoke-virtual {p0, p1}, Ldef/cdf;->sr(I)Ldef/cdf;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x1

    cmp-long v4, p1, v0

    if-gez v4, :cond_2

    neg-long p1, p1

    cmp-long v2, p1, v0

    if-gez v2, :cond_1

    const-string p1, "-9223372036854775808"

    .line 1138
    invoke-virtual {p0, p1}, Ldef/cdf;->oU(Ljava/lang/String;)Ldef/cdf;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v2, 0x1

    :cond_2
    const-wide/32 v4, 0x5f5e100

    const-wide/16 v6, 0xa

    cmp-long v8, p1, v4

    if-gez v8, :cond_a

    const-wide/16 v4, 0x2710

    cmp-long v8, p1, v4

    if-gez v8, :cond_6

    const-wide/16 v4, 0x64

    cmp-long v8, p1, v4

    if-gez v8, :cond_4

    cmp-long v4, p1, v6

    if-gez v4, :cond_3

    goto/16 :goto_0

    :cond_3
    const/4 v3, 0x2

    goto/16 :goto_0

    :cond_4
    const-wide/16 v3, 0x3e8

    cmp-long v5, p1, v3

    if-gez v5, :cond_5

    const/4 v3, 0x3

    goto/16 :goto_0

    :cond_5
    const/4 v3, 0x4

    goto/16 :goto_0

    :cond_6
    const-wide/32 v3, 0xf4240

    cmp-long v5, p1, v3

    if-gez v5, :cond_8

    const-wide/32 v3, 0x186a0

    cmp-long v5, p1, v3

    if-gez v5, :cond_7

    const/4 v3, 0x5

    goto/16 :goto_0

    :cond_7
    const/4 v3, 0x6

    goto/16 :goto_0

    :cond_8
    const-wide/32 v3, 0x989680

    cmp-long v5, p1, v3

    if-gez v5, :cond_9

    const/4 v3, 0x7

    goto/16 :goto_0

    :cond_9
    const/16 v3, 0x8

    goto/16 :goto_0

    :cond_a
    const-wide v3, 0xe8d4a51000L

    cmp-long v5, p1, v3

    if-gez v5, :cond_e

    const-wide v3, 0x2540be400L

    cmp-long v5, p1, v3

    if-gez v5, :cond_c

    const-wide/32 v3, 0x3b9aca00

    cmp-long v5, p1, v3

    if-gez v5, :cond_b

    const/16 v3, 0x9

    goto :goto_0

    :cond_b
    const/16 v3, 0xa

    goto :goto_0

    :cond_c
    const-wide v3, 0x174876e800L

    cmp-long v5, p1, v3

    if-gez v5, :cond_d

    const/16 v3, 0xb

    goto :goto_0

    :cond_d
    const/16 v3, 0xc

    goto :goto_0

    :cond_e
    const-wide v3, 0x38d7ea4c68000L

    cmp-long v5, p1, v3

    if-gez v5, :cond_11

    const-wide v3, 0x9184e72a000L

    cmp-long v5, p1, v3

    if-gez v5, :cond_f

    const/16 v3, 0xd

    goto :goto_0

    :cond_f
    const-wide v3, 0x5af3107a4000L

    cmp-long v5, p1, v3

    if-gez v5, :cond_10

    const/16 v3, 0xe

    goto :goto_0

    :cond_10
    const/16 v3, 0xf

    goto :goto_0

    :cond_11
    const-wide v3, 0x16345785d8a0000L

    cmp-long v5, p1, v3

    if-gez v5, :cond_13

    const-wide v3, 0x2386f26fc10000L

    cmp-long v5, p1, v3

    if-gez v5, :cond_12

    const/16 v3, 0x10

    goto :goto_0

    :cond_12
    const/16 v3, 0x11

    goto :goto_0

    :cond_13
    const-wide v3, 0xde0b6b3a7640000L

    cmp-long v5, p1, v3

    if-gez v5, :cond_14

    const/16 v3, 0x12

    goto :goto_0

    :cond_14
    const/16 v3, 0x13

    :goto_0
    if-eqz v2, :cond_15

    add-int/lit8 v3, v3, 0x1

    .line 1167
    :cond_15
    invoke-virtual {p0, v3}, Ldef/cdf;->sw(I)Ldef/cdx;

    move-result-object v4

    .line 1168
    iget-object v5, v4, Ldef/cdx;->data:[B

    .line 1169
    iget v8, v4, Ldef/cdx;->limit:I

    add-int/2addr v8, v3

    :goto_1
    cmp-long v9, p1, v0

    if-eqz v9, :cond_16

    .line 1171
    rem-long v9, p1, v6

    long-to-int v9, v9

    add-int/lit8 v8, v8, -0x1

    .line 1172
    sget-object v10, Ldef/cdf;->dYs:[B

    aget-byte v9, v10, v9

    aput-byte v9, v5, v8

    .line 1173
    div-long/2addr p1, v6

    goto :goto_1

    :cond_16
    if-eqz v2, :cond_17

    add-int/lit8 v8, v8, -0x1

    const/16 p1, 0x2d

    .line 1176
    aput-byte p1, v5, v8

    .line 1179
    :cond_17
    iget p1, v4, Ldef/cdx;->limit:I

    add-int/2addr p1, v3

    iput p1, v4, Ldef/cdx;->limit:I

    .line 1180
    iget-wide p1, p0, Ldef/cdf;->size:J

    int-to-long v0, v3

    add-long/2addr p1, v0

    iput-wide p1, p0, Ldef/cdf;->size:J

    return-object p0
.end method

.method public dM(J)Ldef/cdf;
    .locals 9

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    const/16 p1, 0x30

    .line 1187
    invoke-virtual {p0, p1}, Ldef/cdf;->sr(I)Ldef/cdf;

    move-result-object p1

    return-object p1

    .line 1190
    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Long;->highestOneBit(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v0

    const/4 v1, 0x4

    div-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    .line 1192
    invoke-virtual {p0, v0}, Ldef/cdf;->sw(I)Ldef/cdx;

    move-result-object v2

    .line 1193
    iget-object v3, v2, Ldef/cdx;->data:[B

    .line 1194
    iget v4, v2, Ldef/cdx;->limit:I

    add-int/2addr v4, v0

    add-int/lit8 v4, v4, -0x1

    iget v5, v2, Ldef/cdx;->limit:I

    :goto_0
    if-lt v4, v5, :cond_1

    .line 1195
    sget-object v6, Ldef/cdf;->dYs:[B

    const-wide/16 v7, 0xf

    and-long/2addr v7, p1

    long-to-int v7, v7

    aget-byte v6, v6, v7

    aput-byte v6, v3, v4

    ushr-long/2addr p1, v1

    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    .line 1198
    :cond_1
    iget p1, v2, Ldef/cdx;->limit:I

    add-int/2addr p1, v0

    iput p1, v2, Ldef/cdx;->limit:I

    .line 1199
    iget-wide p1, p0, Ldef/cdf;->size:J

    int-to-long v0, v0

    add-long/2addr p1, v0

    iput-wide p1, p0, Ldef/cdf;->size:J

    return-object p0
.end method

.method public synthetic dN(J)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1, p2}, Ldef/cdf;->dM(J)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public synthetic dO(J)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1, p2}, Ldef/cdf;->dL(J)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public synthetic dP(J)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1, p2}, Ldef/cdf;->dK(J)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public synthetic dQ(J)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1, p2}, Ldef/cdf;->dJ(J)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 13

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 1670
    :cond_0
    instance-of v1, p1, Ldef/cdf;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 1671
    :cond_1
    check-cast p1, Ldef/cdf;

    .line 1672
    iget-wide v3, p0, Ldef/cdf;->size:J

    iget-wide v5, p1, Ldef/cdf;->size:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    .line 1673
    :cond_2
    iget-wide v3, p0, Ldef/cdf;->size:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-nez v1, :cond_3

    return v0

    .line 1675
    :cond_3
    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 1676
    iget-object p1, p1, Ldef/cdf;->dYu:Ldef/cdx;

    .line 1677
    iget v3, v1, Ldef/cdx;->pos:I

    .line 1678
    iget v4, p1, Ldef/cdx;->pos:I

    .line 1680
    :goto_0
    iget-wide v7, p0, Ldef/cdf;->size:J

    cmp-long v9, v5, v7

    if-gez v9, :cond_8

    .line 1681
    iget v7, v1, Ldef/cdx;->limit:I

    sub-int/2addr v7, v3

    iget v8, p1, Ldef/cdx;->limit:I

    sub-int/2addr v8, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    int-to-long v7, v7

    move v9, v4

    move v4, v3

    const/4 v3, 0x0

    :goto_1
    int-to-long v10, v3

    cmp-long v12, v10, v7

    if-gez v12, :cond_5

    .line 1684
    iget-object v10, v1, Ldef/cdx;->data:[B

    add-int/lit8 v11, v4, 0x1

    aget-byte v4, v10, v4

    iget-object v10, p1, Ldef/cdx;->data:[B

    add-int/lit8 v12, v9, 0x1

    aget-byte v9, v10, v9

    if-eq v4, v9, :cond_4

    return v2

    :cond_4
    add-int/lit8 v3, v3, 0x1

    move v4, v11

    move v9, v12

    goto :goto_1

    .line 1687
    :cond_5
    iget v3, v1, Ldef/cdx;->limit:I

    if-ne v4, v3, :cond_6

    .line 1688
    iget-object v1, v1, Ldef/cdx;->dZd:Ldef/cdx;

    .line 1689
    iget v3, v1, Ldef/cdx;->pos:I

    goto :goto_2

    :cond_6
    move v3, v4

    .line 1692
    :goto_2
    iget v4, p1, Ldef/cdx;->limit:I

    if-ne v9, v4, :cond_7

    .line 1693
    iget-object p1, p1, Ldef/cdx;->dZd:Ldef/cdx;

    .line 1694
    iget v4, p1, Ldef/cdx;->pos:I

    goto :goto_3

    :cond_7
    move v4, v9

    :goto_3
    const/4 v9, 0x0

    add-long/2addr v5, v7

    goto :goto_0

    :cond_8
    return v0
.end method

.method public flush()V
    .locals 0

    return-void
.end method

.method public hashCode()I
    .locals 5

    .line 1702
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 1706
    :cond_1
    iget v2, v0, Ldef/cdx;->pos:I

    iget v3, v0, Ldef/cdx;->limit:I

    :goto_0
    if-ge v2, v3, :cond_2

    mul-int/lit8 v1, v1, 0x1f

    .line 1707
    iget-object v4, v0, Ldef/cdx;->data:[B

    aget-byte v4, v4, v2

    add-int/2addr v1, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1709
    :cond_2
    iget-object v0, v0, Ldef/cdx;->dZd:Ldef/cdx;

    .line 1710
    iget-object v2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-ne v0, v2, :cond_1

    return v1
.end method

.method public hmacSha1(Ldef/cdi;)Ldef/cdi;
    .locals 1

    const-string v0, "HmacSHA1"

    .line 1637
    invoke-direct {p0, v0, p1}, Ldef/cdf;->a(Ljava/lang/String;Ldef/cdi;)Ldef/cdi;

    move-result-object p1

    return-object p1
.end method

.method public hmacSha256(Ldef/cdi;)Ldef/cdi;
    .locals 1

    const-string v0, "HmacSHA256"

    .line 1642
    invoke-direct {p0, v0, p1}, Ldef/cdf;->a(Ljava/lang/String;Ldef/cdi;)Ldef/cdi;

    move-result-object p1

    return-object p1
.end method

.method public hmacSha512(Ldef/cdi;)Ldef/cdi;
    .locals 1

    const-string v0, "HmacSHA512"

    .line 1647
    invoke-direct {p0, v0, p1}, Ldef/cdf;->a(Ljava/lang/String;Ldef/cdi;)Ldef/cdi;

    move-result-object p1

    return-object p1
.end method

.method public isOpen()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public l([BII)Ldef/cdf;
    .locals 9

    if-eqz p1, :cond_1

    .line 1014
    array-length v0, p1

    int-to-long v1, v0

    int-to-long v3, p2

    int-to-long v7, p3

    move-wide v5, v7

    invoke-static/range {v1 .. v6}, Ldef/cee;->checkOffsetAndCount(JJJ)V

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_0

    const/4 v0, 0x1

    .line 1018
    invoke-virtual {p0, v0}, Ldef/cdf;->sw(I)Ldef/cdx;

    move-result-object v0

    sub-int v1, p3, p2

    .line 1020
    iget v2, v0, Ldef/cdx;->limit:I

    rsub-int v2, v2, 0x2000

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1021
    iget-object v2, v0, Ldef/cdx;->data:[B

    iget v3, v0, Ldef/cdx;->limit:I

    invoke-static {p1, p2, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v1

    .line 1024
    iget v2, v0, Ldef/cdx;->limit:I

    add-int/2addr v2, v1

    iput v2, v0, Ldef/cdx;->limit:I

    goto :goto_0

    .line 1027
    :cond_0
    iget-wide p1, p0, Ldef/cdf;->size:J

    add-long/2addr p1, v7

    iput-wide p1, p0, Ldef/cdf;->size:J

    return-object p0

    .line 1013
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "source == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public synthetic m([BII)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1, p2, p3}, Ldef/cdf;->l([BII)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public md5()Ldef/cdi;
    .locals 1

    const-string v0, "MD5"

    .line 1602
    invoke-direct {p0, v0}, Ldef/cdf;->oV(Ljava/lang/String;)Ldef/cdi;

    move-result-object v0

    return-object v0
.end method

.method public oU(Ljava/lang/String;)Ldef/cdf;
    .locals 2

    .line 871
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Ldef/cdf;->y(Ljava/lang/String;II)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public synthetic oW(Ljava/lang/String;)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1}, Ldef/cdf;->oU(Ljava/lang/String;)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public read(Ljava/nio/ByteBuffer;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 817
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 820
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    iget v2, v0, Ldef/cdx;->limit:I

    iget v3, v0, Ldef/cdx;->pos:I

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 821
    iget-object v2, v0, Ldef/cdx;->data:[B

    iget v3, v0, Ldef/cdx;->pos:I

    invoke-virtual {p1, v2, v3, v1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 823
    iget p1, v0, Ldef/cdx;->pos:I

    add-int/2addr p1, v1

    iput p1, v0, Ldef/cdx;->pos:I

    .line 824
    iget-wide v2, p0, Ldef/cdf;->size:J

    int-to-long v4, v1

    sub-long/2addr v2, v4

    iput-wide v2, p0, Ldef/cdf;->size:J

    .line 826
    iget p1, v0, Ldef/cdx;->pos:I

    iget v2, v0, Ldef/cdx;->limit:I

    if-ne p1, v2, :cond_1

    .line 827
    invoke-virtual {v0}, Ldef/cdx;->aUH()Ldef/cdx;

    move-result-object p1

    iput-object p1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 828
    invoke-static {v0}, Ldef/cdy;->b(Ldef/cdx;)V

    :cond_1
    return v1
.end method

.method public read([B)I
    .locals 2

    .line 785
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Ldef/cdf;->read([BII)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .locals 7

    .line 798
    array-length v0, p1

    int-to-long v1, v0

    int-to-long v3, p2

    int-to-long v5, p3

    invoke-static/range {v1 .. v6}, Ldef/cee;->checkOffsetAndCount(JJJ)V

    .line 800
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 802
    :cond_0
    iget v1, v0, Ldef/cdx;->limit:I

    iget v2, v0, Ldef/cdx;->pos:I

    sub-int/2addr v1, v2

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 803
    iget-object v1, v0, Ldef/cdx;->data:[B

    iget v2, v0, Ldef/cdx;->pos:I

    invoke-static {v1, v2, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 805
    iget p1, v0, Ldef/cdx;->pos:I

    add-int/2addr p1, p3

    iput p1, v0, Ldef/cdx;->pos:I

    .line 806
    iget-wide p1, p0, Ldef/cdf;->size:J

    int-to-long v1, p3

    sub-long/2addr p1, v1

    iput-wide p1, p0, Ldef/cdf;->size:J

    .line 808
    iget p1, v0, Ldef/cdx;->pos:I

    iget p2, v0, Ldef/cdx;->limit:I

    if-ne p1, p2, :cond_1

    .line 809
    invoke-virtual {v0}, Ldef/cdx;->aUH()Ldef/cdx;

    move-result-object p1

    iput-object p1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 810
    invoke-static {v0}, Ldef/cdy;->b(Ldef/cdx;)V

    :cond_1
    return p3
.end method

.method public read(Ldef/cdf;J)J
    .locals 5

    if-eqz p1, :cond_3

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_2

    .line 1316
    iget-wide v2, p0, Ldef/cdf;->size:J

    cmp-long v4, v2, v0

    if-nez v4, :cond_0

    const-wide/16 p1, -0x1

    return-wide p1

    .line 1317
    :cond_0
    iget-wide v0, p0, Ldef/cdf;->size:J

    cmp-long v2, p2, v0

    if-lez v2, :cond_1

    iget-wide p2, p0, Ldef/cdf;->size:J

    .line 1318
    :cond_1
    invoke-virtual {p1, p0, p2, p3}, Ldef/cdf;->write(Ldef/cdf;J)V

    return-wide p2

    .line 1315
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "byteCount < 0: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1314
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "sink == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public readByte()B
    .locals 9

    .line 280
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    .line 282
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 283
    iget v1, v0, Ldef/cdx;->pos:I

    .line 284
    iget v2, v0, Ldef/cdx;->limit:I

    .line 286
    iget-object v3, v0, Ldef/cdx;->data:[B

    add-int/lit8 v4, v1, 0x1

    .line 287
    aget-byte v1, v3, v1

    .line 288
    iget-wide v5, p0, Ldef/cdf;->size:J

    const-wide/16 v7, 0x1

    sub-long/2addr v5, v7

    iput-wide v5, p0, Ldef/cdf;->size:J

    if-ne v4, v2, :cond_0

    .line 291
    invoke-virtual {v0}, Ldef/cdx;->aUH()Ldef/cdx;

    move-result-object v2

    iput-object v2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 292
    invoke-static {v0}, Ldef/cdy;->b(Ldef/cdx;)V

    goto :goto_0

    .line 294
    :cond_0
    iput v4, v0, Ldef/cdx;->pos:I

    :goto_0
    return v1

    .line 280
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "size == 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readByteString()Ldef/cdi;
    .locals 2

    .line 540
    new-instance v0, Ldef/cdi;

    invoke-virtual {p0}, Ldef/cdf;->ap()[B

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/cdi;-><init>([B)V

    return-object v0
.end method

.method public readFully([B)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 790
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 791
    array-length v1, p1

    sub-int/2addr v1, v0

    invoke-virtual {p0, p1, v0, v1}, Ldef/cdf;->read([BII)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    add-int/2addr v0, v1

    goto :goto_0

    .line 792
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_1
    return-void
.end method

.method public readInt()I
    .locals 8

    .line 348
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x4

    cmp-long v4, v0, v2

    if-ltz v4, :cond_2

    .line 350
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 351
    iget v1, v0, Ldef/cdx;->pos:I

    .line 352
    iget v4, v0, Ldef/cdx;->limit:I

    sub-int v5, v4, v1

    const/4 v6, 0x4

    if-ge v5, v6, :cond_0

    .line 356
    invoke-virtual {p0}, Ldef/cdf;->readByte()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    .line 357
    invoke-virtual {p0}, Ldef/cdf;->readByte()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    .line 358
    invoke-virtual {p0}, Ldef/cdf;->readByte()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    .line 359
    invoke-virtual {p0}, Ldef/cdf;->readByte()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0

    .line 362
    :cond_0
    iget-object v5, v0, Ldef/cdx;->data:[B

    add-int/lit8 v6, v1, 0x1

    .line 363
    aget-byte v1, v5, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    add-int/lit8 v7, v6, 0x1

    aget-byte v6, v5, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x10

    or-int/2addr v1, v6

    add-int/lit8 v6, v7, 0x1

    aget-byte v7, v5, v7

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v1, v7

    add-int/lit8 v7, v6, 0x1

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v1, v5

    .line 367
    iget-wide v5, p0, Ldef/cdf;->size:J

    sub-long/2addr v5, v2

    iput-wide v5, p0, Ldef/cdf;->size:J

    if-ne v7, v4, :cond_1

    .line 370
    invoke-virtual {v0}, Ldef/cdx;->aUH()Ldef/cdx;

    move-result-object v2

    iput-object v2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 371
    invoke-static {v0}, Ldef/cdy;->b(Ldef/cdx;)V

    goto :goto_0

    .line 373
    :cond_1
    iput v7, v0, Ldef/cdx;->pos:I

    :goto_0
    return v1

    .line 348
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "size < 4: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Ldef/cdf;->size:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readLong()J
    .locals 15

    .line 380
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x8

    cmp-long v4, v0, v2

    if-ltz v4, :cond_2

    .line 382
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 383
    iget v1, v0, Ldef/cdx;->pos:I

    .line 384
    iget v4, v0, Ldef/cdx;->limit:I

    sub-int v5, v4, v1

    const/16 v6, 0x20

    const/16 v7, 0x8

    if-ge v5, v7, :cond_0

    .line 388
    invoke-virtual {p0}, Ldef/cdf;->readInt()I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    shl-long/2addr v0, v6

    .line 389
    invoke-virtual {p0}, Ldef/cdf;->readInt()I

    move-result v4

    int-to-long v4, v4

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0

    .line 392
    :cond_0
    iget-object v5, v0, Ldef/cdx;->data:[B

    add-int/lit8 v8, v1, 0x1

    .line 393
    aget-byte v1, v5, v1

    int-to-long v9, v1

    const-wide/16 v11, 0xff

    and-long/2addr v9, v11

    const/16 v1, 0x38

    shl-long/2addr v9, v1

    add-int/lit8 v1, v8, 0x1

    aget-byte v8, v5, v8

    int-to-long v13, v8

    and-long/2addr v13, v11

    const/16 v8, 0x30

    shl-long/2addr v13, v8

    or-long/2addr v9, v13

    add-int/lit8 v8, v1, 0x1

    aget-byte v1, v5, v1

    int-to-long v13, v1

    and-long/2addr v13, v11

    const/16 v1, 0x28

    shl-long/2addr v13, v1

    or-long/2addr v9, v13

    add-int/lit8 v1, v8, 0x1

    aget-byte v8, v5, v8

    int-to-long v13, v8

    and-long/2addr v13, v11

    shl-long/2addr v13, v6

    or-long/2addr v9, v13

    add-int/lit8 v6, v1, 0x1

    aget-byte v1, v5, v1

    int-to-long v13, v1

    and-long/2addr v13, v11

    const/16 v1, 0x18

    shl-long/2addr v13, v1

    or-long/2addr v9, v13

    add-int/lit8 v1, v6, 0x1

    aget-byte v6, v5, v6

    int-to-long v13, v6

    and-long/2addr v13, v11

    const/16 v6, 0x10

    shl-long/2addr v13, v6

    or-long/2addr v9, v13

    add-int/lit8 v6, v1, 0x1

    aget-byte v1, v5, v1

    int-to-long v13, v1

    and-long/2addr v13, v11

    shl-long v7, v13, v7

    or-long/2addr v7, v9

    add-int/lit8 v1, v6, 0x1

    aget-byte v5, v5, v6

    int-to-long v5, v5

    and-long/2addr v5, v11

    or-long/2addr v5, v7

    .line 401
    iget-wide v7, p0, Ldef/cdf;->size:J

    sub-long/2addr v7, v2

    iput-wide v7, p0, Ldef/cdf;->size:J

    if-ne v1, v4, :cond_1

    .line 404
    invoke-virtual {v0}, Ldef/cdx;->aUH()Ldef/cdx;

    move-result-object v1

    iput-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 405
    invoke-static {v0}, Ldef/cdy;->b(Ldef/cdx;)V

    goto :goto_0

    .line 407
    :cond_1
    iput v1, v0, Ldef/cdx;->pos:I

    :goto_0
    return-wide v5

    .line 380
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "size < 8: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Ldef/cdf;->size:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readShort()S
    .locals 8

    .line 319
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x2

    cmp-long v4, v0, v2

    if-ltz v4, :cond_2

    .line 321
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 322
    iget v1, v0, Ldef/cdx;->pos:I

    .line 323
    iget v4, v0, Ldef/cdx;->limit:I

    sub-int v5, v4, v1

    const/4 v6, 0x2

    if-ge v5, v6, :cond_0

    .line 327
    invoke-virtual {p0}, Ldef/cdf;->readByte()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    .line 328
    invoke-virtual {p0}, Ldef/cdf;->readByte()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    int-to-short v0, v0

    return v0

    .line 332
    :cond_0
    iget-object v5, v0, Ldef/cdx;->data:[B

    add-int/lit8 v6, v1, 0x1

    .line 333
    aget-byte v1, v5, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    add-int/lit8 v7, v6, 0x1

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v1, v5

    .line 335
    iget-wide v5, p0, Ldef/cdf;->size:J

    sub-long/2addr v5, v2

    iput-wide v5, p0, Ldef/cdf;->size:J

    if-ne v7, v4, :cond_1

    .line 338
    invoke-virtual {v0}, Ldef/cdx;->aUH()Ldef/cdx;

    move-result-object v2

    iput-object v2, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 339
    invoke-static {v0}, Ldef/cdy;->b(Ldef/cdx;)V

    goto :goto_0

    .line 341
    :cond_1
    iput v7, v0, Ldef/cdx;->pos:I

    :goto_0
    int-to-short v0, v1

    return v0

    .line 319
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "size < 2: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Ldef/cdf;->size:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public synthetic sA(I)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1}, Ldef/cdf;->st(I)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public synthetic sB(I)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1}, Ldef/cdf;->ss(I)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public synthetic sC(I)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1}, Ldef/cdf;->sr(I)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public synthetic sD(I)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1}, Ldef/cdf;->sq(I)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public sha1()Ldef/cdi;
    .locals 1

    const-string v0, "SHA-1"

    .line 1607
    invoke-direct {p0, v0}, Ldef/cdf;->oV(Ljava/lang/String;)Ldef/cdi;

    move-result-object v0

    return-object v0
.end method

.method public sha256()Ldef/cdi;
    .locals 1

    const-string v0, "SHA-256"

    .line 1612
    invoke-direct {p0, v0}, Ldef/cdf;->oV(Ljava/lang/String;)Ldef/cdi;

    move-result-object v0

    return-object v0
.end method

.method public sha512()Ldef/cdi;
    .locals 1

    const-string v0, "SHA-512"

    .line 1617
    invoke-direct {p0, v0}, Ldef/cdf;->oV(Ljava/lang/String;)Ldef/cdi;

    move-result-object v0

    return-object v0
.end method

.method public size()J
    .locals 2

    .line 67
    iget-wide v0, p0, Ldef/cdf;->size:J

    return-wide v0
.end method

.method public sq(I)Ldef/cdf;
    .locals 3

    const/16 v0, 0x80

    if-ge p1, v0, :cond_0

    .line 953
    invoke-virtual {p0, p1}, Ldef/cdf;->sr(I)Ldef/cdf;

    goto :goto_0

    :cond_0
    const/16 v1, 0x800

    const/16 v2, 0x3f

    if-ge p1, v1, :cond_1

    shr-int/lit8 v1, p1, 0x6

    or-int/lit16 v1, v1, 0xc0

    .line 957
    invoke-virtual {p0, v1}, Ldef/cdf;->sr(I)Ldef/cdf;

    and-int/2addr p1, v2

    or-int/2addr p1, v0

    .line 958
    invoke-virtual {p0, p1}, Ldef/cdf;->sr(I)Ldef/cdf;

    goto :goto_0

    :cond_1
    const/high16 v1, 0x10000

    if-ge p1, v1, :cond_3

    const v1, 0xd800

    if-lt p1, v1, :cond_2

    const v1, 0xdfff

    if-gt p1, v1, :cond_2

    .line 963
    invoke-virtual {p0, v2}, Ldef/cdf;->sr(I)Ldef/cdf;

    goto :goto_0

    :cond_2
    shr-int/lit8 v1, p1, 0xc

    or-int/lit16 v1, v1, 0xe0

    .line 966
    invoke-virtual {p0, v1}, Ldef/cdf;->sr(I)Ldef/cdf;

    shr-int/lit8 v1, p1, 0x6

    and-int/2addr v1, v2

    or-int/2addr v1, v0

    .line 967
    invoke-virtual {p0, v1}, Ldef/cdf;->sr(I)Ldef/cdf;

    and-int/2addr p1, v2

    or-int/2addr p1, v0

    .line 968
    invoke-virtual {p0, p1}, Ldef/cdf;->sr(I)Ldef/cdf;

    goto :goto_0

    :cond_3
    const v1, 0x10ffff

    if-gt p1, v1, :cond_4

    shr-int/lit8 v1, p1, 0x12

    or-int/lit16 v1, v1, 0xf0

    .line 973
    invoke-virtual {p0, v1}, Ldef/cdf;->sr(I)Ldef/cdf;

    shr-int/lit8 v1, p1, 0xc

    and-int/2addr v1, v2

    or-int/2addr v1, v0

    .line 974
    invoke-virtual {p0, v1}, Ldef/cdf;->sr(I)Ldef/cdf;

    shr-int/lit8 v1, p1, 0x6

    and-int/2addr v1, v2

    or-int/2addr v1, v0

    .line 975
    invoke-virtual {p0, v1}, Ldef/cdf;->sr(I)Ldef/cdf;

    and-int/2addr p1, v2

    or-int/2addr p1, v0

    .line 976
    invoke-virtual {p0, p1}, Ldef/cdf;->sr(I)Ldef/cdf;

    :goto_0
    return-object p0

    .line 979
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected code point: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 980
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public sr(I)Ldef/cdf;
    .locals 4

    const/4 v0, 0x1

    .line 1069
    invoke-virtual {p0, v0}, Ldef/cdf;->sw(I)Ldef/cdx;

    move-result-object v0

    .line 1070
    iget-object v1, v0, Ldef/cdx;->data:[B

    iget v2, v0, Ldef/cdx;->limit:I

    add-int/lit8 v3, v2, 0x1

    iput v3, v0, Ldef/cdx;->limit:I

    int-to-byte p1, p1

    aput-byte p1, v1, v2

    .line 1071
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Ldef/cdf;->size:J

    return-object p0
.end method

.method public ss(I)Ldef/cdf;
    .locals 5

    const/4 v0, 0x2

    .line 1076
    invoke-virtual {p0, v0}, Ldef/cdf;->sw(I)Ldef/cdx;

    move-result-object v0

    .line 1077
    iget-object v1, v0, Ldef/cdx;->data:[B

    .line 1078
    iget v2, v0, Ldef/cdx;->limit:I

    add-int/lit8 v3, v2, 0x1

    ushr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    .line 1079
    aput-byte v4, v1, v2

    add-int/lit8 v2, v3, 0x1

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    .line 1080
    aput-byte p1, v1, v3

    .line 1081
    iput v2, v0, Ldef/cdx;->limit:I

    .line 1082
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x2

    add-long/2addr v0, v2

    iput-wide v0, p0, Ldef/cdf;->size:J

    return-object p0
.end method

.method public st(I)Ldef/cdf;
    .locals 0

    int-to-short p1, p1

    .line 1087
    invoke-static {p1}, Ldef/cee;->v(S)S

    move-result p1

    invoke-virtual {p0, p1}, Ldef/cdf;->ss(I)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public su(I)Ldef/cdf;
    .locals 5

    const/4 v0, 0x4

    .line 1091
    invoke-virtual {p0, v0}, Ldef/cdf;->sw(I)Ldef/cdx;

    move-result-object v0

    .line 1092
    iget-object v1, v0, Ldef/cdx;->data:[B

    .line 1093
    iget v2, v0, Ldef/cdx;->limit:I

    add-int/lit8 v3, v2, 0x1

    ushr-int/lit8 v4, p1, 0x18

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    .line 1094
    aput-byte v4, v1, v2

    add-int/lit8 v2, v3, 0x1

    ushr-int/lit8 v4, p1, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    .line 1095
    aput-byte v4, v1, v3

    add-int/lit8 v3, v2, 0x1

    ushr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    .line 1096
    aput-byte v4, v1, v2

    add-int/lit8 v2, v3, 0x1

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    .line 1097
    aput-byte p1, v1, v3

    .line 1098
    iput v2, v0, Ldef/cdx;->limit:I

    .line 1099
    iget-wide v0, p0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x4

    add-long/2addr v0, v2

    iput-wide v0, p0, Ldef/cdf;->size:J

    return-object p0
.end method

.method public sv(I)Ldef/cdf;
    .locals 0

    .line 1104
    invoke-static {p1}, Ldef/cee;->sI(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ldef/cdf;->su(I)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method sw(I)Ldef/cdx;
    .locals 3

    const/4 v0, 0x1

    if-lt p1, v0, :cond_3

    const/16 v0, 0x2000

    if-gt p1, v0, :cond_3

    .line 1210
    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-nez v1, :cond_0

    .line 1211
    invoke-static {}, Ldef/cdy;->aUJ()Ldef/cdx;

    move-result-object p1

    iput-object p1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 1212
    iget-object p1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iput-object v1, v0, Ldef/cdx;->dZe:Ldef/cdx;

    iput-object v1, p1, Ldef/cdx;->dZd:Ldef/cdx;

    return-object v1

    .line 1215
    :cond_0
    iget-object v1, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object v1, v1, Ldef/cdx;->dZe:Ldef/cdx;

    .line 1216
    iget v2, v1, Ldef/cdx;->limit:I

    add-int/2addr v2, p1

    if-gt v2, v0, :cond_1

    iget-boolean p1, v1, Ldef/cdx;->dZc:Z

    if-nez p1, :cond_2

    .line 1217
    :cond_1
    invoke-static {}, Ldef/cdy;->aUJ()Ldef/cdx;

    move-result-object p1

    invoke-virtual {v1, p1}, Ldef/cdx;->a(Ldef/cdx;)Ldef/cdx;

    move-result-object v1

    :cond_2
    return-object v1

    .line 1208
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public sx(I)Ldef/cdi;
    .locals 1

    if-nez p1, :cond_0

    .line 1748
    sget-object p1, Ldef/cdi;->EMPTY:Ldef/cdi;

    return-object p1

    .line 1749
    :cond_0
    new-instance v0, Ldef/cdz;

    invoke-direct {v0, p0, p1}, Ldef/cdz;-><init>(Ldef/cdf;I)V

    return-object v0
.end method

.method public synthetic sy(I)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1}, Ldef/cdf;->sv(I)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public synthetic sz(I)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1}, Ldef/cdf;->su(I)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method

.method public timeout()Ldef/cec;
    .locals 1

    .line 1586
    sget-object v0, Ldef/cec;->NONE:Ldef/cec;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 1719
    invoke-virtual {p0}, Ldef/cdf;->aUo()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cdi;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public v(B)J
    .locals 6

    const-wide/16 v2, 0x0

    const-wide v4, 0x7fffffffffffffffL

    move-object v0, p0

    move v1, p1

    .line 1323
    invoke-virtual/range {v0 .. v5}, Ldef/cdf;->a(BJJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public write(Ljava/nio/ByteBuffer;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 1034
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    move v1, v0

    :goto_0
    if-lez v1, :cond_0

    const/4 v2, 0x1

    .line 1037
    invoke-virtual {p0, v2}, Ldef/cdf;->sw(I)Ldef/cdx;

    move-result-object v2

    .line 1039
    iget v3, v2, Ldef/cdx;->limit:I

    rsub-int v3, v3, 0x2000

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 1040
    iget-object v4, v2, Ldef/cdx;->data:[B

    iget v5, v2, Ldef/cdx;->limit:I

    invoke-virtual {p1, v4, v5, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    sub-int/2addr v1, v3

    .line 1043
    iget v4, v2, Ldef/cdx;->limit:I

    add-int/2addr v4, v3

    iput v4, v2, Ldef/cdx;->limit:I

    goto :goto_0

    .line 1046
    :cond_0
    iget-wide v1, p0, Ldef/cdf;->size:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Ldef/cdf;->size:J

    return v0

    .line 1032
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "source == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public write(Ldef/cdf;J)V
    .locals 6

    if-eqz p1, :cond_7

    if-eq p1, p0, :cond_6

    .line 1275
    iget-wide v0, p1, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Ldef/cee;->checkOffsetAndCount(JJJ)V

    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_5

    .line 1279
    iget-object v0, p1, Ldef/cdf;->dYu:Ldef/cdx;

    iget v0, v0, Ldef/cdx;->limit:I

    iget-object v1, p1, Ldef/cdf;->dYu:Ldef/cdx;

    iget v1, v1, Ldef/cdx;->pos:I

    sub-int/2addr v0, v1

    int-to-long v0, v0

    cmp-long v2, p2, v0

    if-gez v2, :cond_3

    .line 1280
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object v0, v0, Ldef/cdx;->dZe:Ldef/cdx;

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_2

    .line 1281
    iget-boolean v1, v0, Ldef/cdx;->dZc:Z

    if-eqz v1, :cond_2

    iget v1, v0, Ldef/cdx;->limit:I

    int-to-long v1, v1

    add-long/2addr v1, p2

    iget-boolean v3, v0, Ldef/cdx;->dZb:Z

    if-eqz v3, :cond_1

    const/4 v3, 0x0

    goto :goto_2

    .line 1282
    :cond_1
    iget v3, v0, Ldef/cdx;->pos:I

    :goto_2
    int-to-long v3, v3

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x2000

    cmp-long v5, v1, v3

    if-gtz v5, :cond_2

    .line 1284
    iget-object v1, p1, Ldef/cdf;->dYu:Ldef/cdx;

    long-to-int v2, p2

    invoke-virtual {v1, v0, v2}, Ldef/cdx;->a(Ldef/cdx;I)V

    .line 1285
    iget-wide v0, p1, Ldef/cdf;->size:J

    sub-long/2addr v0, p2

    iput-wide v0, p1, Ldef/cdf;->size:J

    .line 1286
    iget-wide v0, p0, Ldef/cdf;->size:J

    add-long/2addr v0, p2

    iput-wide v0, p0, Ldef/cdf;->size:J

    return-void

    .line 1291
    :cond_2
    iget-object v0, p1, Ldef/cdf;->dYu:Ldef/cdx;

    long-to-int v1, p2

    invoke-virtual {v0, v1}, Ldef/cdx;->sG(I)Ldef/cdx;

    move-result-object v0

    iput-object v0, p1, Ldef/cdf;->dYu:Ldef/cdx;

    .line 1296
    :cond_3
    iget-object v0, p1, Ldef/cdf;->dYu:Ldef/cdx;

    .line 1297
    iget v1, v0, Ldef/cdx;->limit:I

    iget v2, v0, Ldef/cdx;->pos:I

    sub-int/2addr v1, v2

    int-to-long v1, v1

    .line 1298
    invoke-virtual {v0}, Ldef/cdx;->aUH()Ldef/cdx;

    move-result-object v3

    iput-object v3, p1, Ldef/cdf;->dYu:Ldef/cdx;

    .line 1299
    iget-object v3, p0, Ldef/cdf;->dYu:Ldef/cdx;

    if-nez v3, :cond_4

    .line 1300
    iput-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    .line 1301
    iget-object v0, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object v3, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object v4, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iput-object v4, v3, Ldef/cdx;->dZe:Ldef/cdx;

    iput-object v4, v0, Ldef/cdx;->dZd:Ldef/cdx;

    goto :goto_3

    .line 1303
    :cond_4
    iget-object v3, p0, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object v3, v3, Ldef/cdx;->dZe:Ldef/cdx;

    .line 1304
    invoke-virtual {v3, v0}, Ldef/cdx;->a(Ldef/cdx;)Ldef/cdx;

    move-result-object v0

    .line 1305
    invoke-virtual {v0}, Ldef/cdx;->aUI()V

    .line 1307
    :goto_3
    iget-wide v3, p1, Ldef/cdf;->size:J

    sub-long/2addr v3, v1

    iput-wide v3, p1, Ldef/cdf;->size:J

    .line 1308
    iget-wide v3, p0, Ldef/cdf;->size:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Ldef/cdf;->size:J

    sub-long/2addr p2, v1

    goto/16 :goto_0

    :cond_5
    return-void

    .line 1274
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "source == this"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1273
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "source == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public y(Ljava/lang/String;II)Ldef/cdf;
    .locals 7

    if-eqz p1, :cond_d

    if-ltz p2, :cond_c

    if-lt p3, p2, :cond_b

    .line 880
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gt p3, v0, :cond_a

    :goto_0
    if-ge p2, p3, :cond_9

    .line 887
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x80

    if-ge v0, v1, :cond_2

    const/4 v2, 0x1

    .line 890
    invoke-virtual {p0, v2}, Ldef/cdf;->sw(I)Ldef/cdx;

    move-result-object v2

    .line 891
    iget-object v3, v2, Ldef/cdx;->data:[B

    .line 892
    iget v4, v2, Ldef/cdx;->limit:I

    sub-int/2addr v4, p2

    rsub-int v5, v4, 0x2000

    .line 893
    invoke-static {p3, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    add-int/lit8 v6, p2, 0x1

    add-int/2addr p2, v4

    int-to-byte v0, v0

    .line 896
    aput-byte v0, v3, p2

    :goto_1
    if-ge v6, v5, :cond_1

    .line 901
    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result p2

    if-lt p2, v1, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v0, v6, 0x1

    add-int/2addr v6, v4

    int-to-byte p2, p2

    .line 903
    aput-byte p2, v3, v6

    move v6, v0

    goto :goto_1

    :cond_1
    :goto_2
    add-int/2addr v4, v6

    .line 906
    iget p2, v2, Ldef/cdx;->limit:I

    sub-int/2addr v4, p2

    .line 907
    iget p2, v2, Ldef/cdx;->limit:I

    add-int/2addr p2, v4

    iput p2, v2, Ldef/cdx;->limit:I

    .line 908
    iget-wide v0, p0, Ldef/cdf;->size:J

    int-to-long v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Ldef/cdf;->size:J

    move p2, v6

    goto :goto_0

    :cond_2
    const/16 v2, 0x800

    if-ge v0, v2, :cond_3

    shr-int/lit8 v2, v0, 0x6

    or-int/lit16 v2, v2, 0xc0

    .line 912
    invoke-virtual {p0, v2}, Ldef/cdf;->sr(I)Ldef/cdf;

    and-int/lit8 v0, v0, 0x3f

    or-int/2addr v0, v1

    .line 913
    invoke-virtual {p0, v0}, Ldef/cdf;->sr(I)Ldef/cdf;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_3
    const v2, 0xd800

    const/16 v3, 0x3f

    if-lt v0, v2, :cond_8

    const v2, 0xdfff

    if-le v0, v2, :cond_4

    goto :goto_5

    :cond_4
    add-int/lit8 v4, p2, 0x1

    if-ge v4, p3, :cond_5

    .line 926
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    goto :goto_3

    :cond_5
    const/4 v5, 0x0

    :goto_3
    const v6, 0xdbff

    if-gt v0, v6, :cond_7

    const v6, 0xdc00

    if-lt v5, v6, :cond_7

    if-le v5, v2, :cond_6

    goto :goto_4

    :cond_6
    const/high16 v2, 0x10000

    const v4, -0xd801

    and-int/2addr v0, v4

    shl-int/lit8 v0, v0, 0xa

    const v4, -0xdc01

    and-int/2addr v4, v5

    or-int/2addr v0, v4

    add-int/2addr v0, v2

    shr-int/lit8 v2, v0, 0x12

    or-int/lit16 v2, v2, 0xf0

    .line 939
    invoke-virtual {p0, v2}, Ldef/cdf;->sr(I)Ldef/cdf;

    shr-int/lit8 v2, v0, 0xc

    and-int/2addr v2, v3

    or-int/2addr v2, v1

    .line 940
    invoke-virtual {p0, v2}, Ldef/cdf;->sr(I)Ldef/cdf;

    shr-int/lit8 v2, v0, 0x6

    and-int/2addr v2, v3

    or-int/2addr v2, v1

    .line 941
    invoke-virtual {p0, v2}, Ldef/cdf;->sr(I)Ldef/cdf;

    and-int/2addr v0, v3

    or-int/2addr v0, v1

    .line 942
    invoke-virtual {p0, v0}, Ldef/cdf;->sr(I)Ldef/cdf;

    add-int/lit8 p2, p2, 0x2

    goto/16 :goto_0

    .line 928
    :cond_7
    :goto_4
    invoke-virtual {p0, v3}, Ldef/cdf;->sr(I)Ldef/cdf;

    move p2, v4

    goto/16 :goto_0

    :cond_8
    :goto_5
    shr-int/lit8 v2, v0, 0xc

    or-int/lit16 v2, v2, 0xe0

    .line 918
    invoke-virtual {p0, v2}, Ldef/cdf;->sr(I)Ldef/cdf;

    shr-int/lit8 v2, v0, 0x6

    and-int/2addr v2, v3

    or-int/2addr v2, v1

    .line 919
    invoke-virtual {p0, v2}, Ldef/cdf;->sr(I)Ldef/cdf;

    and-int/lit8 v0, v0, 0x3f

    or-int/2addr v0, v1

    .line 920
    invoke-virtual {p0, v0}, Ldef/cdf;->sr(I)Ldef/cdf;

    add-int/lit8 p2, p2, 0x1

    goto/16 :goto_0

    :cond_9
    return-object p0

    .line 881
    :cond_a
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "endIndex > string.length: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " > "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 882
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 878
    :cond_b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "endIndex < beginIndex: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " < "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 876
    :cond_c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "beginIndex < 0: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 875
    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "string == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public synthetic z(Ljava/lang/String;II)Ldef/cdg;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1, p2, p3}, Ldef/cdf;->y(Ljava/lang/String;II)Ldef/cdf;

    move-result-object p1

    return-object p1
.end method
