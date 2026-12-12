.class public final Ldef/wg;
.super Ldef/we;
.source "AudioSampleEntry.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final aMD:Ljava/lang/String; = "samr"

.field public static final aME:Ljava/lang/String; = "sawb"

.field public static final aNK:Ljava/lang/String; = "mp4a"

.field public static final aNL:Ljava/lang/String; = "drms"

.field public static final aNM:Ljava/lang/String; = "alac"

.field public static final aNN:Ljava/lang/String; = "owma"

.field public static final aNO:Ljava/lang/String; = "ac-3"

.field public static final aNP:Ljava/lang/String; = "ec-3"

.field public static final aNQ:Ljava/lang/String; = "mlpa"

.field public static final aNR:Ljava/lang/String; = "dtsl"

.field public static final aNS:Ljava/lang/String; = "dtsh"

.field public static final aNT:Ljava/lang/String; = "dtse"

.field public static final aNU:Ljava/lang/String; = "enca"


# instance fields
.field private aMW:J

.field private aNV:I

.field private aNW:I

.field private aNX:I

.field private aNY:I

.field private aNZ:J

.field private aOa:J

.field private aOb:J

.field private aOc:J

.field private aOd:I

.field private aOe:J

.field private aOf:[B

.field private axt:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 78
    invoke-direct {p0, p1}, Ldef/we;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public B([B)V
    .locals 0

    .line 187
    iput-object p1, p0, Ldef/wg;->aOf:[B

    return-void
.end method

.method public Ea()I
    .locals 1

    .line 90
    iget v0, p0, Ldef/wg;->axt:I

    return v0
.end method

.method public Ei()J
    .locals 2

    .line 94
    iget-wide v0, p0, Ldef/wg;->aMW:J

    return-wide v0
.end method

.method public Fi()I
    .locals 1

    .line 98
    iget v0, p0, Ldef/wg;->aNW:I

    return v0
.end method

.method public Fj()I
    .locals 1

    .line 102
    iget v0, p0, Ldef/wg;->aNX:I

    return v0
.end method

.method public Fk()I
    .locals 1

    .line 106
    iget v0, p0, Ldef/wg;->aNY:I

    return v0
.end method

.method public Fl()J
    .locals 2

    .line 110
    iget-wide v0, p0, Ldef/wg;->aNZ:J

    return-wide v0
.end method

.method public Fm()J
    .locals 2

    .line 114
    iget-wide v0, p0, Ldef/wg;->aOa:J

    return-wide v0
.end method

.method public Fn()J
    .locals 2

    .line 118
    iget-wide v0, p0, Ldef/wg;->aOb:J

    return-wide v0
.end method

.method public Fo()J
    .locals 2

    .line 122
    iget-wide v0, p0, Ldef/wg;->aOc:J

    return-wide v0
.end method

.method public Fp()[B
    .locals 1

    .line 127
    iget-object v0, p0, Ldef/wg;->aOf:[B

    return-object v0
.end method

.method public Fq()I
    .locals 1

    .line 131
    iget v0, p0, Ldef/wg;->aOd:I

    return v0
.end method

.method public Fr()J
    .locals 2

    .line 135
    iget-wide v0, p0, Ldef/wg;->aOe:J

    return-wide v0
.end method

.method public a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 p2, 0x1c

    .line 192
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 193
    invoke-interface {p1, p2}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    const/4 v0, 0x6

    .line 194
    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 195
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wg;->aLm:I

    .line 199
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wg;->aNW:I

    .line 202
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wg;->aOd:I

    .line 203
    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/wg;->aOe:J

    .line 205
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wg;->aNV:I

    .line 206
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wg;->axt:I

    .line 208
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wg;->aNX:I

    .line 210
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wg;->aNY:I

    .line 212
    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/wg;->aMW:J

    .line 213
    iget-object p2, p0, Ldef/wg;->type:Ljava/lang/String;

    const-string v0, "mlpa"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/16 v0, 0x10

    if-nez p2, :cond_0

    .line 214
    iget-wide v1, p0, Ldef/wg;->aMW:J

    ushr-long/2addr v1, v0

    iput-wide v1, p0, Ldef/wg;->aMW:J

    .line 219
    :cond_0
    iget p2, p0, Ldef/wg;->aNW:I

    const/4 v1, 0x1

    if-ne p2, v1, :cond_1

    .line 220
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 221
    invoke-interface {p1, p2}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    .line 222
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 223
    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    iput-wide v2, p0, Ldef/wg;->aNZ:J

    .line 224
    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    iput-wide v2, p0, Ldef/wg;->aOa:J

    .line 225
    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    iput-wide v2, p0, Ldef/wg;->aOb:J

    .line 226
    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    iput-wide v2, p0, Ldef/wg;->aOc:J

    .line 228
    :cond_1
    iget p2, p0, Ldef/wg;->aNW:I

    const/16 v2, 0x24

    const/4 v3, 0x2

    if-ne p2, v3, :cond_2

    .line 229
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 230
    invoke-interface {p1, p2}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    .line 231
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 232
    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    iput-wide v4, p0, Ldef/wg;->aNZ:J

    .line 233
    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    iput-wide v4, p0, Ldef/wg;->aOa:J

    .line 234
    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    iput-wide v4, p0, Ldef/wg;->aOb:J

    .line 235
    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    iput-wide v4, p0, Ldef/wg;->aOc:J

    const/16 v4, 0x14

    .line 236
    new-array v4, v4, [B

    iput-object v4, p0, Ldef/wg;->aOf:[B

    .line 237
    iget-object v4, p0, Ldef/wg;->aOf:[B

    invoke-virtual {p2, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    :cond_2
    const-string p2, "owma"

    .line 240
    iget-object v4, p0, Ldef/wg;->type:Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const-wide/16 v4, 0x1c

    const/4 v6, 0x0

    if-eqz p2, :cond_5

    .line 241
    sget-object p2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string p5, "owma"

    invoke-virtual {p2, p5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sub-long/2addr p3, v4

    .line 243
    iget p2, p0, Ldef/wg;->aNW:I

    if-ne p2, v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    int-to-long v0, v0

    sub-long/2addr p3, v0

    .line 244
    iget p2, p0, Ldef/wg;->aNW:I

    if-ne p2, v3, :cond_4

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    int-to-long v0, v2

    sub-long/2addr p3, v0

    .line 245
    invoke-static {p3, p4}, Ldef/agv;->bA(J)I

    move-result p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 246
    invoke-interface {p1, p2}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    .line 248
    new-instance p1, Ldef/wg$1;

    invoke-direct {p1, p0, p3, p4, p2}, Ldef/wg$1;-><init>(Ldef/wg;JLjava/nio/ByteBuffer;)V

    invoke-virtual {p0, p1}, Ldef/wg;->b(Ldef/sv;)V

    goto :goto_4

    :cond_5
    const/4 p2, 0x0

    sub-long/2addr p3, v4

    .line 281
    iget p2, p0, Ldef/wg;->aNW:I

    if-ne p2, v1, :cond_6

    goto :goto_2

    :cond_6
    const/4 v0, 0x0

    :goto_2
    int-to-long v0, v0

    sub-long/2addr p3, v0

    .line 282
    iget p2, p0, Ldef/wg;->aNW:I

    if-ne p2, v3, :cond_7

    goto :goto_3

    :cond_7
    const/4 v2, 0x0

    :goto_3
    int-to-long v0, v2

    sub-long/2addr p3, v0

    .line 279
    invoke-virtual {p0, p1, p3, p4, p5}, Ldef/wg;->a(Ldef/aap;JLdef/si;)V

    :goto_4
    return-void
.end method

.method public a(Ljava/nio/channels/WritableByteChannel;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 288
    invoke-virtual {p0}, Ldef/wg;->JD()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 290
    iget v0, p0, Ldef/wg;->aNW:I

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    const/16 v0, 0x10

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/lit8 v0, v0, 0x1c

    .line 291
    iget v4, p0, Ldef/wg;->aNW:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_1

    const/16 v1, 0x24

    :cond_1
    add-int/2addr v0, v1

    .line 289
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x6

    .line 292
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 293
    iget v1, p0, Ldef/wg;->aLm:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 294
    iget v1, p0, Ldef/wg;->aNW:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 295
    iget v1, p0, Ldef/wg;->aOd:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 296
    iget-wide v6, p0, Ldef/wg;->aOe:J

    invoke-static {v0, v6, v7}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 297
    iget v1, p0, Ldef/wg;->aNV:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 298
    iget v1, p0, Ldef/wg;->axt:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 299
    iget v1, p0, Ldef/wg;->aNX:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 300
    iget v1, p0, Ldef/wg;->aNY:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 302
    iget-object v1, p0, Ldef/wg;->type:Ljava/lang/String;

    const-string v4, "mlpa"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 303
    invoke-virtual {p0}, Ldef/wg;->Ei()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    goto :goto_1

    .line 305
    :cond_2
    invoke-virtual {p0}, Ldef/wg;->Ei()J

    move-result-wide v6

    shl-long v1, v6, v2

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 308
    :goto_1
    iget v1, p0, Ldef/wg;->aNW:I

    if-ne v1, v3, :cond_3

    .line 309
    iget-wide v1, p0, Ldef/wg;->aNZ:J

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 310
    iget-wide v1, p0, Ldef/wg;->aOa:J

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 311
    iget-wide v1, p0, Ldef/wg;->aOb:J

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 312
    iget-wide v1, p0, Ldef/wg;->aOc:J

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 315
    :cond_3
    iget v1, p0, Ldef/wg;->aNW:I

    if-ne v1, v5, :cond_4

    .line 316
    iget-wide v1, p0, Ldef/wg;->aNZ:J

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 317
    iget-wide v1, p0, Ldef/wg;->aOa:J

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 318
    iget-wide v1, p0, Ldef/wg;->aOb:J

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 319
    iget-wide v1, p0, Ldef/wg;->aOc:J

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 320
    iget-object v1, p0, Ldef/wg;->aOf:[B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 322
    :cond_4
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 323
    invoke-virtual {p0, p1}, Ldef/wg;->b(Ljava/nio/channels/WritableByteChannel;)V

    return-void
.end method

.method public aI(J)V
    .locals 0

    .line 147
    iput-wide p1, p0, Ldef/wg;->aMW:J

    return-void
.end method

.method public aJ(J)V
    .locals 0

    .line 163
    iput-wide p1, p0, Ldef/wg;->aNZ:J

    return-void
.end method

.method public aK(J)V
    .locals 0

    .line 167
    iput-wide p1, p0, Ldef/wg;->aOa:J

    return-void
.end method

.method public aL(J)V
    .locals 0

    .line 171
    iput-wide p1, p0, Ldef/wg;->aOb:J

    return-void
.end method

.method public aM(J)V
    .locals 0

    .line 175
    iput-wide p1, p0, Ldef/wg;->aOc:J

    return-void
.end method

.method public aN(J)V
    .locals 0

    .line 183
    iput-wide p1, p0, Ldef/wg;->aOe:J

    return-void
.end method

.method public dN(I)V
    .locals 0

    .line 143
    iput p1, p0, Ldef/wg;->axt:I

    return-void
.end method

.method public ei(I)V
    .locals 0

    .line 139
    iput p1, p0, Ldef/wg;->aNV:I

    return-void
.end method

.method public ej(I)V
    .locals 0

    .line 151
    iput p1, p0, Ldef/wg;->aNW:I

    return-void
.end method

.method public ek(I)V
    .locals 0

    .line 155
    iput p1, p0, Ldef/wg;->aNX:I

    return-void
.end method

.method public el(I)V
    .locals 0

    .line 159
    iput p1, p0, Ldef/wg;->aNY:I

    return-void
.end method

.method public em(I)V
    .locals 0

    .line 179
    iput p1, p0, Ldef/wg;->aOd:I

    return-void
.end method

.method public getChannelCount()I
    .locals 1

    .line 86
    iget v0, p0, Ldef/wg;->aNV:I

    return v0
.end method

.method public getSize()J
    .locals 8

    .line 329
    iget v0, p0, Ldef/wg;->aNW:I

    const/4 v1, 0x0

    const/16 v2, 0x10

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    const/16 v0, 0x10

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/lit8 v0, v0, 0x1c

    .line 330
    iget v3, p0, Ldef/wg;->aNW:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    const/16 v1, 0x24

    :cond_1
    add-int/2addr v0, v1

    int-to-long v0, v0

    invoke-virtual {p0}, Ldef/wg;->JE()J

    move-result-wide v3

    add-long/2addr v0, v3

    .line 331
    iget-boolean v3, p0, Ldef/wg;->aNC:Z

    if-nez v3, :cond_3

    const-wide/16 v3, 0x8

    add-long/2addr v3, v0

    const-wide v5, 0x100000000L

    cmp-long v7, v3, v5

    if-ltz v7, :cond_2

    goto :goto_1

    :cond_2
    const/16 v2, 0x8

    :cond_3
    :goto_1
    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public setType(Ljava/lang/String;)V
    .locals 0

    .line 82
    iput-object p1, p0, Ldef/wg;->type:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 338
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioSampleEntry{bytesPerSample="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 339
    iget-wide v1, p0, Ldef/wg;->aOc:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", bytesPerFrame="

    .line 340
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/wg;->aOb:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", bytesPerPacket="

    .line 341
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/wg;->aOa:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", samplesPerPacket="

    .line 342
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/wg;->aNZ:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", packetSize="

    .line 343
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/wg;->aNY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", compressionId="

    .line 344
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/wg;->aNX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", soundVersion="

    .line 345
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/wg;->aNW:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sampleRate="

    .line 346
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/wg;->aMW:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", sampleSize="

    .line 347
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/wg;->axt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channelCount="

    .line 348
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/wg;->aNV:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", boxes="

    .line 349
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/wg;->Ch()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 350
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 338
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
