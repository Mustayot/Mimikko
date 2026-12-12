.class final Ldef/cdw;
.super Ljava/lang/Object;
.source "RealBufferedSource.java"

# interfaces
.implements Ldef/cdh;


# instance fields
.field public final buffer:Ldef/cdf;

.field closed:Z

.field public final dYW:Ldef/ceb;


# direct methods
.method constructor <init>(Ldef/ceb;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ldef/cdf;

    invoke-direct {v0}, Ldef/cdf;-><init>()V

    iput-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    if-eqz p1, :cond_0

    .line 34
    iput-object p1, p0, Ldef/cdw;->dYW:Ldef/ceb;

    return-void

    .line 33
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "source == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public a(Ldef/cdt;)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    iget-boolean v0, p0, Ldef/cdw;->closed:Z

    if-nez v0, :cond_3

    .line 92
    :cond_0
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->b(Ldef/cdt;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    return v1

    .line 96
    :cond_1
    iget-object v2, p1, Ldef/cdt;->dYR:[Ldef/cdi;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Ldef/cdi;->size()I

    move-result v2

    int-to-long v2, v2

    .line 97
    iget-object v4, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v4, v4, Ldef/cdf;->size:J

    cmp-long v6, v2, v4

    if-gtz v6, :cond_2

    .line 98
    iget-object p1, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {p1, v2, v3}, Ldef/cdf;->dI(J)V

    return v0

    .line 103
    :cond_2
    iget-object v0, p0, Ldef/cdw;->dYW:Ldef/ceb;

    iget-object v2, p0, Ldef/cdw;->buffer:Ldef/cdf;

    const-wide/16 v3, 0x2000

    invoke-interface {v0, v2, v3, v4}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    return v1

    .line 89
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(BJJ)J
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 342
    iget-boolean v0, p0, Ldef/cdw;->closed:Z

    if-nez v0, :cond_5

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_4

    cmp-long v0, p4, p2

    if-ltz v0, :cond_4

    :goto_0
    const-wide/16 v7, -0x1

    cmp-long v0, p2, p4

    if-gez v0, :cond_3

    .line 349
    iget-object v1, p0, Ldef/cdw;->buffer:Ldef/cdf;

    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-virtual/range {v1 .. v6}, Ldef/cdf;->a(BJJ)J

    move-result-wide v0

    cmp-long v2, v0, v7

    if-eqz v2, :cond_0

    return-wide v0

    .line 354
    :cond_0
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v0, v0, Ldef/cdf;->size:J

    cmp-long v2, v0, p4

    if-gez v2, :cond_2

    .line 355
    iget-object v2, p0, Ldef/cdw;->dYW:Ldef/ceb;

    iget-object v3, p0, Ldef/cdw;->buffer:Ldef/cdf;

    const-wide/16 v4, 0x2000

    invoke-interface {v2, v3, v4, v5}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v2

    cmp-long v4, v2, v7

    if-nez v4, :cond_1

    goto :goto_1

    .line 358
    :cond_1
    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    goto :goto_0

    :cond_2
    :goto_1
    return-wide v7

    :cond_3
    return-wide v7

    .line 344
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 345
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    aput-object p2, v0, v1

    const/4 p2, 0x1

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    aput-object p3, v0, p2

    const-string p2, "fromIndex=%s toIndex=%s"

    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 342
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ldef/cdi;J)J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 368
    iget-boolean v0, p0, Ldef/cdw;->closed:Z

    if-nez v0, :cond_2

    .line 371
    :goto_0
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2, p3}, Ldef/cdf;->a(Ldef/cdi;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    return-wide v0

    .line 374
    :cond_0
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v0, v0, Ldef/cdf;->size:J

    .line 375
    iget-object v4, p0, Ldef/cdw;->dYW:Ldef/ceb;

    iget-object v5, p0, Ldef/cdw;->buffer:Ldef/cdf;

    const-wide/16 v6, 0x2000

    invoke-interface {v4, v5, v6, v7}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v4

    cmp-long v6, v4, v2

    if-nez v6, :cond_1

    return-wide v2

    .line 378
    :cond_1
    invoke-virtual {p1}, Ldef/cdi;->size()I

    move-result v2

    int-to-long v2, v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    goto :goto_0

    .line 368
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ldef/cea;)J
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_3

    const-wide/16 v0, 0x0

    move-wide v2, v0

    .line 173
    :cond_0
    :goto_0
    iget-object v4, p0, Ldef/cdw;->dYW:Ldef/ceb;

    iget-object v5, p0, Ldef/cdw;->buffer:Ldef/cdf;

    const-wide/16 v6, 0x2000

    invoke-interface {v4, v5, v6, v7}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v4

    const-wide/16 v6, -0x1

    cmp-long v8, v4, v6

    if-eqz v8, :cond_1

    .line 174
    iget-object v4, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v4}, Ldef/cdf;->aUc()J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-lez v6, :cond_0

    add-long/2addr v2, v4

    .line 177
    iget-object v6, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-interface {p1, v6, v4, v5}, Ldef/cea;->write(Ldef/cdf;J)V

    goto :goto_0

    .line 180
    :cond_1
    iget-object v4, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v4}, Ldef/cdf;->size()J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-lez v6, :cond_2

    .line 181
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->size()J

    move-result-wide v0

    add-long/2addr v2, v0

    .line 182
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-object v1, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v1}, Ldef/cdf;->size()J

    move-result-wide v4

    invoke-interface {p1, v0, v4, v5}, Ldef/cea;->write(Ldef/cdf;J)V

    :cond_2
    return-wide v2

    .line 170
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "sink == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(JLjava/nio/charset/Charset;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    invoke-virtual {p0, p1, p2}, Ldef/cdw;->dA(J)V

    if-eqz p3, :cond_0

    .line 207
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2, p3}, Ldef/cdf;->a(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 206
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "charset == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ldef/cdf;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    :try_start_0
    invoke-virtual {p0, p2, p3}, Ldef/cdw;->dA(J)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 166
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2, p3}, Ldef/cdf;->a(Ldef/cdf;J)V

    return-void

    :catch_0
    move-exception p2

    .line 163
    iget-object p3, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {p1, p3}, Ldef/cdf;->a(Ldef/ceb;)J

    .line 164
    throw p2
