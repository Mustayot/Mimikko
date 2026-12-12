.class final Ldef/cdv;
.super Ljava/lang/Object;
.source "RealBufferedSink.java"

# interfaces
.implements Ldef/cdg;


# instance fields
.field public final buffer:Ldef/cdf;

.field closed:Z

.field public final dYV:Ldef/cea;


# direct methods
.method constructor <init>(Ldef/cea;)V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ldef/cdf;

    invoke-direct {v0}, Ldef/cdf;-><init>()V

    iput-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    if-eqz p1, :cond_0

    .line 31
    iput-object p1, p0, Ldef/cdv;->dYV:Ldef/cea;

    return-void

    .line 30
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "sink == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public a(Ldef/ceb;)J
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_1

    const-wide/16 v0, 0x0

    .line 105
    :goto_0
    iget-object v2, p0, Ldef/cdv;->buffer:Ldef/cdf;

    const-wide/16 v3, 0x2000

    invoke-interface {p1, v2, v3, v4}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_0

    add-long/2addr v0, v2

    .line 107
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    goto :goto_0

    :cond_0
    return-wide v0

    .line 103
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "source == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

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

    .line 114
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-interface {p1, v0, p2, p3}, Ldef/ceb;->read(Ldef/cdf;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    sub-long/2addr p2, v0

    .line 117
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    goto :goto_0

    .line 115
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_1
    return-object p0
.end method

.method public aTW()Ldef/cdf;
    .locals 1

    .line 35
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    return-object v0
.end method

.method public aTX()Ljava/io/OutputStream;
    .locals 1

    .line 191
    new-instance v0, Ldef/cdv$1;

    invoke-direct {v0, p0}, Ldef/cdv$1;-><init>(Ldef/cdv;)V

    return-object v0
.end method

.method public aTZ()Ldef/cdg;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 184
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_1

    .line 185
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->size()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 186
    iget-object v2, p0, Ldef/cdv;->dYV:Ldef/cea;

    iget-object v3, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-interface {v2, v3, v0, v1}, Ldef/cea;->write(Ldef/cdf;J)V

    :cond_0
    return-object p0

    .line 184
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public aUr()Ldef/cdg;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 177
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_1

    .line 178
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0}, Ldef/cdf;->aUc()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 179
    iget-object v2, p0, Ldef/cdv;->dYV:Ldef/cea;

    iget-object v3, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-interface {v2, v3, v0, v1}, Ldef/cea;->write(Ldef/cdf;J)V

    :cond_0
    return-object p0

    .line 177
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public b(Ljava/lang/String;IILjava/nio/charset/Charset;)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 79
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldef/cdf;->a(Ljava/lang/String;IILjava/nio/charset/Charset;)Ldef/cdf;

    .line 80
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 78
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bk([B)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 85
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->bj([B)Ldef/cdf;

    .line 86
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 84
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public close()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 234
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 240
    :try_start_0
    iget-object v1, p0, Ldef/cdv;->buffer:Ldef/cdf;

    iget-wide v1, v1, Ldef/cdf;->size:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_1

    .line 241
    iget-object v1, p0, Ldef/cdv;->dYV:Ldef/cea;

    iget-object v2, p0, Ldef/cdv;->buffer:Ldef/cdf;

    iget-object v3, p0, Ldef/cdv;->buffer:Ldef/cdf;

    iget-wide v3, v3, Ldef/cdf;->size:J

    invoke-interface {v1, v2, v3, v4}, Ldef/cea;->write(Ldef/cdf;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 248
    :cond_1
    :goto_0
    :try_start_1
    iget-object v1, p0, Ldef/cdv;->dYV:Ldef/cea;

    invoke-interface {v1}, Ldef/cea;->close()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    if-nez v0, :cond_2

    move-object v0, v1

    :cond_2
    :goto_1
    const/4 v1, 0x1

    .line 252
    iput-boolean v1, p0, Ldef/cdv;->closed:Z

    if-eqz v0, :cond_3

    .line 254
    invoke-static {v0}, Ldef/cee;->Q(Ljava/lang/Throwable;)V

    :cond_3
    return-void
.end method

.method public d(Ldef/cdi;)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 47
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->a(Ldef/cdi;)Ldef/cdf;

    .line 48
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 46
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public d(Ljava/lang/String;Ljava/nio/charset/Charset;)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 72
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2}, Ldef/cdf;->c(Ljava/lang/String;Ljava/nio/charset/Charset;)Ldef/cdf;

    .line 73
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 71
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public dN(J)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 172
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2}, Ldef/cdf;->dM(J)Ldef/cdf;

    .line 173
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 171
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public dO(J)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 165
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 166
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2}, Ldef/cdf;->dL(J)Ldef/cdf;

    .line 167
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 165
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public dP(J)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 159
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 160
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2}, Ldef/cdf;->dK(J)Ldef/cdf;

    .line 161
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 159
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public dQ(J)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 154
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2}, Ldef/cdf;->dJ(J)Ldef/cdf;

    .line 155
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 153
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public flush()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_1

    .line 223
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    iget-wide v0, v0, Ldef/cdf;->size:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 224
    iget-object v0, p0, Ldef/cdv;->dYV:Ldef/cea;

    iget-object v1, p0, Ldef/cdv;->buffer:Ldef/cdf;

    iget-object v2, p0, Ldef/cdv;->buffer:Ldef/cdf;

    iget-wide v2, v2, Ldef/cdf;->size:J

    invoke-interface {v0, v1, v2, v3}, Ldef/cea;->write(Ldef/cdf;J)V

    .line 226
    :cond_0
    iget-object v0, p0, Ldef/cdv;->dYV:Ldef/cea;

    invoke-interface {v0}, Ldef/cea;->flush()V

    return-void

    .line 222
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isOpen()Z
    .locals 1

    .line 230
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public m([BII)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 91
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2, p3}, Ldef/cdf;->l([BII)Ldef/cdf;

    .line 92
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 90
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public oW(Ljava/lang/String;)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 53
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->oU(Ljava/lang/String;)Ldef/cdf;

    .line 54
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 52
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public sA(I)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 136
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->st(I)Ldef/cdf;

    .line 137
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 135
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public sB(I)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 130
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->ss(I)Ldef/cdf;

    .line 131
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 129
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public sC(I)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 124
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->sr(I)Ldef/cdf;

    .line 125
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 123
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public sD(I)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 66
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->sq(I)Ldef/cdf;

    .line 67
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 65
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public sy(I)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 148
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->sv(I)Ldef/cdf;

    .line 149
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 147
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public sz(I)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 142
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->su(I)Ldef/cdf;

    .line 143
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 141
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public timeout()Ldef/cec;
    .locals 1

    .line 258
    iget-object v0, p0, Ldef/cdv;->dYV:Ldef/cea;

    invoke-interface {v0}, Ldef/cea;->timeout()Ldef/cec;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "buffer("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/cdv;->dYV:Ldef/cea;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public write(Ljava/nio/ByteBuffer;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 97
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1}, Ldef/cdf;->write(Ljava/nio/ByteBuffer;)I

    move-result p1

    .line 98
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    return p1

    .line 96
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public write(Ldef/cdf;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 41
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2, p3}, Ldef/cdf;->write(Ldef/cdf;J)V

    .line 42
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    return-void

    .line 40
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public z(Ljava/lang/String;II)Ldef/cdg;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    iget-boolean v0, p0, Ldef/cdv;->closed:Z

    if-nez v0, :cond_0

    .line 60
    iget-object v0, p0, Ldef/cdv;->buffer:Ldef/cdf;

    invoke-virtual {v0, p1, p2, p3}, Ldef/cdf;->y(Ljava/lang/String;II)Ldef/cdf;

    .line 61
    invoke-virtual {p0}, Ldef/cdv;->aUr()Ldef/cdg;

    move-result-object p1

    return-object p1

    .line 59
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
