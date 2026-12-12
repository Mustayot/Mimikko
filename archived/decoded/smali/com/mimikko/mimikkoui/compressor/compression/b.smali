.class public Lcom/mimikko/mimikkoui/compressor/compression/b;
.super Ljava/lang/Object;
.source "MP4Builder.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x10
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/compressor/compression/b$a;
    }
.end annotation


# instance fields
.field private bSo:Lcom/mimikko/mimikkoui/compressor/compression/b$a;

.field private bSp:Lcom/mimikko/mimikkoui/compressor/compression/c;

.field private bSq:Ljava/io/FileOutputStream;

.field private bSr:J

.field private bSs:J

.field private bSt:Z

.field private bSu:Ljava/nio/ByteBuffer;

.field private bay:Ljava/nio/channels/FileChannel;

.field private bbb:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/mimikko/mimikkoui/compressor/compression/g;",
            "[J>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSo:Lcom/mimikko/mimikkoui/compressor/compression/b$a;

    .line 56
    iput-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSp:Lcom/mimikko/mimikkoui/compressor/compression/c;

    .line 57
    iput-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSq:Ljava/io/FileOutputStream;

    .line 58
    iput-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bay:Ljava/nio/channels/FileChannel;

    const-wide/16 v1, 0x0

    .line 59
    iput-wide v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSr:J

    .line 60
    iput-wide v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSs:J

    const/4 v1, 0x1

    .line 61
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSt:Z

    .line 62
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bbb:Ljava/util/HashMap;

    .line 63
    iput-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSu:Ljava/nio/ByteBuffer;

    return-void
.end method

.method private ZZ()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bay:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v0

    .line 85
    iget-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bay:Ljava/nio/channels/FileChannel;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSo:Lcom/mimikko/mimikkoui/compressor/compression/b$a;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/compressor/compression/b$a;->BW()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 86
    iget-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSo:Lcom/mimikko/mimikkoui/compressor/compression/b$a;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bay:Ljava/nio/channels/FileChannel;

    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/compressor/compression/b$a;->a(Ljava/nio/channels/WritableByteChannel;)V

    .line 87
    iget-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bay:Ljava/nio/channels/FileChannel;

    invoke-virtual {v2, v0, v1}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 88
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSo:Lcom/mimikko/mimikkoui/compressor/compression/b$a;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/compressor/compression/b$a;->bZ(J)V

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSo:Lcom/mimikko/mimikkoui/compressor/compression/b$a;

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/compressor/compression/b$a;->ca(J)V

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSq:Ljava/io/FileOutputStream;

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    return-void
.end method

.method public static o(JJ)J
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-nez v2, :cond_0

    return-wide p0

    .line 236
    :cond_0
    rem-long/2addr p0, p2

    invoke-static {p2, p3, p0, p1}, Lcom/mimikko/mimikkoui/compressor/compression/b;->o(JJ)J

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;Z)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSp:Lcom/mimikko/mimikkoui/compressor/compression/c;

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/mimikkoui/compressor/compression/c;->a(Landroid/media/MediaFormat;Z)I

    move-result p1

    return p1
.end method

