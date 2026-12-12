.class public final Ldef/wl;
.super Ldef/we;
.source "VisualSampleEntry.java"

# interfaces
.implements Ldef/tb;


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final aMD:Ljava/lang/String; = "mp4v"

.field public static final aME:Ljava/lang/String; = "s263"

.field public static final aNK:Ljava/lang/String; = "avc1"

.field public static final aNL:Ljava/lang/String; = "avc3"

.field public static final aNM:Ljava/lang/String; = "drmi"

.field public static final aNN:Ljava/lang/String; = "hev1"

.field public static final aNU:Ljava/lang/String; = "encv"

.field public static final aOw:Ljava/lang/String; = "hvc1"


# instance fields
.field private aOA:I

.field private aOB:[J

.field private aOx:D

.field private aOy:D

.field private aOz:Ljava/lang/String;

.field private awx:I

.field private height:I

.field private width:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const-string v0, "avc1"

    .line 83
    invoke-direct {p0, v0}, Ldef/we;-><init>(Ljava/lang/String;)V

    const-wide/high16 v0, 0x4052000000000000L    # 72.0

    .line 74
    iput-wide v0, p0, Ldef/wl;->aOx:D

    .line 75
    iput-wide v0, p0, Ldef/wl;->aOy:D

    const/4 v0, 0x1

    .line 76
    iput v0, p0, Ldef/wl;->awx:I

    const-string v0, ""

    .line 77
    iput-object v0, p0, Ldef/wl;->aOz:Ljava/lang/String;

    const/16 v0, 0x18

    .line 78
    iput v0, p0, Ldef/wl;->aOA:I

    const/4 v0, 0x3

    .line 80
    new-array v0, v0, [J

    iput-object v0, p0, Ldef/wl;->aOB:[J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 87
    invoke-direct {p0, p1}, Ldef/we;-><init>(Ljava/lang/String;)V

    const-wide/high16 v0, 0x4052000000000000L    # 72.0

    .line 74
    iput-wide v0, p0, Ldef/wl;->aOx:D

    .line 75
    iput-wide v0, p0, Ldef/wl;->aOy:D

    const/4 p1, 0x1

    .line 76
    iput p1, p0, Ldef/wl;->awx:I

    const-string p1, ""

    .line 77
    iput-object p1, p0, Ldef/wl;->aOz:Ljava/lang/String;

    const/16 p1, 0x18

    .line 78
    iput p1, p0, Ldef/wl;->aOA:I

    const/4 p1, 0x3

    .line 80
    new-array p1, p1, [J

    iput-object p1, p0, Ldef/wl;->aOB:[J

    return-void
.end method


# virtual methods
.method public FE()D
    .locals 2

    .line 111
    iget-wide v0, p0, Ldef/wl;->aOx:D

    return-wide v0
.end method

.method public FF()D
    .locals 2

    .line 119
    iget-wide v0, p0, Ldef/wl;->aOy:D

    return-wide v0
.end method

.method public FG()Ljava/lang/String;
    .locals 1

    .line 135
    iget-object v0, p0, Ldef/wl;->aOz:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 152
    invoke-interface {p1}, Ldef/aap;->position()J

    move-result-wide v0

    add-long/2addr v0, p3

    const/16 p2, 0x4e

    .line 153
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 154
    invoke-interface {p1, p2}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    const/4 v2, 0x6

    .line 155
    invoke-virtual {p2, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 156
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v2

    iput v2, p0, Ldef/wl;->aLm:I

    .line 158
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    .line 160
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    .line 162
    iget-object v2, p0, Ldef/wl;->aOB:[J

    const/4 v3, 0x0

    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    aput-wide v4, v2, v3

    .line 163
    iget-object v2, p0, Ldef/wl;->aOB:[J

    const/4 v3, 0x1

    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    aput-wide v4, v2, v3

    .line 164
    iget-object v2, p0, Ldef/wl;->aOB:[J

    const/4 v3, 0x2

    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    aput-wide v4, v2, v3

    .line 165
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v2

    iput v2, p0, Ldef/wl;->width:I

    .line 166
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v2

    iput v2, p0, Ldef/wl;->height:I

    .line 167
    invoke-static {p2}, Ldef/sm;->u(Ljava/nio/ByteBuffer;)D

    move-result-wide v2

    iput-wide v2, p0, Ldef/wl;->aOx:D

    .line 168
    invoke-static {p2}, Ldef/sm;->u(Ljava/nio/ByteBuffer;)D

    move-result-wide v2

    iput-wide v2, p0, Ldef/wl;->aOy:D

    .line 169
    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    .line 171
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v2

    iput v2, p0, Ldef/wl;->awx:I

    .line 172
    invoke-static {p2}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v2

    const/16 v3, 0x1f

    if-le v2, v3, :cond_0

    const/16 v2, 0x1f

    .line 177
    :cond_0
    new-array v4, v2, [B

    .line 178
    invoke-virtual {p2, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 179
    invoke-static {v4}, Ldef/sr;->y([B)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Ldef/wl;->aOz:Ljava/lang/String;

    if-ge v2, v3, :cond_1

    sub-int/2addr v3, v2

    .line 181
    new-array v2, v3, [B

    .line 182
    invoke-virtual {p2, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 185
    :cond_1
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v2

    iput v2, p0, Ldef/wl;->aOA:I

    .line 186
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    .line 190
    new-instance p2, Ldef/wl$1;

    invoke-direct {p2, p0, v0, v1, p1}, Ldef/wl$1;-><init>(Ldef/wl;JLdef/aap;)V

    const-wide/16 v0, 0x4e

    sub-long/2addr p3, v0

    .line 229
    invoke-virtual {p0, p2, p3, p4, p5}, Ldef/wl;->a(Ldef/aap;JLdef/si;)V

    return-void
.end method

.method public a(Ljava/nio/channels/WritableByteChannel;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 236
    invoke-virtual {p0}, Ldef/wl;->JD()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    const/16 v0, 0x4e

    .line 237
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x6

    .line 238
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 239
    iget v1, p0, Ldef/wl;->aLm:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    const/4 v1, 0x0

    .line 240
    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 241
    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 242
    iget-object v2, p0, Ldef/wl;->aOB:[J

    aget-wide v3, v2, v1

    invoke-static {v0, v3, v4}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 243
    iget-object v2, p0, Ldef/wl;->aOB:[J

    const/4 v3, 0x1

    aget-wide v3, v2, v3

    invoke-static {v0, v3, v4}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 244
    iget-object v2, p0, Ldef/wl;->aOB:[J

    const/4 v3, 0x2

    aget-wide v3, v2, v3

    invoke-static {v0, v3, v4}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 246
    invoke-virtual {p0}, Ldef/wl;->getWidth()I

    move-result v2

    invoke-static {v0, v2}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 247
    invoke-virtual {p0}, Ldef/wl;->getHeight()I

    move-result v2

    invoke-static {v0, v2}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 249
    invoke-virtual {p0}, Ldef/wl;->FE()D

    move-result-wide v2

    invoke-static {v0, v2, v3}, Ldef/so;->a(Ljava/nio/ByteBuffer;D)V

    .line 250
    invoke-virtual {p0}, Ldef/wl;->FF()D

    move-result-wide v2

    invoke-static {v0, v2, v3}, Ldef/so;->a(Ljava/nio/ByteBuffer;D)V

    const-wide/16 v2, 0x0

    .line 253
    invoke-static {v0, v2, v3}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 254
    invoke-virtual {p0}, Ldef/wl;->getFrameCount()I

    move-result v2

    invoke-static {v0, v2}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 255
    invoke-virtual {p0}, Ldef/wl;->FG()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldef/sr;->bl(Ljava/lang/String;)I

    move-result v2

    invoke-static {v0, v2}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 256
    invoke-virtual {p0}, Ldef/wl;->FG()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldef/sr;->bi(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 257
    invoke-virtual {p0}, Ldef/wl;->FG()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldef/sr;->bl(Ljava/lang/String;)I

    move-result v2

    :goto_0
    const/16 v3, 0x1f

    if-lt v2, v3, :cond_0

    .line 262
    invoke-virtual {p0}, Ldef/wl;->getDepth()I

    move-result v1

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    const v1, 0xffff

    .line 263
    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 265
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 267
    invoke-virtual {p0, p1}, Ldef/wl;->b(Ljava/nio/channels/WritableByteChannel;)V

    return-void

    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 260
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    goto :goto_0
.end method

.method public bC(Ljava/lang/String;)V
    .locals 0

    .line 139
    iput-object p1, p0, Ldef/wl;->aOz:Ljava/lang/String;

    return-void
.end method

.method public ep(I)V
    .locals 0

    .line 131
    iput p1, p0, Ldef/wl;->awx:I

    return-void
.end method

.method public eq(I)V
    .locals 0

    .line 147
    iput p1, p0, Ldef/wl;->aOA:I

    return-void
.end method

.method public getDepth()I
    .locals 1

    .line 143
    iget v0, p0, Ldef/wl;->aOA:I

    return v0
.end method

.method public getFrameCount()I
    .locals 1

    .line 127
    iget v0, p0, Ldef/wl;->awx:I

    return v0
.end method

.method public getHeight()I
    .locals 1

    .line 103
    iget v0, p0, Ldef/wl;->height:I

    return v0
.end method

.method public getSize()J
    .locals 7

    .line 274
    invoke-virtual {p0}, Ldef/wl;->JE()J

    move-result-wide v0

    const-wide/16 v2, 0x4e

    add-long/2addr v0, v2

    .line 276
    iget-boolean v2, p0, Ldef/wl;->aNC:Z

    if-nez v2, :cond_1

    const-wide/16 v2, 0x8

    add-long/2addr v2, v0

    const-wide v4, 0x100000000L

    cmp-long v6, v2, v4

    if-ltz v6, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    goto :goto_1

    :cond_1
    :goto_0
    const/16 v2, 0x10

    :goto_1
    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getWidth()I
    .locals 1

    .line 95
    iget v0, p0, Ldef/wl;->width:I

    return v0
.end method

.method public n(D)V
    .locals 0

    .line 115
    iput-wide p1, p0, Ldef/wl;->aOx:D

    return-void
.end method

.method public o(D)V
    .locals 0

    .line 123
    iput-wide p1, p0, Ldef/wl;->aOy:D

    return-void
.end method

.method public setHeight(I)V
    .locals 0

    .line 107
    iput p1, p0, Ldef/wl;->height:I

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 0

    .line 91
    iput-object p1, p0, Ldef/wl;->type:Ljava/lang/String;

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    .line 99
    iput p1, p0, Ldef/wl;->width:I

    return-void
.end method