.end method

.method public a(JLdef/cdi;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 402
    invoke-virtual {p3}, Ldef/cdi;->size()I

    move-result v5

    const/4 v4, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Ldef/cdw;->a(JLdef/cdi;II)Z

    move-result p1

    return p1
.end method

.method public a(JLdef/cdi;II)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 408
    iget-boolean v0, p0, Ldef/cdw;->closed:Z

    if-nez v0, :cond_5

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    cmp-long v3, p1, v0

    if-ltz v3, :cond_4

    if-ltz p4, :cond_4

    if-ltz p5, :cond_4

    .line 413
    invoke-virtual {p3}, Ldef/cdi;->size()I

    move-result v0

    sub-int/2addr v0, p4

    if-ge v0, p5, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p5, :cond_3

    int-to-long v3, v0

    add-long/2addr v3, p1

    const-wide/16 v5, 0x1

    add-long/2addr v5, v3

    .line 418
    invoke-virtual {p0, v5, v6}, Ldef/cdw;->dB(J)Z

    move-result v1

    if-nez v1, :cond_1

    return v2

    .line 419
    :cond_1
    iget-object v1, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v1, v3, v4}, Ldef/cdf;->dC(J)B

    move-result v1

    add-int v3, p4, v0

    invoke-virtual {p3, v3}, Ldef/cdi;->getByte(I)B

    move-result v3

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    return p1

    :cond_4
    :goto_1
    return v2

    .line 408
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public aTW()Ldef/cdf;
    .locals 1

    .line 38
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    return-object v0
.end method