.method public a(Lcom/mimikko/mimikkoui/compressor/compression/c;)Lcom/mimikko/mimikkoui/compressor/compression/b;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSp:Lcom/mimikko/mimikkoui/compressor/compression/c;

    .line 68
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/c;->aad()Ljava/io/File;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSq:Ljava/io/FileOutputStream;

    .line 69
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSq:Ljava/io/FileOutputStream;

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bay:Ljava/nio/channels/FileChannel;

    .line 71
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/compressor/compression/b;->aaa()Ldef/tk;

    move-result-object p1

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bay:Ljava/nio/channels/FileChannel;

    invoke-virtual {p1, v0}, Ldef/tk;->a(Ljava/nio/channels/WritableByteChannel;)V

    .line 73
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSr:J

    invoke-virtual {p1}, Ldef/tk;->getSize()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSr:J

    .line 74
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSs:J

    iget-wide v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSr:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSs:J

    .line 76
    new-instance p1, Lcom/mimikko/mimikkoui/compressor/compression/b$a;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/mimikko/mimikkoui/compressor/compression/b$a;-><init>(Lcom/mimikko/mimikkoui/compressor/compression/b;Lcom/mimikko/mimikkoui/compressor/compression/b$1;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSo:Lcom/mimikko/mimikkoui/compressor/compression/b$a;

    const/4 p1, 0x4

    .line 78
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSu:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method protected a(Lcom/mimikko/mimikkoui/compressor/compression/g;)Ldef/sv;
    .locals 1

    .line 335
    new-instance v0, Ldef/um;

    invoke-direct {v0}, Ldef/um;-><init>()V

    .line 337
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/compressor/compression/b;->a(Lcom/mimikko/mimikkoui/compressor/compression/g;Ldef/um;)V

    .line 338
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/compressor/compression/b;->b(Lcom/mimikko/mimikkoui/compressor/compression/g;Ldef/um;)V

    .line 339
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/compressor/compression/b;->c(Lcom/mimikko/mimikkoui/compressor/compression/g;Ldef/um;)V

    .line 340
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/compressor/compression/b;->d(Lcom/mimikko/mimikkoui/compressor/compression/g;Ldef/um;)V

    .line 341
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/compressor/compression/b;->e(Lcom/mimikko/mimikkoui/compressor/compression/g;Ldef/um;)V

    .line 342
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/compressor/compression/b;->f(Lcom/mimikko/mimikkoui/compressor/compression/g;Ldef/um;)V

    return-object v0
.end method

.method protected a(Lcom/mimikko/mimikkoui/compressor/compression/g;Lcom/mimikko/mimikkoui/compressor/compression/c;)Ldef/ux;
    .locals 8

    .line 279
    new-instance v0, Ldef/ux;

    invoke-direct {v0}, Ldef/ux;-><init>()V

    .line 280
    new-instance v1, Ldef/uy;

    invoke-direct {v1}, Ldef/uy;-><init>()V

    const/4 v2, 0x1

    .line 282
    invoke-virtual {v1, v2}, Ldef/uy;->setEnabled(Z)V

    .line 283
    invoke-virtual {v1, v2}, Ldef/uy;->bq(Z)V

    .line 284
    invoke-virtual {v1, v2}, Ldef/uy;->br(Z)V

    .line 285
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->aak()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 286
    sget-object v3, Ldef/ahe;->boY:Ldef/ahe;

    invoke-virtual {v1, v3}, Ldef/uy;->a(Ldef/ahe;)V

    goto :goto_0

    .line 288
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/compressor/compression/c;->CK()Ldef/ahe;

    move-result-object v3

    invoke-virtual {v1, v3}, Ldef/uy;->a(Ldef/ahe;)V

    :goto_0
    const/4 v3, 0x0

    .line 290
    invoke-virtual {v1, v3}, Ldef/uy;->dJ(I)V

    .line 291
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->getCreationTime()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v1, v4}, Ldef/uy;->setCreationTime(Ljava/util/Date;)V

    .line 292
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->getDuration()J

    move-result-wide v4

    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/compressor/compression/b;->b(Lcom/mimikko/mimikkoui/compressor/compression/c;)J

    move-result-wide v6

    mul-long v4, v4, v6

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->Mg()I

    move-result p2

    int-to-long v6, p2

    div-long/2addr v4, v6

    invoke-virtual {v1, v4, v5}, Ldef/uy;->setDuration(J)V

    .line 293
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->getHeight()I

    move-result p2

    int-to-double v4, p2

    invoke-virtual {v1, v4, v5}, Ldef/uy;->m(D)V

    .line 294
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->getWidth()I

    move-result p2

    int-to-double v4, p2

    invoke-virtual {v1, v4, v5}, Ldef/uy;->l(D)V

    .line 295
    invoke-virtual {v1, v3}, Ldef/uy;->dI(I)V

    .line 296
    new-instance p2, Ljava/util/Date;

    invoke-direct {p2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, p2}, Ldef/uy;->b(Ljava/util/Date;)V

    .line 297
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->DK()J

    move-result-wide v3

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    invoke-virtual {v1, v3, v4}, Ldef/uy;->av(J)V

    .line 298
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->getVolume()F

    move-result p2

    invoke-virtual {v1, p2}, Ldef/uy;->setVolume(F)V

    .line 300
    invoke-virtual {v0, v1}, Ldef/ux;->b(Ldef/sv;)V

    .line 302
    new-instance p2, Ldef/tv;

    invoke-direct {p2}, Ldef/tv;-><init>()V

    .line 303
    invoke-virtual {v0, p2}, Ldef/ux;->b(Ldef/sv;)V

    .line 304
    new-instance v1, Ldef/tw;

    invoke-direct {v1}, Ldef/tw;-><init>()V

    .line 305
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->getCreationTime()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v1, v3}, Ldef/tw;->setCreationTime(Ljava/util/Date;)V

    .line 306
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->getDuration()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ldef/tw;->setDuration(J)V

    .line 307
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->Mg()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v1, v3, v4}, Ldef/tw;->ai(J)V

    const-string v3, "eng"

    .line 308
    invoke-virtual {v1, v3}, Ldef/tw;->setLanguage(Ljava/lang/String;)V

    .line 309
    invoke-virtual {p2, v1}, Ldef/tv;->b(Ldef/sv;)V

    .line 310
    new-instance v1, Ldef/tp;

    invoke-direct {v1}, Ldef/tp;-><init>()V

    .line 311
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->aak()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "SoundHandle"

    goto :goto_1

    :cond_1
    const-string v3, "VideoHandle"

    :goto_1
    invoke-virtual {v1, v3}, Ldef/tp;->setName(Ljava/lang/String;)V

    .line 312
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->getHandler()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ldef/tp;->bt(Ljava/lang/String;)V

    .line 314
    invoke-virtual {p2, v1}, Ldef/tv;->b(Ldef/sv;)V

    .line 316
    new-instance v1, Ldef/tx;

    invoke-direct {v1}, Ldef/tx;-><init>()V

    .line 317
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->CG()Ldef/ss;

    move-result-object v3

    invoke-virtual {v1, v3}, Ldef/tx;->b(Ldef/sv;)V

    .line 319
    new-instance v3, Ldef/tf;

    invoke-direct {v3}, Ldef/tf;-><init>()V

    .line 320
    new-instance v4, Ldef/tg;

    invoke-direct {v4}, Ldef/tg;-><init>()V

    .line 321
    invoke-virtual {v3, v4}, Ldef/tf;->b(Ldef/sv;)V

    .line 322
    new-instance v5, Ldef/td;

    invoke-direct {v5}, Ldef/td;-><init>()V

    .line 323
    invoke-virtual {v5, v2}, Ldef/td;->setFlags(I)V

    .line 324
    invoke-virtual {v4, v5}, Ldef/tg;->b(Ldef/sv;)V

    .line 325
    invoke-virtual {v1, v3}, Ldef/tx;->b(Ldef/sv;)V

    .line 327
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/compressor/compression/b;->a(Lcom/mimikko/mimikkoui/compressor/compression/g;)Ldef/sv;

    move-result-object p1

    .line 328
    invoke-virtual {v1, p1}, Ldef/tx;->b(Ldef/sv;)V

    .line 329
    invoke-virtual {p2, v1}, Ldef/tv;->b(Ldef/sv;)V

    return-object v0
