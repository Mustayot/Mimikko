.class final Ldef/cdz;
.super Ldef/cdi;
.source "SegmentedByteString.java"


# instance fields
.field final transient directory:[I

.field final transient segments:[[B


# direct methods
.method constructor <init>(Ldef/cdf;I)V
    .locals 7

    const/4 v0, 0x0

    .line 57
    invoke-direct {p0, v0}, Ldef/cdi;-><init>([B)V

    .line 58
    iget-wide v1, p1, Ldef/cdf;->size:J

    int-to-long v5, p2

    const-wide/16 v3, 0x0

    invoke-static/range {v1 .. v6}, Ldef/cee;->checkOffsetAndCount(JJJ)V

    .line 63
    iget-object v0, p1, Ldef/cdf;->dYu:Ldef/cdx;

    const/4 v1, 0x0

    move-object v2, v0

    const/4 v0, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v0, p2, :cond_1

    .line 64
    iget v4, v2, Ldef/cdx;->limit:I

    iget v5, v2, Ldef/cdx;->pos:I

    if-eq v4, v5, :cond_0

    .line 67
    iget v4, v2, Ldef/cdx;->limit:I

    iget v5, v2, Ldef/cdx;->pos:I

    sub-int/2addr v4, v5

    add-int/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    .line 63
    iget-object v2, v2, Ldef/cdx;->dZd:Ldef/cdx;

    goto :goto_0

    .line 65
    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    const-string p2, "s.limit == s.pos"

    invoke-direct {p1, p2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    .line 72
    :cond_1
    new-array v0, v3, [[B

    iput-object v0, p0, Ldef/cdz;->segments:[[B

    mul-int/lit8 v3, v3, 0x2

    .line 73
    new-array v0, v3, [I

    iput-object v0, p0, Ldef/cdz;->directory:[I

    .line 76
    iget-object p1, p1, Ldef/cdf;->dYu:Ldef/cdx;

    move-object v0, p1

    const/4 p1, 0x0

    :goto_1
    if-ge v1, p2, :cond_3

    .line 77
    iget-object v2, p0, Ldef/cdz;->segments:[[B

    iget-object v3, v0, Ldef/cdx;->data:[B

    aput-object v3, v2, p1

    .line 78
    iget v2, v0, Ldef/cdx;->limit:I

    iget v3, v0, Ldef/cdx;->pos:I

    sub-int/2addr v2, v3

    add-int/2addr v1, v2

    if-le v1, p2, :cond_2

    move v1, p2

    .line 82
    :cond_2
    iget-object v2, p0, Ldef/cdz;->directory:[I

    aput v1, v2, p1

    .line 83
    iget-object v2, p0, Ldef/cdz;->directory:[I

    iget-object v3, p0, Ldef/cdz;->segments:[[B

    array-length v3, v3

    add-int/2addr v3, p1

    iget v4, v0, Ldef/cdx;->pos:I

    aput v4, v2, v3

    const/4 v2, 0x1

    .line 84
    iput-boolean v2, v0, Ldef/cdx;->dZb:Z

    add-int/lit8 p1, p1, 0x1

    .line 76
    iget-object v0, v0, Ldef/cdx;->dZd:Ldef/cdx;

    goto :goto_1

    :cond_3
    return-void
.end method

.method private aUK()Ldef/cdi;
    .locals 2

    .line 257
    new-instance v0, Ldef/cdi;

    invoke-virtual {p0}, Ldef/cdz;->toByteArray()[B

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/cdi;-><init>([B)V

    return-object v0
.end method

.method private sH(I)I
    .locals 3

    .line 156
    iget-object v0, p0, Ldef/cdz;->directory:[I

    iget-object v1, p0, Ldef/cdz;->segments:[[B

    array-length v1, v1

    add-int/lit8 p1, p1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, p1}, Ljava/util/Arrays;->binarySearch([IIII)I

    move-result p1

    if-ltz p1, :cond_0

    goto :goto_0

    :cond_0
    xor-int/lit8 p1, p1, -0x1

    :goto_0
    return p1
.end method

.method private writeReplace()Ljava/lang/Object;
    .locals 1

    .line 296
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public asByteBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    .line 178
    invoke-virtual {p0}, Ldef/cdz;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public base64()Ljava/lang/String;
    .locals 1

    .line 98
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cdi;->base64()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public base64Url()Ljava/lang/String;
    .locals 1

    .line 134
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cdi;->base64Url()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 266
    :cond_0
    instance-of v1, p1, Ldef/cdi;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast p1, Ldef/cdi;

    .line 267
    invoke-virtual {p1}, Ldef/cdi;->size()I

    move-result v1

    invoke-virtual {p0}, Ldef/cdz;->size()I

    move-result v3

    if-ne v1, v3, :cond_1

    .line 268
    invoke-virtual {p0}, Ldef/cdz;->size()I

    move-result v1

    invoke-virtual {p0, v2, p1, v2, v1}, Ldef/cdz;->rangeEquals(ILdef/cdi;II)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getByte(I)B
    .locals 7

    .line 146
    iget-object v0, p0, Ldef/cdz;->directory:[I

    iget-object v1, p0, Ldef/cdz;->segments:[[B

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    int-to-long v1, v0

    int-to-long v3, p1

    const-wide/16 v5, 0x1

    invoke-static/range {v1 .. v6}, Ldef/cee;->checkOffsetAndCount(JJJ)V

    .line 147
    invoke-direct {p0, p1}, Ldef/cdz;->sH(I)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 148
    :cond_0
    iget-object v1, p0, Ldef/cdz;->directory:[I

    add-int/lit8 v2, v0, -0x1

    aget v1, v1, v2

    .line 149
    :goto_0
    iget-object v2, p0, Ldef/cdz;->directory:[I

    iget-object v3, p0, Ldef/cdz;->segments:[[B

    array-length v3, v3

    add-int/2addr v3, v0

    aget v2, v2, v3

    .line 150
    iget-object v3, p0, Ldef/cdz;->segments:[[B

    aget-object v0, v3, v0

    sub-int/2addr p1, v1

    add-int/2addr p1, v2

    aget-byte p1, v0, p1

    return p1
.end method

.method public hashCode()I
    .locals 8

    .line 272
    iget v0, p0, Ldef/cdz;->hashCode:I

    if-eqz v0, :cond_0

    return v0

    .line 278
    :cond_0
    iget-object v0, p0, Ldef/cdz;->segments:[[B

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    :goto_0
    if-ge v1, v0, :cond_2

    .line 279
    iget-object v4, p0, Ldef/cdz;->segments:[[B

    aget-object v4, v4, v1

    .line 280
    iget-object v5, p0, Ldef/cdz;->directory:[I

    add-int v6, v0, v1

    aget v5, v5, v6

    .line 281
    iget-object v6, p0, Ldef/cdz;->directory:[I

    aget v6, v6, v1

    sub-int v2, v6, v2

    add-int/2addr v2, v5

    :goto_1
    if-ge v5, v2, :cond_1

    mul-int/lit8 v3, v3, 0x1f

    .line 284
    aget-byte v7, v4, v5

    add-int/2addr v3, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    move v2, v6

    goto :goto_0

    .line 288
    :cond_2
    iput v3, p0, Ldef/cdz;->hashCode:I

    return v3
.end method

.method public hex()Ljava/lang/String;
    .locals 1

    .line 102
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cdi;->hex()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hmacSha1(Ldef/cdi;)Ldef/cdi;
    .locals 1

    .line 126
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/cdi;->hmacSha1(Ldef/cdi;)Ldef/cdi;

    move-result-object p1

    return-object p1
.end method

.method public hmacSha256(Ldef/cdi;)Ldef/cdi;
    .locals 1

    .line 130
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/cdi;->hmacSha256(Ldef/cdi;)Ldef/cdi;

    move-result-object p1

    return-object p1
.end method

.method public indexOf([BI)I
    .locals 1

    .line 248
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ldef/cdi;->indexOf([BI)I

    move-result p1

    return p1
.end method

.method internalArray()[B
    .locals 1

    .line 261
    invoke-virtual {p0}, Ldef/cdz;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method public lastIndexOf([BI)I
    .locals 1

    .line 252
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ldef/cdi;->lastIndexOf([BI)I

    move-result p1

    return p1
.end method

.method public md5()Ldef/cdi;
    .locals 1

    .line 114
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cdi;->md5()Ldef/cdi;

    move-result-object v0

    return-object v0
.end method

.method public rangeEquals(ILdef/cdi;II)Z
    .locals 6

    const/4 v0, 0x0

    if-ltz p1, :cond_4

    .line 211
    invoke-virtual {p0}, Ldef/cdz;->size()I

    move-result v1

    sub-int/2addr v1, p4

    if-le p1, v1, :cond_0

    goto :goto_2

    .line 213
    :cond_0
    invoke-direct {p0, p1}, Ldef/cdz;->sH(I)I

    move-result v1

    :goto_0
    if-lez p4, :cond_3

    if-nez v1, :cond_1

    const/4 v2, 0x0

    goto :goto_1

    .line 214
    :cond_1
    iget-object v2, p0, Ldef/cdz;->directory:[I

    add-int/lit8 v3, v1, -0x1

    aget v2, v2, v3

    .line 215
    :goto_1
    iget-object v3, p0, Ldef/cdz;->directory:[I

    aget v3, v3, v1

    sub-int/2addr v3, v2

    add-int/2addr v3, v2

    sub-int/2addr v3, p1

    .line 216
    invoke-static {p4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 217
    iget-object v4, p0, Ldef/cdz;->directory:[I

    iget-object v5, p0, Ldef/cdz;->segments:[[B

    array-length v5, v5

    add-int/2addr v5, v1

    aget v4, v4, v5

    sub-int v2, p1, v2

    add-int/2addr v2, v4

    .line 219
    iget-object v4, p0, Ldef/cdz;->segments:[[B

    aget-object v4, v4, v1

    invoke-virtual {p2, p3, v4, v2, v3}, Ldef/cdi;->rangeEquals(I[BII)Z

    move-result v2

    if-nez v2, :cond_2

    return v0

    :cond_2
    add-int/2addr p1, v3

    add-int/2addr p3, v3

    sub-int/2addr p4, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    return p1

    :cond_4
    :goto_2
    return v0
.end method

.method public rangeEquals(I[BII)Z
    .locals 6

    const/4 v0, 0x0

    if-ltz p1, :cond_4

    .line 228
    invoke-virtual {p0}, Ldef/cdz;->size()I

    move-result v1

    sub-int/2addr v1, p4

    if-gt p1, v1, :cond_4

    if-ltz p3, :cond_4

    array-length v1, p2

    sub-int/2addr v1, p4

    if-le p3, v1, :cond_0

    goto :goto_2

    .line 233
    :cond_0
    invoke-direct {p0, p1}, Ldef/cdz;->sH(I)I

    move-result v1

    :goto_0
    if-lez p4, :cond_3

    if-nez v1, :cond_1

    const/4 v2, 0x0

    goto :goto_1

    .line 234
    :cond_1
    iget-object v2, p0, Ldef/cdz;->directory:[I

    add-int/lit8 v3, v1, -0x1

    aget v2, v2, v3

    .line 235
    :goto_1
    iget-object v3, p0, Ldef/cdz;->directory:[I

    aget v3, v3, v1

    sub-int/2addr v3, v2

    add-int/2addr v3, v2

    sub-int/2addr v3, p1

    .line 236
    invoke-static {p4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 237
    iget-object v4, p0, Ldef/cdz;->directory:[I

    iget-object v5, p0, Ldef/cdz;->segments:[[B

    array-length v5, v5

    add-int/2addr v5, v1

    aget v4, v4, v5

    sub-int v2, p1, v2

    add-int/2addr v2, v4

    .line 239
    iget-object v4, p0, Ldef/cdz;->segments:[[B

    aget-object v4, v4, v1

    invoke-static {v4, v2, p2, p3, v3}, Ldef/cee;->a([BI[BII)Z

    move-result v2

    if-nez v2, :cond_2

    return v0

    :cond_2
    add-int/2addr p1, v3

    add-int/2addr p3, v3

    sub-int/2addr p4, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    return p1

    :cond_4
    :goto_2
    return v0
.end method

.method public sha1()Ldef/cdi;
    .locals 1

    .line 118
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cdi;->sha1()Ldef/cdi;

    move-result-object v0

    return-object v0
.end method

.method public sha256()Ldef/cdi;
    .locals 1

    .line 122
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cdi;->sha256()Ldef/cdi;

    move-result-object v0

    return-object v0
.end method

.method public size()I
    .locals 2

    .line 161
    iget-object v0, p0, Ldef/cdz;->directory:[I

    iget-object v1, p0, Ldef/cdz;->segments:[[B

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    return v0
.end method

.method public string(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 1

    .line 94
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/cdi;->string(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public substring(I)Ldef/cdi;
    .locals 1

    .line 138
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/cdi;->substring(I)Ldef/cdi;

    move-result-object p1

    return-object p1
.end method

.method public substring(II)Ldef/cdi;
    .locals 1

    .line 142
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ldef/cdi;->substring(II)Ldef/cdi;

    move-result-object p1

    return-object p1
.end method

.method public toAsciiLowercase()Ldef/cdi;
    .locals 1

    .line 106
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cdi;->toAsciiLowercase()Ldef/cdi;

    move-result-object v0

    return-object v0
.end method

.method public toAsciiUppercase()Ldef/cdi;
    .locals 1

    .line 110
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cdi;->toAsciiUppercase()Ldef/cdi;

    move-result-object v0

    return-object v0
.end method

.method public toByteArray()[B
    .locals 8

    .line 165
    iget-object v0, p0, Ldef/cdz;->directory:[I

    iget-object v1, p0, Ldef/cdz;->segments:[[B

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    new-array v0, v0, [B

    .line 167
    iget-object v1, p0, Ldef/cdz;->segments:[[B

    array-length v1, v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 168
    iget-object v4, p0, Ldef/cdz;->directory:[I

    add-int v5, v1, v2

    aget v4, v4, v5

    .line 169
    iget-object v5, p0, Ldef/cdz;->directory:[I

    aget v5, v5, v2

    .line 170
    iget-object v6, p0, Ldef/cdz;->segments:[[B

    aget-object v6, v6, v2

    sub-int v7, v5, v3

    invoke-static {v6, v4, v0, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    move v3, v5

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 292
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cdi;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public utf8()Ljava/lang/String;
    .locals 1

    .line 90
    invoke-direct {p0}, Ldef/cdz;->aUK()Ldef/cdi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cdi;->utf8()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method write(Ldef/cdf;)V
    .locals 11

    .line 194
    iget-object v0, p0, Ldef/cdz;->segments:[[B

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 195
    iget-object v3, p0, Ldef/cdz;->directory:[I

    add-int v4, v0, v1

    aget v7, v3, v4

    .line 196
    iget-object v3, p0, Ldef/cdz;->directory:[I

    aget v3, v3, v1

    .line 197
    new-instance v4, Ldef/cdx;

    iget-object v5, p0, Ldef/cdz;->segments:[[B

    aget-object v6, v5, v1

    add-int v5, v7, v3

    sub-int v8, v5, v2

    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object v5, v4

    invoke-direct/range {v5 .. v10}, Ldef/cdx;-><init>([BIIZZ)V

    .line 199
    iget-object v2, p1, Ldef/cdf;->dYu:Ldef/cdx;

    if-nez v2, :cond_0

    .line 200
    iput-object v4, v4, Ldef/cdx;->dZe:Ldef/cdx;

    iput-object v4, v4, Ldef/cdx;->dZd:Ldef/cdx;

    iput-object v4, p1, Ldef/cdf;->dYu:Ldef/cdx;

    goto :goto_1

    .line 202
    :cond_0
    iget-object v2, p1, Ldef/cdf;->dYu:Ldef/cdx;

    iget-object v2, v2, Ldef/cdx;->dZe:Ldef/cdx;

    invoke-virtual {v2, v4}, Ldef/cdx;->a(Ldef/cdx;)Ldef/cdx;

    :goto_1
    add-int/lit8 v1, v1, 0x1

    move v2, v3

    goto :goto_0

    .line 206
    :cond_1
    iget-wide v0, p1, Ldef/cdf;->size:J

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p1, Ldef/cdf;->size:J

    return-void
.end method

.method public write(Ljava/io/OutputStream;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 184
    iget-object v0, p0, Ldef/cdz;->segments:[[B

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 185
    iget-object v3, p0, Ldef/cdz;->directory:[I

    add-int v4, v0, v1

    aget v3, v3, v4

    .line 186
    iget-object v4, p0, Ldef/cdz;->directory:[I

    aget v4, v4, v1

    .line 187
    iget-object v5, p0, Ldef/cdz;->segments:[[B

    aget-object v5, v5, v1

    sub-int v2, v4, v2

    invoke-virtual {p1, v5, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    add-int/lit8 v1, v1, 0x1

    move v2, v4

    goto :goto_0

    :cond_0
    return-void

    .line 182
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "out == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