.method public aUa()Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    iget-boolean v0, p0, Ldef/cdw;->closed:Z

    if-nez v0, :cond_1

    .line 57
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->aUa()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/cdw;->dYW:Ldef/ceb;

    iget-object v1, p0, Ldef/cdw;->buffer:Ldef/cdf;

    const-wide/16 v2, 0x2000

    invoke-interface {v0, v1, v2, v3}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 56
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public aUb()Ljava/io/InputStream;
    .locals 1

    .line 425
    new-instance v0, Ldef/cdw$1;

    invoke-direct {v0, p0}, Ldef/cdw$1;-><init>(Ldef/cdw;)V

    return-object v0
.end method

.method public aUd()S
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x2

    .line 261
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V

    .line 262
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->aUd()S

    move-result v0

    return v0
.end method

.method public aUe()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x4

    .line 271
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V

    .line 272
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->aUe()I

    move-result v0

    return v0
.end method

.method public aUf()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x8

    .line 281
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V

    .line 282
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->aUf()J

    move-result-wide v0

    return-wide v0
.end method

.method public aUg()J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x1

    .line 286
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, v1, 0x1

    int-to-long v3, v2

    .line 288
    invoke-virtual {p0, v3, v4}, Ldef/cdw;->dB(J)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 289
    iget-object v3, p0, Ldef/cdw;->buffer:Ldef/cdf;

    int-to-long v4, v1

    invoke-virtual {v3, v4, v5}, Ldef/cdf;->dC(J)B

    move-result v3

    const/16 v4, 0x30

    if-lt v3, v4, :cond_0

    const/16 v4, 0x39

    if-le v3, v4, :cond_1

    :cond_0
    if-nez v1, :cond_2

    const/16 v4, 0x2d

    if-eq v3, v4, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz v1, :cond_3

    goto :goto_2

    .line 293
    :cond_3
    new-instance v1, Ljava/lang/NumberFormatException;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 294
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    aput-object v3, v2, v0

    const-string v0, "Expected leading [0-9] or \'-\' character but was %#x"

    .line 293
    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 300
    :cond_4
    :goto_2
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->aUg()J

    move-result-wide v0

    return-wide v0
.end method

.method public aUh()J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x1

    .line 304
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, v1, 0x1

    int-to-long v3, v2

    .line 306
    invoke-virtual {p0, v3, v4}, Ldef/cdw;->dB(J)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 307
    iget-object v3, p0, Ldef/cdw;->buffer:Ldef/cdf;

    int-to-long v4, v1

    invoke-virtual {v3, v4, v5}, Ldef/cdf;->dC(J)B

    move-result v3

    const/16 v4, 0x30

    if-lt v3, v4, :cond_0

    const/16 v4, 0x39

    if-le v3, v4, :cond_2

    :cond_0
    const/16 v4, 0x61

    if-lt v3, v4, :cond_1

    const/16 v4, 0x66

    if-le v3, v4, :cond_2

    :cond_1
    const/16 v4, 0x41

    if-lt v3, v4, :cond_3

    const/16 v4, 0x46

    if-le v3, v4, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    goto :goto_0

    :cond_3
    :goto_1
    if-eqz v1, :cond_4

    goto :goto_2

    .line 311
    :cond_4
    new-instance v1, Ljava/lang/NumberFormatException;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 312
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    aput-object v3, v2, v0

    const-string v0, "Expected leading [0-9a-fA-F] character but was %#x"

    .line 311
    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 318
    :cond_5
    :goto_2
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->aUh()J

    move-result-wide v0

    return-wide v0
.end method