.end method

.method protected a(Lcom/mimikko/mimikkoui/compressor/compression/g;Ldef/um;)V
    .locals 0

    .line 348
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->Dk()Ldef/uk;

    move-result-object p1

    invoke-virtual {p2, p1}, Ldef/um;->b(Ldef/sv;)V

    return-void
.end method

.method public a(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Z)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 94
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSt:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSo:Lcom/mimikko/mimikkoui/compressor/compression/b$a;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/mimikko/mimikkoui/compressor/compression/b$a;->ca(J)V

    .line 96
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSo:Lcom/mimikko/mimikkoui/compressor/compression/b$a;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bay:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/compressor/compression/b$a;->a(Ljava/nio/channels/WritableByteChannel;)V

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSo:Lcom/mimikko/mimikkoui/compressor/compression/b$a;

    iget-wide v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSr:J

    invoke-virtual {v0, v2, v3}, Lcom/mimikko/mimikkoui/compressor/compression/b$a;->bZ(J)V

    .line 98
    iget-wide v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSr:J

    const-wide/16 v4, 0x10

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSr:J

    .line 99
    iget-wide v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSs:J

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSs:J

    .line 100
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSt:Z

    .line 103
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSo:Lcom/mimikko/mimikkoui/compressor/compression/b$a;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSo:Lcom/mimikko/mimikkoui/compressor/compression/b$a;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/compressor/compression/b$a;->BS()J

    move-result-wide v2

    iget v4, p3, Landroid/media/MediaCodec$BufferInfo;->size:I

    int-to-long v4, v4

    add-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Lcom/mimikko/mimikkoui/compressor/compression/b$a;->ca(J)V

    .line 104
    iget-wide v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSs:J

    iget v0, p3, Landroid/media/MediaCodec$BufferInfo;->size:I

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSs:J

    .line 107
    iget-wide v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSs:J

    const/4 v0, 0x1

    const-wide/32 v4, 0x8000

    cmp-long v6, v2, v4

    if-ltz v6, :cond_1

    .line 108
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/compressor/compression/b;->ZZ()V

    .line 109
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSt:Z

    .line 111
    iget-wide v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSs:J

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSs:J

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 114
    :goto_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSp:Lcom/mimikko/mimikkoui/compressor/compression/c;

    iget-wide v3, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSr:J

    invoke-virtual {v2, p1, v3, v4, p3}, Lcom/mimikko/mimikkoui/compressor/compression/c;->a(IJLandroid/media/MediaCodec$BufferInfo;)V

    .line 115
    iget p1, p3, Landroid/media/MediaCodec$BufferInfo;->offset:I

    const/4 v2, 0x4

    if-eqz p4, :cond_2

    const/4 v3, 0x0

    goto :goto_1

    :cond_2
    const/4 v3, 0x4

    :goto_1
    add-int/2addr p1, v3

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 116
    iget p1, p3, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v3, p3, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr p1, v3

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    if-nez p4, :cond_3

    .line 119
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSu:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 120
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSu:Ljava/nio/ByteBuffer;

    iget p4, p3, Landroid/media/MediaCodec$BufferInfo;->size:I

    sub-int/2addr p4, v2

    invoke-virtual {p1, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 121
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSu:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 122
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bay:Ljava/nio/channels/FileChannel;

    iget-object p4, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSu:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, p4}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 125
    :cond_3
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bay:Ljava/nio/channels/FileChannel;

    invoke-virtual {p1, p2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 126
    iget-wide p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSr:J

    iget p3, p3, Landroid/media/MediaCodec$BufferInfo;->size:I

    int-to-long p3, p3

    add-long/2addr p1, p3

    iput-wide p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSr:J

    if-eqz v0, :cond_4

    .line 129
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSq:Ljava/io/FileOutputStream;

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    :cond_4
    return v0
.end method

.method protected aaa()Ldef/tk;
    .locals 5

    .line 161
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    const-string v1, "isom"

    .line 162
    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    const-string v1, "3gp4"

    .line 163
    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 164
    new-instance v1, Ldef/tk;

    const-string v2, "isom"

    const-wide/16 v3, 0x0

    invoke-direct {v1, v2, v3, v4, v0}, Ldef/tk;-><init>(Ljava/lang/String;JLjava/util/List;)V

    return-object v1
.end method

.method public b(Lcom/mimikko/mimikkoui/compressor/compression/c;)J
    .locals 4

    .line 241
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/c;->aac()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 242
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/c;->aac()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/compressor/compression/g;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/compressor/compression/g;->Mg()I

    move-result v0

    int-to-long v0, v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    .line 244
    :goto_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/c;->aac()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/compressor/compression/g;

    .line 245
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/compressor/compression/g;->Mg()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v2, v3, v0, v1}, Lcom/mimikko/mimikkoui/compressor/compression/b;->o(JJ)J

    move-result-wide v0

    goto :goto_1

    :cond_1
    return-wide v0
