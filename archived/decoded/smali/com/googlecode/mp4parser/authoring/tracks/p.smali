.class public Lcom/googlecode/mp4parser/authoring/tracks/p;
.super Ldef/aay;
.source "MP3TrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/googlecode/mp4parser/authoring/tracks/p$a;
    }
.end annotation


# static fields
.field private static final bfA:[I

.field private static final bfB:[I

.field private static final bfC:I = 0x480

.field private static final bfD:I = 0x6b

.field private static final bfE:I = 0x5

.field private static final bfy:I = 0x3

.field private static final bfz:I = 0x1


# instance fields
.field private final aND:Ldef/aap;

.field private aNE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation
.end field

.field baO:Ldef/uk;

.field baT:Ldef/abg;

.field bbT:J

.field bbU:J

.field bfF:Lcom/googlecode/mp4parser/authoring/tracks/p$a;

.field private bfG:[J


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x4

    .line 33
    new-array v1, v0, [I

    const/4 v2, 0x0

    const v3, 0xac44

    aput v3, v1, v2

    const v2, 0xbb80

    const/4 v3, 0x1

    aput v2, v1, v3

    const/16 v4, 0x7d00

    const/4 v5, 0x2

    aput v4, v1, v5

    sput-object v1, Lcom/googlecode/mp4parser/authoring/tracks/p;->bfA:[I

    const/16 v1, 0x10

    .line 34
    new-array v1, v1, [I

    aput v4, v1, v3

    const v3, 0x9c40

    aput v3, v1, v5

    const/4 v3, 0x3

    aput v2, v1, v3

    const v2, 0xdac0

    aput v2, v1, v0

    const/4 v0, 0x5

    const v2, 0xfa00

    aput v2, v1, v0

    const/4 v0, 0x6

    const v2, 0x13880

    aput v2, v1, v0

    const/4 v0, 0x7

    const v2, 0x17700

    aput v2, v1, v0

    const/16 v0, 0x8

    const v2, 0x1b580

    aput v2, v1, v0

    const/16 v0, 0x9

    const v2, 0x1f400

    aput v2, v1, v0

    const/16 v0, 0xa

    const v2, 0x27100

    aput v2, v1, v0

    const/16 v0, 0xb

    const v2, 0x2ee00

    aput v2, v1, v0

    const/16 v0, 0xc

    const v2, 0x36b00

    aput v2, v1, v0

    const/16 v0, 0xd

    const v2, 0x3e800

    aput v2, v1, v0

    const/16 v0, 0xe

    const v2, 0x4e200

    aput v2, v1, v0

    sput-object v1, Lcom/googlecode/mp4parser/authoring/tracks/p;->bfB:[I

    return-void
.end method

.method public constructor <init>(Ldef/aap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "eng"

    .line 53
    invoke-direct {p0, p1, v0}, Lcom/googlecode/mp4parser/authoring/tracks/p;-><init>(Ldef/aap;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ldef/aap;Ljava/lang/String;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldef/aay;-><init>(Ljava/lang/String;)V

    .line 41
    new-instance v0, Ldef/abg;

    invoke-direct {v0}, Ldef/abg;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->baT:Ldef/abg;

    .line 62
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->aND:Ldef/aap;

    .line 63
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->aNE:Ljava/util/List;

    .line 64
    invoke-direct {p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/p;->d(Ldef/aap;)Lcom/googlecode/mp4parser/authoring/tracks/p$a;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->bfF:Lcom/googlecode/mp4parser/authoring/tracks/p$a;

    .line 66
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->bfF:Lcom/googlecode/mp4parser/authoring/tracks/p$a;

    iget p1, p1, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bcb:I

    int-to-double v0, p1

    const-wide/high16 v2, 0x4092000000000000L    # 1152.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    .line 67
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->aNE:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v0

    .line 70
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    .line 71
    iget-object v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->aNE:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const-wide/16 v5, 0x0

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    if-nez v7, :cond_1

    const-wide/16 v0, 0x8

    mul-long v5, v5, v0

    long-to-double v0, v5

    .line 90
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    double-to-int p1, v0

    int-to-long v0, p1

    iput-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->bbU:J

    .line 92
    new-instance p1, Ldef/uk;

    invoke-direct {p1}, Ldef/uk;-><init>()V

    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->baO:Ldef/uk;

    .line 93
    new-instance p1, Ldef/wg;

    const-string v0, "mp4a"

    invoke-direct {p1, v0}, Ldef/wg;-><init>(Ljava/lang/String;)V

    .line 94
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->bfF:Lcom/googlecode/mp4parser/authoring/tracks/p$a;

    iget v0, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->aNV:I

    invoke-virtual {p1, v0}, Ldef/wg;->ei(I)V

    .line 95
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->bfF:Lcom/googlecode/mp4parser/authoring/tracks/p$a;

    iget v0, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bcb:I

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Ldef/wg;->aI(J)V

    const/4 v0, 0x1

    .line 96
    invoke-virtual {p1, v0}, Ldef/wg;->eh(I)V

    const/16 v0, 0x10

    .line 97
    invoke-virtual {p1, v0}, Ldef/wg;->dN(I)V

    .line 100
    new-instance v0, Ldef/aer;

    invoke-direct {v0}, Ldef/aer;-><init>()V

    .line 101
    new-instance v1, Ldef/afa;

    invoke-direct {v1}, Ldef/afa;-><init>()V

    .line 102
    invoke-virtual {v1, v8}, Ldef/afa;->gP(I)V

    .line 104
    new-instance v2, Ldef/afh;

    invoke-direct {v2}, Ldef/afh;-><init>()V

    const/4 v3, 0x2

    .line 105
    invoke-virtual {v2, v3}, Ldef/afh;->gX(I)V

    .line 106
    invoke-virtual {v1, v2}, Ldef/afa;->a(Ldef/afh;)V

    .line 108
    new-instance v2, Ldef/aex;

    invoke-direct {v2}, Ldef/aex;-><init>()V

    const/16 v3, 0x6b

    .line 109
    invoke-virtual {v2, v3}, Ldef/aex;->gL(I)V

    const/4 v3, 0x5

    .line 110
    invoke-virtual {v2, v3}, Ldef/aex;->setStreamType(I)V

    .line 111
    iget-wide v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->bbT:J

    invoke-virtual {v2, v3, v4}, Ldef/aex;->bl(J)V

    .line 112
    iget-wide v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->bbU:J

    invoke-virtual {v2, v3, v4}, Ldef/aex;->bj(J)V

    .line 113
    invoke-virtual {v1, v2}, Ldef/afa;->a(Ldef/aex;)V

    .line 115
    invoke-virtual {v1}, Ldef/afa;->MM()Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 116
    invoke-virtual {v0, v1}, Ldef/aer;->C(Ljava/nio/ByteBuffer;)V

    .line 117
    invoke-virtual {p1, v0}, Ldef/wg;->b(Ldef/sv;)V

    .line 118
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->baO:Ldef/uk;

    invoke-virtual {v0, p1}, Ldef/uk;->b(Ldef/sv;)V

    .line 120
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->baT:Ldef/abg;

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {p1, v0}, Ldef/abg;->setCreationTime(Ljava/util/Date;)V

    .line 121
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->baT:Ldef/abg;

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {p1, v0}, Ldef/abg;->b(Ljava/util/Date;)V

    .line 122
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->baT:Ldef/abg;

    invoke-virtual {p1, p2}, Ldef/abg;->setLanguage(Ljava/lang/String;)V

    .line 123
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->baT:Ldef/abg;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Ldef/abg;->setVolume(F)V

    .line 124
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->baT:Ldef/abg;

    iget-object p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->bfF:Lcom/googlecode/mp4parser/authoring/tracks/p$a;

    iget p2, p2, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bcb:I

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Ldef/abg;->ai(J)V

    .line 125
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->aNE:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [J

    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->bfG:[J

    .line 126
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->bfG:[J

    const-wide/16 v0, 0x480

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->fill([JJ)V

    return-void

    .line 71
    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/abd;

    .line 72
    invoke-interface {v7}, Ldef/abd;->getSize()J

    move-result-wide v9

    long-to-int v7, v9

    int-to-long v9, v7

    add-long/2addr v5, v9

    .line 74
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 75
    :goto_1
    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result v7

    int-to-double v9, v7

    cmpl-double v7, v9, v0

    if-gtz v7, :cond_3

    .line 78
    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result v7

    double-to-int v9, v0

    if-ne v7, v9, :cond_0

    .line 80
    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_2

    const-wide/high16 v9, 0x4020000000000000L    # 8.0

    int-to-double v7, v8

    .line 83
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v9

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result v9

    int-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v7, v9

    mul-double v7, v7, v0

    .line 84
    iget-wide v9, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->bbT:J

    long-to-double v9, v9

    cmpl-double v11, v7, v9

    if-lez v11, :cond_0

    double-to-int v7, v7

    int-to-long v7, v7

    .line 85
    iput-wide v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->bbT:J

    goto/16 :goto_0

    .line 80
    :cond_2
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    .line 81
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/2addr v8, v9

    goto :goto_2

    .line 76
    :cond_3
    invoke-virtual {p1}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    goto :goto_1
.end method

.method private d(Ldef/aap;)Lcom/googlecode/mp4parser/authoring/tracks/p$a;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 173
    :goto_0
    invoke-interface {p1}, Ldef/aap;->position()J

    move-result-wide v1

    .line 175
    invoke-direct {p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/p;->e(Ldef/aap;)Lcom/googlecode/mp4parser/authoring/tracks/p$a;

    move-result-object v3

    if-nez v3, :cond_0

    return-object v0

    :cond_0
    if-nez v0, :cond_1

    move-object v0, v3

    .line 179
    :cond_1
    invoke-interface {p1, v1, v2}, Ldef/aap;->aO(J)V

    .line 180
    invoke-virtual {v3}, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->KC()I

    move-result v1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 181
    invoke-interface {p1, v1}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    .line 182
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 183
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->aNE:Ljava/util/List;

    new-instance v3, Ldef/abe;

    invoke-direct {v3, v1}, Ldef/abe;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method private e(Ldef/aap;)Lcom/googlecode/mp4parser/authoring/tracks/p$a;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    new-instance v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;

    invoke-direct {v0, p0}, Lcom/googlecode/mp4parser/authoring/tracks/p$a;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/p;)V

    const/4 v1, 0x4

    .line 190
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 191
    :cond_0
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    if-lt v3, v1, :cond_7

    .line 197
    new-instance p1, Ldef/aev;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    invoke-direct {p1, v2}, Ldef/aev;-><init>(Ljava/nio/ByteBuffer;)V

    const/16 v2, 0xb

    .line 198
    invoke-virtual {p1, v2}, Ldef/aev;->gK(I)I

    move-result v2

    const/16 v3, 0x7ff

    if-ne v2, v3, :cond_6

    const/4 v2, 0x2

    .line 201
    invoke-virtual {p1, v2}, Ldef/aev;->gK(I)I

    move-result v3

    iput v3, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bbZ:I

    .line 203
    iget v3, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bbZ:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_5

    .line 206
    invoke-virtual {p1, v2}, Ldef/aev;->gK(I)I

    move-result v3

    iput v3, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->aMz:I

    .line 208
    iget v3, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->aMz:I

    const/4 v5, 0x1

    if-ne v3, v5, :cond_4

    .line 211
    invoke-virtual {p1, v5}, Ldef/aev;->gK(I)I

    move-result v3

    iput v3, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bca:I

    .line 213
    invoke-virtual {p1, v1}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bfH:I

    .line 214
    sget-object v1, Lcom/googlecode/mp4parser/authoring/tracks/p;->bfB:[I

    iget v3, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bfH:I

    aget v1, v1, v3

    iput v1, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bfI:I

    .line 215
    iget v1, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bfI:I

    if-eqz v1, :cond_3

    .line 218
    invoke-virtual {p1, v2}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bbY:I

    .line 219
    sget-object v1, Lcom/googlecode/mp4parser/authoring/tracks/p;->bfA:[I

    iget v3, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bbY:I

    aget v1, v1, v3

    iput v1, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bcb:I

    .line 220
    iget v1, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bcb:I

    if-eqz v1, :cond_2

    .line 223
    invoke-virtual {p1, v5}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->padding:I

    .line 224
    invoke-virtual {p1, v5}, Ldef/aev;->gK(I)I

    .line 226
    invoke-virtual {p1, v2}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bfJ:I

    .line 227
    iget p1, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bfJ:I

    if-ne p1, v4, :cond_1

    const/4 v2, 0x1

    :cond_1
    iput v2, v0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->aNV:I

    return-object v0

    .line 221
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unexpected (reserved) sample rate frequency"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 216
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unexpected (free/bad) bit rate"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 209
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Expected Layer III"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 204
    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Expected MPEG Version 1 (ISO/IEC 11172-3)"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 200
    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Expected Start Word 0x7ff"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 192
    :cond_7
    invoke-interface {p1, v2}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_0

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->baO:Ldef/uk;

    return-object v0
.end method

.method public JY()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->aNE:Ljava/util/List;

    return-object v0
.end method

.method public JZ()[J
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->bfG:[J

    return-object v0
.end method

.method public Ka()Ldef/abg;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->baT:Ldef/abg;

    return-object v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/p;->aND:Ldef/aap;

    invoke-interface {v0}, Ldef/aap;->close()V

    return-void
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    const-string v0, "soun"

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const-string v0, "MP3TrackImpl"

    return-object v0
.end method