.method public aUi()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-object v1, p0, Ldef/cdw;->dYW:Ldef/ceb;

    invoke-virtual {v0, v1}, Ldef/cdf;->a(Ldef/ceb;)J

    .line 189
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->aUi()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public aUj()Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    const/16 v0, 0xa

    .line 211
    invoke-virtual {p0, v0}, Ldef/cdw;->v(B)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    .line 214
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v0, v0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v0, v0, Ldef/cdf;->size:J

    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dE(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 217
    :cond_1
    iget-object v2, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v2, v0, v1}, Ldef/cdf;->dG(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public aUk()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide v0, 0x7fffffffffffffffL

    .line 221
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dF(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public aUl()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x1

    .line 241
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V

    .line 243
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ldef/cdf;->dC(J)B

    move-result v0

    and-int/lit16 v1, v0, 0xe0

    const/16 v2, 0xc0

    if-ne v1, v2, :cond_0

    const-wide/16 v0, 0x2

    .line 245
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V

    goto :goto_0

    :cond_0
    and-int/lit16 v1, v0, 0xf0

    const/16 v2, 0xe0

    if-ne v1, v2, :cond_1

    const-wide/16 v0, 0x3

    .line 247
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V

    goto :goto_0

    :cond_1
    and-int/lit16 v0, v0, 0xf8

    const/16 v1, 0xf0

    if-ne v0, v1, :cond_2

    const-wide/16 v0, 0x4

    .line 249
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V

    .line 252
    :cond_2
    :goto_0
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->aUl()I

    move-result v0

    return v0
.end method

.method public ap()[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-object v1, p0, Ldef/cdw;->dYW:Ldef/ceb;

    invoke-virtual {v0, v1}, Ldef/cdf;->a(Ldef/ceb;)J

    .line 109
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->ap()[B

    move-result-object v0

    return-object v0
.end method

.method public b(Ldef/cdi;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 364
    invoke-virtual {p0, p1, v0, v1}, Ldef/cdw;->a(Ldef/cdi;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public b(Ldef/cdi;J)J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 387
    iget-boolean v0, p0, Ldef/cdw;->closed:Z

    if-nez v0, :cond_2

    .line 390
    :goto_0
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2, p3}, Ldef/cdf;->b(Ldef/cdi;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    return-wide v0

    .line 393
    :cond_0
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v0, v0, Ldef/cdf;->size:J

    .line 394
    iget-object v4, p0, Ldef/cdw;->dYW:Ldef/ceb;

    iget-object v5, p0, Ldef/cdw;->buffer:Ldef/cdf;

    const-wide/16 v6, 0x2000

    invoke-interface {v4, v5, v6, v7}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v4

    cmp-long v6, v4, v2

    if-nez v6, :cond_1

    return-wide v2

    .line 397
    :cond_1
    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    goto :goto_0

    .line 387
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public c(BJ)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide v4, 0x7fffffffffffffffL

    move-object v0, p0

    move v1, p1

    move-wide v2, p2

    .line 338
    invoke-virtual/range {v0 .. v5}, Ldef/cdw;->a(BJJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public c(Ldef/cdi;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 383
    invoke-virtual {p0, p1, v0, v1}, Ldef/cdw;->b(Ldef/cdi;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public c(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 200
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-object v1, p0, Ldef/cdw;->dYW:Ldef/ceb;

    invoke-virtual {v0, v1}, Ldef/cdf;->a(Ldef/ceb;)J

    .line 201
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->c(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 198
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "charset == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 467
    iget-boolean v0, p0, Ldef/cdw;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 468
    iput-boolean v0, p0, Ldef/cdw;->closed:Z

    .line 469
    iget-object v0, p0, Ldef/cdw;->dYW:Ldef/ceb;

    invoke-interface {v0}, Ldef/ceb;->close()V

    .line 470
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->clear()V

    return-void
.end method

.method public dA(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0, p1, p2}, Ldef/cdw;->dB(J)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method public dB(J)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_3

    .line 66
    iget-boolean v0, p0, Ldef/cdw;->closed:Z

    if-nez v0, :cond_2

    .line 67
    :cond_0
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v0, v0, Ldef/cdf;->size:J

    cmp-long v2, v0, p1

    if-gez v2, :cond_1

    .line 68
    iget-object v0, p0, Ldef/cdw;->dYW:Ldef/ceb;

    iget-object v1, p0, Ldef/cdw;->buffer:Ldef/cdf;

    const-wide/16 v2, 0x2000

    invoke-interface {v0, v1, v2, v3}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1

    .line 66
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 65
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "byteCount < 0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public dD(J)Ldef/cdi;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    invoke-virtual {p0, p1, p2}, Ldef/cdw;->dA(J)V

    .line 85
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2}, Ldef/cdf;->dD(J)Ldef/cdi;

    move-result-object p1

    return-object p1
.end method

.method public dE(J)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    invoke-virtual {p0, p1, p2}, Ldef/cdw;->dA(J)V

    .line 194
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2}, Ldef/cdf;->dE(J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public dF(J)Ljava/lang/String;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_3

    const-wide/16 v0, 0x1

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v4, p1, v2

    if-nez v4, :cond_0

    move-wide v4, v2

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    add-long v4, p1, v0

    :goto_0
    const/16 v7, 0xa

    const-wide/16 v8, 0x0

    move-object v6, p0

    move-wide v10, v4

    .line 227
    invoke-virtual/range {v6 .. v11}, Ldef/cdw;->a(BJJ)J

    move-result-wide v6

    const-wide/16 v8, -0x1

    cmp-long v10, v6, v8

    if-eqz v10, :cond_1

    .line 228
    iget-object p1, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {p1, v6, v7}, Ldef/cdf;->dG(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    cmp-long v6, v4, v2

    if-gez v6, :cond_2

    .line 230
    invoke-virtual {p0, v4, v5}, Ldef/cdw;->dB(J)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Ldef/cdw;->buffer:Ldef/cdf;

    sub-long v6, v4, v0

    invoke-virtual {v2, v6, v7}, Ldef/cdf;->dC(J)B

    move-result v2

    const/16 v3, 0xd

    if-ne v2, v3, :cond_2

    add-long/2addr v0, v4

    .line 231
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dB(J)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, v4, v5}, Ldef/cdf;->dC(J)B

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_2

    .line 232
    iget-object p1, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {p1, v4, v5}, Ldef/cdf;->dG(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 234
    :cond_2
    new-instance v6, Ldef/cdf;

    invoke-direct {v6}, Ldef/cdf;-><init>()V

    .line 235
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x20

    iget-object v1, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v1}, Ldef/cdf;->size()J

    move-result-wide v7

    invoke-static {v4, v5, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Ldef/cdf;->a(Ldef/cdf;JJ)Ldef/cdf;

    .line 236
    new-instance v0, Ljava/io/EOFException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\\n not found: limit="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v2}, Ldef/cdf;->size()J

    move-result-wide v2

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " content="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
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

    .line 225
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

.method public dH(J)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    invoke-virtual {p0, p1, p2}, Ldef/cdw;->dA(J)V

    .line 114
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2}, Ldef/cdf;->dH(J)[B

    move-result-object p1

    return-object p1
.end method

.method public dI(J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 322
    iget-boolean v0, p0, Ldef/cdw;->closed:Z

    if-nez v0, :cond_3

    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_2

    .line 324
    iget-object v2, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v2, v2, Ldef/cdf;->size:J

    cmp-long v4, v2, v0

    if-nez v4, :cond_1

    iget-object v0, p0, Ldef/cdw;->dYW:Ldef/ceb;

    iget-object v1, p0, Ldef/cdw;->buffer:Ldef/cdf;

    const-wide/16 v2, 0x2000

    invoke-interface {v0, v1, v2, v3}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    goto :goto_1

    .line 325
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    .line 327
    :cond_1
    :goto_1
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->size()J

    move-result-wide v0

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 328
    iget-object v2, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v2, v0, v1}, Ldef/cdf;->dI(J)V

    sub-long/2addr p1, v0

    goto :goto_0

    :cond_2
    return-void

    .line 322
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public isOpen()Z
    .locals 1

    .line 463
    iget-boolean v0, p0, Ldef/cdw;->closed:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public read(Ljava/nio/ByteBuffer;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v0, v0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 151
    iget-object v0, p0, Ldef/cdw;->dYW:Ldef/ceb;

    iget-object v1, p0, Ldef/cdw;->buffer:Ldef/cdf;

    const-wide/16 v2, 0x2000

    invoke-interface {v0, v1, v2, v3}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 p1, -0x1

    return p1

    .line 155
    :cond_0
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->read(Ljava/nio/ByteBuffer;)I

    move-result p1

    return p1
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Ldef/cdw;->read([BII)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    array-length v0, p1

    int-to-long v1, v0

    int-to-long v3, p2

    int-to-long v7, p3

    move-wide v5, v7

    invoke-static/range {v1 .. v6}, Ldef/cee;->checkOffsetAndCount(JJJ)V

    .line 140
    iget-object p3, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v0, p3, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    cmp-long p3, v0, v2

    if-nez p3, :cond_0

    .line 141
    iget-object p3, p0, Ldef/cdw;->dYW:Ldef/ceb;

    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    const-wide/16 v1, 0x2000

    invoke-interface {p3, v0, v1, v2}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p3, v0, v2

    if-nez p3, :cond_0

    const/4 p1, -0x1

    return p1

    .line 145
    :cond_0
    iget-object p3, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v0, p3, Ldef/cdf;->size:J

    invoke-static {v7, v8, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p3, v0

    .line 146
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2, p3}, Ldef/cdf;->read([BII)I

    move-result p1

    return p1
.end method

.method public read(Ldef/cdf;J)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_3

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_2

    .line 44
    iget-boolean v2, p0, Ldef/cdw;->closed:Z

    if-nez v2, :cond_1

    .line 46
    iget-object v2, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v2, v2, Ldef/cdf;->size:J

    cmp-long v4, v2, v0

    if-nez v4, :cond_0

    .line 47
    iget-object v0, p0, Ldef/cdw;->dYW:Ldef/ceb;

    iget-object v1, p0, Ldef/cdw;->buffer:Ldef/cdf;

    const-wide/16 v2, 0x2000

    invoke-interface {v0, v1, v2, v3}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-wide v2

    .line 51
    :cond_0
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v0, v0, Ldef/cdf;->size:J

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    .line 52
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2, p3}, Ldef/cdf;->read(Ldef/cdf;J)J

    move-result-wide p1

    return-wide p1

    .line 44
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 43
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

    .line 42
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "sink == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public readByte()B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x1

    .line 74
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V

    .line 75
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->readByte()B

    move-result v0

    return v0
.end method

.method public readByteString()Ldef/cdi;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-object v1, p0, Ldef/cdw;->dYW:Ldef/ceb;

    invoke-virtual {v0, v1}, Ldef/cdf;->a(Ldef/ceb;)J

    .line 80
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->readByteString()Ldef/cdi;

    move-result-object v0

    return-object v0
.end method

.method public readFully([B)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    :try_start_0
    array-length v0, p1

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 134
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->readFully([B)V

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 127
    :goto_0
    iget-object v2, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v2, v2, Ldef/cdf;->size:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    .line 128
    iget-object v2, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-object v3, p0, Ldef/cdw;->buffer:Ldef/cdf;

    iget-wide v3, v3, Ldef/cdf;->size:J

    long-to-int v3, v3

    invoke-virtual {v2, p1, v1, v3}, Ldef/cdf;->read([BII)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    add-int/2addr v1, v2

    goto :goto_0

    .line 129
    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    .line 132
    :cond_1
    throw v0
.end method

.method public readInt()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x4

    .line 266
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V

    .line 267
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->readInt()I

    move-result v0

    return v0
.end method

.method public readLong()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x8

    .line 276
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V

    .line 277
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->readLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public readShort()S
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x2

    .line 256
    invoke-virtual {p0, v0, v1}, Ldef/cdw;->dA(J)V

    .line 257
    iget-object v0, p0, Ldef/cdw;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->readShort()S

    move-result v0

    return v0
.end method

.method public timeout()Ldef/cec;
    .locals 1

    .line 474
    iget-object v0, p0, Ldef/cdw;->dYW:Ldef/ceb;

    invoke-interface {v0}, Ldef/ceb;->timeout()Ldef/cec;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 478
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "buffer("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/cdw;->dYW:Ldef/ceb;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public v(B)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v2, 0x0

    const-wide v4, 0x7fffffffffffffffL

    move-object v0, p0

    move v1, p1

    .line 334
    invoke-virtual/range {v0 .. v5}, Ldef/cdw;->a(BJJ)J

    move-result-wide v0

    return-wide v0
.end method