.end method

.method protected b(Lcom/mimikko/mimikkoui/compressor/compression/g;Ldef/um;)V
    .locals 9

    .line 353
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 355
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->aaj()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-wide/16 v4, 0x1

    if-eqz v1, :cond_0

    .line 356
    invoke-virtual {v1}, Ldef/uv$a;->DH()J

    move-result-wide v6

    cmp-long v8, v6, v2

    if-nez v8, :cond_0

    .line 357
    invoke-virtual {v1}, Ldef/uv$a;->getCount()J

    move-result-wide v2

    add-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ldef/uv$a;->at(J)V

    goto :goto_0

    .line 359
    :cond_0
    new-instance v1, Ldef/uv$a;

    invoke-direct {v1, v4, v5, v2, v3}, Ldef/uv$a;-><init>(JJ)V

    .line 360
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 363
    :cond_1
    new-instance p1, Ldef/uv;

    invoke-direct {p1}, Ldef/uv;-><init>()V

    .line 364
    invoke-virtual {p1, v0}, Ldef/uv;->D(Ljava/util/List;)V

    .line 365
    invoke-virtual {p2, p1}, Ldef/um;->b(Ldef/sv;)V

    return-void
.end method

.method protected c(Lcom/mimikko/mimikkoui/compressor/compression/c;)Ldef/tz;
    .locals 12

    .line 251
    new-instance v0, Ldef/tz;

    invoke-direct {v0}, Ldef/tz;-><init>()V

    .line 252
    new-instance v1, Ldef/ua;

    invoke-direct {v1}, Ldef/ua;-><init>()V

    .line 254
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ldef/ua;->setCreationTime(Ljava/util/Date;)V

    .line 255
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ldef/ua;->b(Ljava/util/Date;)V

    .line 256
    sget-object v2, Ldef/ahe;->boY:Ldef/ahe;

    invoke-virtual {v1, v2}, Ldef/ua;->a(Ldef/ahe;)V

    .line 257
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/compressor/compression/b;->b(Lcom/mimikko/mimikkoui/compressor/compression/c;)J

    move-result-wide v2

    .line 260
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/c;->aac()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const-wide/16 v5, 0x0

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mimikko/mimikkoui/compressor/compression/g;

    .line 261
    invoke-virtual {v7}, Lcom/mimikko/mimikkoui/compressor/compression/g;->getDuration()J

    move-result-wide v8

    mul-long v8, v8, v2

    invoke-virtual {v7}, Lcom/mimikko/mimikkoui/compressor/compression/g;->Mg()I

    move-result v7

    int-to-long v10, v7

    div-long/2addr v8, v10

    cmp-long v7, v8, v5

    if-lez v7, :cond_0

    move-wide v5, v8

    goto :goto_0

    .line 267
    :cond_1
    invoke-virtual {v1, v5, v6}, Ldef/ua;->setDuration(J)V

    .line 268
    invoke-virtual {v1, v2, v3}, Ldef/ua;->ai(J)V

    .line 269
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/c;->aac()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Ldef/ua;->aj(J)V

    .line 271
    invoke-virtual {v0, v1}, Ldef/tz;->b(Ldef/sv;)V

    .line 272
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/c;->aac()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/compressor/compression/g;

    .line 273
    invoke-virtual {p0, v2, p1}, Lcom/mimikko/mimikkoui/compressor/compression/b;->a(Lcom/mimikko/mimikkoui/compressor/compression/g;Lcom/mimikko/mimikkoui/compressor/compression/c;)Ldef/ux;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldef/tz;->b(Ldef/sv;)V

    goto :goto_1

    :cond_2
    return-object v0
