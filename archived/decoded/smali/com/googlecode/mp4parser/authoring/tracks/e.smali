.class public Lcom/googlecode/mp4parser/authoring/tracks/e;
.super Ldef/aay;
.source "AppendTrack.java"


# static fields
.field private static aKg:Ldef/ahc;


# instance fields
.field bct:[Ldef/abf;

.field bcu:Ldef/uk;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-class v0, Lcom/googlecode/mp4parser/authoring/tracks/e;

    invoke-static {v0}, Ldef/ahc;->T(Ljava/lang/Class;)Ldef/ahc;

    move-result-object v0

    sput-object v0, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    return-void
.end method

.method public varargs constructor <init>([Ldef/abf;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-static {p1}, Lcom/googlecode/mp4parser/authoring/tracks/e;->a([Ldef/abf;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldef/aay;-><init>(Ljava/lang/String;)V

    .line 57
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    .line 59
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v0, :cond_0

    return-void

    :cond_0
    aget-object v3, p1, v2

    .line 61
    iget-object v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bcu:Ldef/uk;

    if-nez v4, :cond_1

    .line 62
    new-instance v4, Ldef/uk;

    invoke-direct {v4}, Ldef/uk;-><init>()V

    iput-object v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bcu:Ldef/uk;

    .line 63
    iget-object v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bcu:Ldef/uk;

    invoke-interface {v3}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object v3

    const-class v5, Ldef/wj;

    invoke-virtual {v3, v5}, Ldef/uk;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/sv;

    invoke-virtual {v4, v3}, Ldef/uk;->b(Ldef/sv;)V

    goto :goto_1

    .line 65
    :cond_1
    iget-object v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bcu:Ldef/uk;

    invoke-interface {v3}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object v3

    invoke-direct {p0, v4, v3}, Lcom/googlecode/mp4parser/authoring/tracks/e;->a(Ldef/uk;Ldef/uk;)Ldef/uk;

    move-result-object v3

    iput-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bcu:Ldef/uk;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private a(Ldef/aeu;Ldef/aeu;)Ldef/afa;
    .locals 8

    .line 286
    instance-of v0, p1, Ldef/afa;

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    instance-of v0, p2, Ldef/afa;

    if-eqz v0, :cond_16

    .line 287
    check-cast p1, Ldef/afa;

    .line 288
    check-cast p2, Ldef/afa;

    .line 289
    invoke-virtual {p1}, Ldef/afa;->Nj()I

    move-result v0

    invoke-virtual {p2}, Ldef/afa;->Nj()I

    move-result v2

    if-eq v0, v2, :cond_0

    return-object v1

    .line 292
    :cond_0
    invoke-virtual {p1}, Ldef/afa;->Nm()I

    invoke-virtual {p2}, Ldef/afa;->Nm()I

    .line 295
    invoke-virtual {p1}, Ldef/afa;->Np()I

    move-result v0

    invoke-virtual {p2}, Ldef/afa;->Np()I

    move-result v2

    if-eq v0, v2, :cond_1

    return-object v1

    .line 298
    :cond_1
    invoke-virtual {p1}, Ldef/afa;->Nh()I

    move-result v0

    invoke-virtual {p2}, Ldef/afa;->Nh()I

    move-result v2

    if-eq v0, v2, :cond_2

    return-object v1

    .line 301
    :cond_2
    invoke-virtual {p1}, Ldef/afa;->Ng()I

    move-result v0

    invoke-virtual {p2}, Ldef/afa;->Ng()I

    move-result v2

    if-eq v0, v2, :cond_3

    return-object v1

    .line 304
    :cond_3
    invoke-virtual {p1}, Ldef/afa;->Nk()I

    move-result v0

    invoke-virtual {p2}, Ldef/afa;->Nk()I

    move-result v2

    if-eq v0, v2, :cond_4

    return-object v1

    .line 307
    :cond_4
    invoke-virtual {p1}, Ldef/afa;->No()I

    move-result v0

    invoke-virtual {p2}, Ldef/afa;->No()I

    move-result v2

    if-eq v0, v2, :cond_5

    return-object v1

    .line 310
    :cond_5
    invoke-virtual {p1}, Ldef/afa;->Ni()I

    move-result v0

    invoke-virtual {p2}, Ldef/afa;->Ni()I

    move-result v2

    if-eq v0, v2, :cond_6

    return-object v1

    .line 313
    :cond_6
    invoke-virtual {p1}, Ldef/afa;->Nl()I

    invoke-virtual {p2}, Ldef/afa;->Nl()I

    .line 316
    invoke-virtual {p1}, Ldef/afa;->Nn()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Ldef/afa;->Nn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ldef/afa;->Nn()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_7
    invoke-virtual {p2}, Ldef/afa;->Nn()Ljava/lang/String;

    .line 319
    :goto_0
    invoke-virtual {p1}, Ldef/afa;->Nd()Ldef/aex;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Ldef/afa;->Nd()Ldef/aex;

    move-result-object v0

    invoke-virtual {p2}, Ldef/afa;->Nd()Ldef/aex;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_1

    :cond_8
    invoke-virtual {p2}, Ldef/afa;->Nd()Ldef/aex;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 320
    :goto_1
    invoke-virtual {p1}, Ldef/afa;->Nd()Ldef/aex;

    move-result-object v0

    .line 321
    invoke-virtual {p2}, Ldef/afa;->Nd()Ldef/aex;

    move-result-object v2

    .line 323
    invoke-virtual {v0}, Ldef/aex;->MW()Ldef/aet;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-virtual {v2}, Ldef/aex;->MW()Ldef/aet;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-virtual {v0}, Ldef/aex;->MW()Ldef/aet;

    move-result-object v3

    invoke-virtual {v2}, Ldef/aex;->MW()Ldef/aet;

    move-result-object v4

    invoke-virtual {v3, v4}, Ldef/aet;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    return-object v1

    .line 326
    :cond_9
    invoke-virtual {v0}, Ldef/aex;->KV()J

    move-result-wide v3

    invoke-virtual {v2}, Ldef/aex;->KV()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-eqz v7, :cond_a

    .line 327
    invoke-virtual {v0}, Ldef/aex;->KV()J

    move-result-wide v3

    invoke-virtual {v2}, Ldef/aex;->KV()J

    move-result-wide v5

    add-long/2addr v3, v5

    const-wide/16 v5, 0x2

    div-long/2addr v3, v5

    invoke-virtual {v0, v3, v4}, Ldef/aex;->bj(J)V

    .line 329
    :cond_a
    invoke-virtual {v0}, Ldef/aex;->Na()I

    invoke-virtual {v2}, Ldef/aex;->Na()I

    .line 333
    invoke-virtual {v0}, Ldef/aex;->MV()Ldef/aey;

    move-result-object v3

    if-eqz v3, :cond_b

    invoke-virtual {v0}, Ldef/aex;->MV()Ldef/aey;

    move-result-object v3

    invoke-virtual {v2}, Ldef/aex;->MV()Ldef/aey;

    move-result-object v4

    invoke-virtual {v3, v4}, Ldef/aey;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    goto :goto_2

    :cond_b
    invoke-virtual {v2}, Ldef/aex;->MV()Ldef/aey;

    move-result-object v3

    if-eqz v3, :cond_c

    :goto_2
    return-object v1

    .line 337
    :cond_c
    invoke-virtual {v0}, Ldef/aex;->KX()J

    move-result-wide v3

    invoke-virtual {v2}, Ldef/aex;->KX()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-eqz v7, :cond_d

    .line 338
    invoke-virtual {v0}, Ldef/aex;->KX()J

    move-result-wide v3

    invoke-virtual {v2}, Ldef/aex;->KX()J

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ldef/aex;->bl(J)V

    .line 340
    :cond_d
    invoke-virtual {v0}, Ldef/aex;->MX()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2}, Ldef/aex;->MX()Ljava/util/List;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    return-object v1

    .line 344
    :cond_e
    invoke-virtual {v0}, Ldef/aex;->MY()I

    move-result v3

    invoke-virtual {v2}, Ldef/aex;->MY()I

    move-result v4

    if-eq v3, v4, :cond_f

    return-object v1

    .line 347
    :cond_f
    invoke-virtual {v0}, Ldef/aex;->getStreamType()I

    move-result v3

    invoke-virtual {v2}, Ldef/aex;->getStreamType()I

    move-result v4

    if-eq v3, v4, :cond_10

    return-object v1

    .line 350
    :cond_10
    invoke-virtual {v0}, Ldef/aex;->MZ()I

    move-result v0

    invoke-virtual {v2}, Ldef/aex;->MZ()I

    move-result v2

    if-eq v0, v2, :cond_11

    return-object v1

    .line 355
    :cond_11
    invoke-virtual {p1}, Ldef/afa;->Nf()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {p1}, Ldef/afa;->Nf()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p2}, Ldef/afa;->Nf()Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_3

    :cond_12
    invoke-virtual {p2}, Ldef/afa;->Nf()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_13

    :goto_3
    return-object v1

    .line 358
    :cond_13
    invoke-virtual {p1}, Ldef/afa;->Ne()Ldef/afh;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {p1}, Ldef/afa;->Ne()Ldef/afh;

    move-result-object v0

    invoke-virtual {p2}, Ldef/afa;->Ne()Ldef/afh;

    move-result-object p2

    invoke-virtual {v0, p2}, Ldef/afh;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_15

    goto :goto_4

    :cond_14
    invoke-virtual {p2}, Ldef/afa;->Ne()Ldef/afh;

    move-result-object p2

    if-eqz p2, :cond_15

    :goto_4
    return-object v1

    :cond_15
    return-object p1

    .line 363
    :cond_16
    sget-object p1, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    const-string p2, "I can only merge ESDescriptors"

    invoke-virtual {p1, p2}, Ldef/ahc;->logError(Ljava/lang/String;)V

    return-object v1
.end method

.method private a(Ldef/uk;Ldef/uk;)Ldef/uk;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 79
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 81
    :try_start_0
    invoke-static {v0}, Ljava/nio/channels/Channels;->newChannel(Ljava/io/OutputStream;)Ljava/nio/channels/WritableByteChannel;

    move-result-object v2

    invoke-virtual {p1, v2}, Ldef/uk;->a(Ljava/nio/channels/WritableByteChannel;)V

    .line 82
    invoke-static {v1}, Ljava/nio/channels/Channels;->newChannel(Ljava/io/OutputStream;)Ljava/nio/channels/WritableByteChannel;

    move-result-object v2

    invoke-virtual {p2, v2}, Ldef/uk;->a(Ljava/nio/channels/WritableByteChannel;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 87
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 88
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 90
    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_1

    .line 91
    const-class v0, Ldef/wj;

    invoke-virtual {p1, v0}, Ldef/uk;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/wj;

    const-class v2, Ldef/wj;

    invoke-virtual {p2, v2}, Ldef/uk;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/wj;

    invoke-direct {p0, v0, v2}, Lcom/googlecode/mp4parser/authoring/tracks/e;->a(Ldef/wj;Ldef/wj;)Ldef/wj;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 93
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/uk;->F(Ljava/util/List;)V

    goto :goto_0

    .line 95
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cannot merge "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v3, Ldef/wj;

    invoke-virtual {p1, v3}, Ldef/uk;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " and "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class p1, Ldef/wj;

    invoke-virtual {p2, p1}, Ldef/uk;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-object p1

    :catch_0
    move-exception p1

    .line 84
    sget-object p2, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ldef/ahc;->logError(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private a(Ldef/wg;Ldef/wg;)Ldef/wg;
    .locals 7

    .line 193
    new-instance v0, Ldef/wg;

    invoke-virtual {p2}, Ldef/wg;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/wg;-><init>(Ljava/lang/String;)V

    .line 194
    invoke-virtual {p1}, Ldef/wg;->Fn()J

    move-result-wide v1

    invoke-virtual {p2}, Ldef/wg;->Fn()J

    move-result-wide v3

    const/4 v5, 0x0

    cmp-long v6, v1, v3

    if-nez v6, :cond_e

    .line 195
    invoke-virtual {p1}, Ldef/wg;->Fn()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ldef/wg;->aL(J)V

    .line 200
    invoke-virtual {p1}, Ldef/wg;->Fm()J

    move-result-wide v1

    invoke-virtual {p2}, Ldef/wg;->Fm()J

    move-result-wide v3

    cmp-long v6, v1, v3

    if-nez v6, :cond_d

    .line 201
    invoke-virtual {p1}, Ldef/wg;->Fm()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ldef/wg;->aK(J)V

    .line 205
    invoke-virtual {p1}, Ldef/wg;->Fo()J

    move-result-wide v1

    invoke-virtual {p2}, Ldef/wg;->Fo()J

    move-result-wide v3

    cmp-long v6, v1, v3

    if-nez v6, :cond_c

    .line 206
    invoke-virtual {p1}, Ldef/wg;->Fo()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ldef/wg;->aM(J)V

    .line 211
    invoke-virtual {p1}, Ldef/wg;->getChannelCount()I

    move-result v1

    invoke-virtual {p2}, Ldef/wg;->getChannelCount()I

    move-result v2

    if-ne v1, v2, :cond_b

    .line 212
    invoke-virtual {p1}, Ldef/wg;->getChannelCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/wg;->ei(I)V

    .line 216
    invoke-virtual {p1}, Ldef/wg;->Fk()I

    move-result v1

    invoke-virtual {p2}, Ldef/wg;->Fk()I

    move-result v2

    if-ne v1, v2, :cond_a

    .line 217
    invoke-virtual {p1}, Ldef/wg;->Fk()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/wg;->el(I)V

    .line 222
    invoke-virtual {p1}, Ldef/wg;->Fj()I

    move-result v1

    invoke-virtual {p2}, Ldef/wg;->Fj()I

    move-result v2

    if-ne v1, v2, :cond_9

    .line 223
    invoke-virtual {p1}, Ldef/wg;->Fj()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/wg;->ek(I)V

    .line 227
    invoke-virtual {p1}, Ldef/wg;->Ei()J

    move-result-wide v1

    invoke-virtual {p2}, Ldef/wg;->Ei()J

    move-result-wide v3

    cmp-long v6, v1, v3

    if-nez v6, :cond_8

    .line 228
    invoke-virtual {p1}, Ldef/wg;->Ei()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ldef/wg;->aI(J)V

    .line 232
    invoke-virtual {p1}, Ldef/wg;->Ea()I

    move-result v1

    invoke-virtual {p2}, Ldef/wg;->Ea()I

    move-result v2

    if-ne v1, v2, :cond_7

    .line 233
    invoke-virtual {p1}, Ldef/wg;->Ea()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/wg;->dN(I)V

    .line 237
    invoke-virtual {p1}, Ldef/wg;->Fl()J

    move-result-wide v1

    invoke-virtual {p2}, Ldef/wg;->Fl()J

    move-result-wide v3

    cmp-long v6, v1, v3

    if-nez v6, :cond_6

    .line 238
    invoke-virtual {p1}, Ldef/wg;->Fl()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ldef/wg;->aJ(J)V

    .line 242
    invoke-virtual {p1}, Ldef/wg;->Fi()I

    move-result v1

    invoke-virtual {p2}, Ldef/wg;->Fi()I

    move-result v2

    if-ne v1, v2, :cond_5

    .line 243
    invoke-virtual {p1}, Ldef/wg;->Fi()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/wg;->ej(I)V

    .line 247
    invoke-virtual {p1}, Ldef/wg;->Fp()[B

    move-result-object v1

    invoke-virtual {p2}, Ldef/wg;->Fp()[B

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 248
    invoke-virtual {p1}, Ldef/wg;->Fp()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/wg;->B([B)V

    .line 252
    invoke-virtual {p1}, Ldef/wg;->Ch()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p2}, Ldef/wg;->Ch()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v1, v2, :cond_3

    .line 253
    invoke-virtual {p1}, Ldef/wg;->Ch()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 254
    invoke-virtual {p2}, Ldef/wg;->Ch()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 255
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 256
    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/sv;

    .line 257
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/sv;

    .line 258
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 259
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 261
    :try_start_0
    invoke-static {v3}, Ljava/nio/channels/Channels;->newChannel(Ljava/io/OutputStream;)Ljava/nio/channels/WritableByteChannel;

    move-result-object v6

    invoke-interface {v1, v6}, Ldef/sv;->a(Ljava/nio/channels/WritableByteChannel;)V

    .line 262
    invoke-static {v4}, Ljava/nio/channels/Channels;->newChannel(Ljava/io/OutputStream;)Ljava/nio/channels/WritableByteChannel;

    move-result-object v6

    invoke-interface {v2, v6}, Ldef/sv;->a(Ljava/nio/channels/WritableByteChannel;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 267
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 268
    invoke-virtual {v0, v1}, Ldef/wg;->b(Ldef/sv;)V

    goto :goto_0

    :cond_2
    const-string v3, "esds"

    .line 270
    invoke-interface {v1}, Ldef/sv;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "esds"

    invoke-interface {v2}, Ldef/sv;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 271
    move-object v3, v1

    check-cast v3, Ldef/aer;

    .line 272
    check-cast v2, Ldef/aer;

    .line 273
    invoke-virtual {v3}, Ldef/aer;->MJ()Ldef/afa;

    move-result-object v4

    invoke-virtual {v2}, Ldef/aer;->MJ()Ldef/afa;

    move-result-object v2

    invoke-direct {p0, v4, v2}, Lcom/googlecode/mp4parser/authoring/tracks/e;->a(Ldef/aeu;Ldef/aeu;)Ldef/afa;

    move-result-object v2

    .line 274
    invoke-virtual {v3, v2}, Ldef/aer;->a(Ldef/aeu;)V

    .line 275
    invoke-virtual {v0, v1}, Ldef/wg;->b(Ldef/sv;)V

    goto :goto_0

    :catch_0
    move-exception p1

    .line 264
    sget-object p2, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ldef/ahc;->logWarn(Ljava/lang/String;)V

    return-object v5

    :cond_3
    :goto_1
    return-object v0

    :cond_4
    return-object v5

    :cond_5
    return-object v5

    :cond_6
    return-object v5

    :cond_7
    return-object v5

    :cond_8
    return-object v5

    :cond_9
    return-object v5

    .line 219
    :cond_a
    sget-object p1, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    const-string p2, "ChannelCount differ"

    invoke-virtual {p1, p2}, Ldef/ahc;->logError(Ljava/lang/String;)V

    return-object v5

    :cond_b
    return-object v5

    .line 208
    :cond_c
    sget-object p1, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    const-string p2, "BytesPerSample differ"

    invoke-virtual {p1, p2}, Ldef/ahc;->logError(Ljava/lang/String;)V

    return-object v5

    :cond_d
    return-object v5

    .line 197
    :cond_e
    sget-object p1, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    const-string p2, "BytesPerFrame differ"

    invoke-virtual {p1, p2}, Ldef/ahc;->logError(Ljava/lang/String;)V

    return-object v5
.end method

.method private a(Ldef/wj;Ldef/wj;)Ldef/wj;
    .locals 2

    .line 102
    invoke-interface {p1}, Ldef/wj;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2}, Ldef/wj;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 104
    :cond_0
    instance-of v0, p1, Ldef/wl;

    if-eqz v0, :cond_1

    instance-of v0, p2, Ldef/wl;

    if-eqz v0, :cond_1

    .line 105
    check-cast p1, Ldef/wl;

    check-cast p2, Ldef/wl;

    invoke-direct {p0, p1, p2}, Lcom/googlecode/mp4parser/authoring/tracks/e;->a(Ldef/wl;Ldef/wl;)Ldef/wl;

    move-result-object p1

    return-object p1

    .line 106
    :cond_1
    instance-of v0, p1, Ldef/wg;

    if-eqz v0, :cond_2

    instance-of v0, p2, Ldef/wg;

    if-eqz v0, :cond_2

    .line 107
    check-cast p1, Ldef/wg;

    check-cast p2, Ldef/wg;

    invoke-direct {p0, p1, p2}, Lcom/googlecode/mp4parser/authoring/tracks/e;->a(Ldef/wg;Ldef/wg;)Ldef/wg;

    move-result-object p1

    return-object p1

    :cond_2
    return-object v1
.end method

.method private a(Ldef/wl;Ldef/wl;)Ldef/wl;
    .locals 7

    .line 114
    new-instance v0, Ldef/wl;

    invoke-direct {v0}, Ldef/wl;-><init>()V

    .line 115
    invoke-virtual {p1}, Ldef/wl;->FE()D

    move-result-wide v1

    invoke-virtual {p2}, Ldef/wl;->FE()D

    move-result-wide v3

    const/4 v5, 0x0

    cmpl-double v6, v1, v3

    if-nez v6, :cond_a

    .line 116
    invoke-virtual {p1}, Ldef/wl;->FE()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ldef/wl;->n(D)V

    .line 121
    invoke-virtual {p1}, Ldef/wl;->FG()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/wl;->bC(Ljava/lang/String;)V

    .line 122
    invoke-virtual {p1}, Ldef/wl;->getDepth()I

    move-result v1

    invoke-virtual {p2}, Ldef/wl;->getDepth()I

    move-result v2

    if-ne v1, v2, :cond_9

    .line 123
    invoke-virtual {p1}, Ldef/wl;->getDepth()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/wl;->eq(I)V

    .line 129
    invoke-virtual {p1}, Ldef/wl;->getFrameCount()I

    move-result v1

    invoke-virtual {p2}, Ldef/wl;->getFrameCount()I

    move-result v2

    if-ne v1, v2, :cond_8

    .line 130
    invoke-virtual {p1}, Ldef/wl;->getFrameCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/wl;->ep(I)V

    .line 136
    invoke-virtual {p1}, Ldef/wl;->getHeight()I

    move-result v1

    invoke-virtual {p2}, Ldef/wl;->getHeight()I

    move-result v2

    if-ne v1, v2, :cond_7

    .line 137
    invoke-virtual {p1}, Ldef/wl;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/wl;->setHeight(I)V

    .line 142
    invoke-virtual {p1}, Ldef/wl;->getWidth()I

    move-result v1

    invoke-virtual {p2}, Ldef/wl;->getWidth()I

    move-result v2

    if-ne v1, v2, :cond_6

    .line 143
    invoke-virtual {p1}, Ldef/wl;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/wl;->setWidth(I)V

    .line 149
    invoke-virtual {p1}, Ldef/wl;->FF()D

    move-result-wide v1

    invoke-virtual {p2}, Ldef/wl;->FF()D

    move-result-wide v3

    cmpl-double v6, v1, v3

    if-nez v6, :cond_5

    .line 150
    invoke-virtual {p1}, Ldef/wl;->FF()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ldef/wl;->o(D)V

    .line 156
    invoke-virtual {p1}, Ldef/wl;->FE()D

    move-result-wide v1

    invoke-virtual {p2}, Ldef/wl;->FE()D

    move-result-wide v3

    cmpl-double v6, v1, v3

    if-nez v6, :cond_4

    .line 157
    invoke-virtual {p1}, Ldef/wl;->FE()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ldef/wl;->n(D)V

    .line 163
    invoke-virtual {p1}, Ldef/wl;->Ch()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p2}, Ldef/wl;->Ch()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v1, v2, :cond_3

    .line 164
    invoke-virtual {p1}, Ldef/wl;->Ch()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 165
    invoke-virtual {p2}, Ldef/wl;->Ch()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 166
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 167
    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/sv;

    .line 168
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/sv;

    .line 169
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 170
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 172
    :try_start_0
    invoke-static {v3}, Ljava/nio/channels/Channels;->newChannel(Ljava/io/OutputStream;)Ljava/nio/channels/WritableByteChannel;

    move-result-object v6

    invoke-interface {v1, v6}, Ldef/sv;->a(Ljava/nio/channels/WritableByteChannel;)V

    .line 173
    invoke-static {v4}, Ljava/nio/channels/Channels;->newChannel(Ljava/io/OutputStream;)Ljava/nio/channels/WritableByteChannel;

    move-result-object v6

    invoke-interface {v2, v6}, Ldef/sv;->a(Ljava/nio/channels/WritableByteChannel;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 178
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 179
    invoke-virtual {v0, v1}, Ldef/wl;->b(Ldef/sv;)V

    goto :goto_0

    .line 181
    :cond_2
    instance-of v3, v1, Ldef/aeq;

    if-eqz v3, :cond_0

    instance-of v3, v2, Ldef/aeq;

    if-eqz v3, :cond_0

    .line 182
    move-object v3, v1

    check-cast v3, Ldef/aeq;

    invoke-virtual {v3}, Ldef/aeq;->MH()Ldef/aeu;

    move-result-object v4

    check-cast v2, Ldef/aeq;

    invoke-virtual {v2}, Ldef/aeq;->MH()Ldef/aeu;

    move-result-object v2

    invoke-direct {p0, v4, v2}, Lcom/googlecode/mp4parser/authoring/tracks/e;->a(Ldef/aeu;Ldef/aeu;)Ldef/afa;

    move-result-object v2

    .line 183
    invoke-virtual {v3, v2}, Ldef/aeq;->a(Ldef/aeu;)V

    .line 184
    invoke-virtual {v0, v1}, Ldef/wl;->b(Ldef/sv;)V

    goto :goto_0

    :catch_0
    move-exception p1

    .line 175
    sget-object p2, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ldef/ahc;->logWarn(Ljava/lang/String;)V

    return-object v5

    :cond_3
    :goto_1
    return-object v0

    .line 159
    :cond_4
    sget-object p1, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    const-string p2, "horizontal resolution differs"

    invoke-virtual {p1, p2}, Ldef/ahc;->logError(Ljava/lang/String;)V

    return-object v5

    .line 152
    :cond_5
    sget-object p1, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    const-string p2, "vert resolution differs"

    invoke-virtual {p1, p2}, Ldef/ahc;->logError(Ljava/lang/String;)V

    return-object v5

    .line 145
    :cond_6
    sget-object p1, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    const-string p2, "width differs"

    invoke-virtual {p1, p2}, Ldef/ahc;->logError(Ljava/lang/String;)V

    return-object v5

    .line 139
    :cond_7
    sget-object p1, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    const-string p2, "height differs"

    invoke-virtual {p1, p2}, Ldef/ahc;->logError(Ljava/lang/String;)V

    return-object v5

    .line 132
    :cond_8
    sget-object p1, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    const-string p2, "frame count differs"

    invoke-virtual {p1, p2}, Ldef/ahc;->logError(Ljava/lang/String;)V

    return-object v5

    .line 125
    :cond_9
    sget-object p1, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    const-string p2, "Depth differs"

    invoke-virtual {p1, p2}, Ldef/ahc;->logError(Ljava/lang/String;)V

    return-object v5

    .line 118
    :cond_a
    sget-object p1, Lcom/googlecode/mp4parser/authoring/tracks/e;->aKg:Ldef/ahc;

    const-string p2, "Horizontal Resolution differs"

    invoke-virtual {p1, p2}, Ldef/ahc;->logError(Ljava/lang/String;)V

    return-object v5
.end method

.method public static varargs a([Ldef/abf;)Ljava/lang/String;
    .locals 6

    const-string v0, ""

    .line 49
    array-length v1, p0

    const/4 v2, 0x0

    move-object v3, v0

    const/4 v0, 0x0

    :goto_0
    if-lt v0, v1, :cond_0

    .line 52
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x3

    invoke-virtual {v3, v2, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 49
    :cond_0
    aget-object v4, p0, v0

    .line 50
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v4}, Ldef/abf;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " + "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 379
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bcu:Ldef/uk;

    return-object v0
.end method

.method public JJ()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;"
        }
    .end annotation

    .line 399
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Ldef/abf;->JJ()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    aget-object v0, v0, v1

    invoke-interface {v0}, Ldef/abf;->JJ()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 400
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 401
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-lt v4, v3, :cond_4

    .line 404
    new-instance v5, Ljava/util/LinkedList;

    invoke-direct {v5}, Ljava/util/LinkedList;-><init>()V

    .line 405
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-object v5

    :cond_0
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, [I

    .line 406
    array-length v8, v7

    const/4 v0, 0x0

    :goto_2
    if-lt v0, v8, :cond_1

    goto :goto_1

    :cond_1
    aget v2, v7, v0

    .line 407
    invoke-virtual {v5}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_3

    invoke-virtual {v5}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/ta$a;

    invoke-virtual {v3}, Ldef/ta$a;->getOffset()I

    move-result v3

    if-eq v3, v2, :cond_2

    goto :goto_3

    .line 411
    :cond_2
    invoke-virtual {v5}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/ta$a;

    .line 412
    invoke-virtual {v2}, Ldef/ta$a;->getCount()I

    move-result v3

    add-int/2addr v3, v4

    invoke-virtual {v2, v3}, Ldef/ta$a;->setCount(I)V

    goto :goto_4

    .line 408
    :cond_3
    :goto_3
    new-instance v3, Ldef/ta$a;

    invoke-direct {v3, v4, v2}, Ldef/ta$a;-><init>(II)V

    .line 409
    invoke-virtual {v5, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 401
    :cond_4
    aget-object v5, v2, v4

    .line 402
    invoke-interface {v5}, Ldef/abf;->JJ()Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Ldef/ta;->E(Ljava/util/List;)[I

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    return-object v0
.end method

.method public JK()[J
    .locals 15

    .line 423
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Ldef/abf;->JK()[J

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    aget-object v0, v0, v1

    invoke-interface {v0}, Ldef/abf;->JK()[J

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_3

    .line 425
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-lt v3, v2, :cond_2

    .line 428
    new-array v5, v4, [J

    const-wide/16 v2, 0x0

    .line 432
    iget-object v6, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    array-length v7, v6

    move-wide v9, v2

    const/4 v0, 0x0

    const/4 v8, 0x0

    :goto_1
    if-lt v8, v7, :cond_0

    return-object v5

    :cond_0
    aget-object v11, v6, v8

    .line 433
    invoke-interface {v11}, Ldef/abf;->JK()[J

    move-result-object v12

    array-length v13, v12

    move v2, v0

    const/4 v0, 0x0

    :goto_2
    if-lt v0, v13, :cond_1

    .line 436
    invoke-interface {v11}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v3, v0

    add-long/2addr v9, v3

    add-int/lit8 v8, v8, 0x1

    move v0, v2

    goto :goto_1

    .line 433
    :cond_1
    aget-wide v3, v12, v0

    add-int/lit8 v14, v2, 0x1

    add-long/2addr v3, v9

    .line 434
    aput-wide v3, v5, v2

    add-int/lit8 v0, v0, 0x1

    move v2, v14

    goto :goto_2

    .line 425
    :cond_2
    aget-object v5, v0, v3

    .line 426
    invoke-interface {v5}, Ldef/abf;->JK()[J

    move-result-object v5

    array-length v5, v5

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method

.method public JL()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/uj$a;",
            ">;"
        }
    .end annotation

    .line 445
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    aget-object v0, v0, v1

    invoke-interface {v0}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 446
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 447
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    array-length v3, v2

    :goto_0
    if-lt v1, v3, :cond_0

    return-object v0

    :cond_0
    aget-object v4, v2, v1

    .line 448
    invoke-interface {v4}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public JM()Ldef/us;
    .locals 2

    .line 465
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Ldef/abf;->JM()Ldef/us;

    move-result-object v0

    return-object v0
.end method

.method public JY()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    .line 369
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 371
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v2, :cond_0

    return-object v0

    :cond_0
    aget-object v4, v1, v3

    .line 372
    invoke-interface {v4}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public declared-synchronized JZ()[J
    .locals 12

    monitor-enter p0

    .line 384
    :try_start_0
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-lt v3, v1, :cond_2

    .line 387
    new-array v0, v4, [J

    .line 390
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    array-length v3, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    if-lt v4, v3, :cond_0

    .line 395
    monitor-exit p0

    return-object v0

    .line 390
    :cond_0
    :try_start_1
    aget-object v6, v1, v4

    .line 391
    invoke-interface {v6}, Ldef/abf;->JZ()[J

    move-result-object v6

    array-length v7, v6

    move v8, v5

    const/4 v5, 0x0

    :goto_2
    if-lt v5, v7, :cond_1

    add-int/lit8 v4, v4, 0x1

    move v5, v8

    goto :goto_1

    :cond_1
    aget-wide v9, v6, v5

    add-int/lit8 v11, v8, 0x1

    .line 392
    aput-wide v9, v0, v8

    add-int/lit8 v5, v5, 0x1

    move v8, v11

    goto :goto_2

    .line 384
    :cond_2
    aget-object v5, v0, v3

    .line 385
    invoke-interface {v5}, Ldef/abf;->JZ()[J

    move-result-object v5

    array-length v5, v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 382
    monitor-exit p0

    throw v0
.end method

.method public Ka()Ldef/abg;
    .locals 2

    .line 457
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    return-object v0
.end method

.method public close()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v1, :cond_0

    return-void

    :cond_0
    aget-object v3, v0, v2

    .line 73
    invoke-interface {v3}, Ldef/abf;->close()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public getHandler()Ljava/lang/String;
    .locals 2

    .line 461
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/e;->bct:[Ldef/abf;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