.end method

.method protected c(Lcom/mimikko/mimikkoui/compressor/compression/g;Ldef/um;)V
    .locals 1

    .line 369
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->JK()[J

    move-result-object p1

    if-eqz p1, :cond_0

    .line 370
    array-length v0, p1

    if-lez v0, :cond_0

    .line 371
    new-instance v0, Ldef/uu;

    invoke-direct {v0}, Ldef/uu;-><init>()V

    .line 372
    invoke-virtual {v0, p1}, Ldef/uu;->g([J)V

    .line 373
    invoke-virtual {p2, v0}, Ldef/um;->b(Ldef/sv;)V

    :cond_0
    return-void
.end method

.method public cK(Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 139
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSo:Lcom/mimikko/mimikkoui/compressor/compression/b$a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/b$a;->BS()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    .line 140
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/compressor/compression/b;->ZZ()V

    .line 143
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSp:Lcom/mimikko/mimikkoui/compressor/compression/c;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/c;->aac()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/compressor/compression/g;

    .line 144
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/compressor/compression/g;->aai()Ljava/util/ArrayList;

    move-result-object v1

    .line 145
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [J

    const/4 v3, 0x0

    .line 146
    :goto_1
    array-length v4, v2

    if-ge v3, v4, :cond_1

    .line 147
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/compressor/compression/e;

    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/compressor/compression/e;->getSize()J

    move-result-wide v4

    aput-wide v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 149
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bbb:Ljava/util/HashMap;

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 152
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSp:Lcom/mimikko/mimikkoui/compressor/compression/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/compressor/compression/b;->c(Lcom/mimikko/mimikkoui/compressor/compression/c;)Ldef/tz;

    move-result-object p1

    .line 153
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bay:Ljava/nio/channels/FileChannel;

    invoke-interface {p1, v0}, Ldef/sv;->a(Ljava/nio/channels/WritableByteChannel;)V

    .line 154
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSq:Ljava/io/FileOutputStream;

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    .line 156
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bay:Ljava/nio/channels/FileChannel;

    invoke-virtual {p1}, Ljava/nio/channels/FileChannel;->close()V

    .line 157
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bSq:Ljava/io/FileOutputStream;

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    return-void
.end method

.method protected d(Lcom/mimikko/mimikkoui/compressor/compression/g;Ldef/um;)V
    .locals 16

    .line 378
    new-instance v0, Ldef/un;

    invoke-direct {v0}, Ldef/un;-><init>()V

    .line 379
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v0, v1}, Ldef/un;->D(Ljava/util/List;)V

    .line 387
    invoke-virtual/range {p1 .. p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->aai()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, 0x1

    :goto_0
    if-ge v4, v1, :cond_4

    .line 389
    invoke-virtual/range {p1 .. p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->aai()Ljava/util/ArrayList;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mimikko/mimikkoui/compressor/compression/e;

    .line 390
    invoke-virtual {v8}, Lcom/mimikko/mimikkoui/compressor/compression/e;->BW()J

    move-result-wide v9

    .line 391
    invoke-virtual {v8}, Lcom/mimikko/mimikkoui/compressor/compression/e;->getSize()J

    move-result-wide v11

    add-long/2addr v9, v11

    add-int/2addr v5, v3

    add-int/lit8 v8, v1, -0x1

    if-eq v4, v8, :cond_1

    .line 398
    invoke-virtual/range {p1 .. p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->aai()Ljava/util/ArrayList;

    move-result-object v8

    add-int/lit8 v11, v4, 0x1

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mimikko/mimikkoui/compressor/compression/e;

    .line 399
    invoke-virtual {v8}, Lcom/mimikko/mimikkoui/compressor/compression/e;->BW()J

    move-result-wide v11

    cmp-long v8, v9, v11

    if-eqz v8, :cond_0

    goto :goto_1

    :cond_0
    const/4 v8, 0x0

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v8, 0x1

    :goto_2
    if-eqz v8, :cond_3

    if-eq v6, v5, :cond_2

    .line 407
    invoke-virtual {v0}, Ldef/un;->Cg()Ljava/util/List;

    move-result-object v6

    new-instance v15, Ldef/un$a;

    int-to-long v9, v7

    int-to-long v11, v5

    const-wide/16 v13, 0x1

    move-object v8, v15

    invoke-direct/range {v8 .. v14}, Ldef/un$a;-><init>(JJJ)V

    invoke-interface {v6, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_2
    move v5, v6

    :goto_3
    add-int/lit8 v7, v7, 0x1

    move v6, v5

    const/4 v5, 0x0

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    move-object/from16 v4, p2

    .line 414
    invoke-virtual {v4, v0}, Ldef/um;->b(Ldef/sv;)V

    return-void
.end method

.method protected e(Lcom/mimikko/mimikkoui/compressor/compression/g;Ldef/um;)V
    .locals 2

    .line 418
    new-instance v0, Ldef/ul;

    invoke-direct {v0}, Ldef/ul;-><init>()V

    .line 419
    iget-object v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/b;->bbb:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    invoke-virtual {v0, p1}, Ldef/ul;->f([J)V

    .line 420
    invoke-virtual {p2, v0}, Ldef/um;->b(Ldef/sv;)V

    return-void
.end method

.method protected f(Lcom/mimikko/mimikkoui/compressor/compression/g;Ldef/um;)V
    .locals 9

    .line 424
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 426
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/compressor/compression/g;->aai()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-wide/16 v1, -0x1

    move-wide v3, v1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mimikko/mimikkoui/compressor/compression/e;

    .line 427
    invoke-virtual {v5}, Lcom/mimikko/mimikkoui/compressor/compression/e;->BW()J

    move-result-wide v6

    cmp-long v8, v3, v1

    if-eqz v8, :cond_0

    cmp-long v8, v3, v6

    if-eqz v8, :cond_0

    move-wide v3, v1

    :cond_0
    cmp-long v8, v3, v1

    if-nez v8, :cond_1

    .line 432
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 434
    :cond_1
    invoke-virtual {v5}, Lcom/mimikko/mimikkoui/compressor/compression/e;->getSize()J

    move-result-wide v3

    add-long/2addr v3, v6

    goto :goto_0

    .line 436
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [J

    const/4 v1, 0x0

    .line 437
    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 438
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    aput-wide v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 441
    :cond_3
    new-instance v0, Ldef/ur;

    invoke-direct {v0}, Ldef/ur;-><init>()V

    .line 442
    invoke-virtual {v0, p1}, Ldef/ur;->e([J)V

    .line 443
    invoke-virtual {p2, v0}, Ldef/um;->b(Ldef/sv;)V

    return-void
.end method
