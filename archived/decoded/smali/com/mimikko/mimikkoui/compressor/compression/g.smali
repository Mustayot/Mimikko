.class public Lcom/mimikko/mimikkoui/compressor/compression/g;
.super Ljava/lang/Object;
.source "Track.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x10
.end annotation


# static fields
.field private static bbP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private aLt:F

.field private aMy:J

.field private bTn:Ldef/ss;

.field private bTo:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private bTp:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private bTq:Z

.field private bTr:J

.field private bTs:Z

.field private baO:Ldef/uk;

.field private bgb:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/compressor/compression/e;",
            ">;"
        }
    .end annotation
.end field

.field private biI:I

.field private creationTime:Ljava/util/Date;

.field private duration:J

.field private handler:Ljava/lang/String;

.field private height:I

.field private width:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    .line 57
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    const v1, 0x17700

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    const v1, 0x15888

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    const v1, 0xfa00

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    const v1, 0xbb80

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    const v1, 0xac44

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    const/16 v1, 0x7d00

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    const/16 v1, 0x5dc0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    const/16 v1, 0x5622

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    const/16 v1, 0x3e80

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    const/16 v1, 0x2ee0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    const/16 v1, 0x2b11

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    const/16 v1, 0x1f40

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(ILandroid/media/MediaFormat;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 38
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->aMy:J

    .line 39
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bgb:Ljava/util/ArrayList;

    .line 40
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->duration:J

    const/4 v2, 0x0

    .line 42
    iput-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTn:Ldef/ss;

    .line 43
    iput-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->baO:Ldef/uk;

    .line 44
    iput-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTo:Ljava/util/LinkedList;

    .line 46
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    iput-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->creationTime:Ljava/util/Date;

    const/4 v2, 0x0

    .line 49
    iput v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->aLt:F

    .line 50
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTp:Ljava/util/ArrayList;

    const/4 v2, 0x0

    .line 51
    iput-boolean v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTq:Z

    .line 53
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTr:J

    const/4 v0, 0x1

    .line 54
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTs:Z

    int-to-long v3, p1

    .line 72
    iput-wide v3, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->aMy:J

    if-nez p3, :cond_2

    .line 74
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTp:Ljava/util/ArrayList;

    const-wide/16 v3, 0xbc7

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    iput-wide v3, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->duration:J

    const-string p1, "width"

    .line 76
    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->width:I

    const-string p1, "height"

    .line 77
    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->height:I

    const p1, 0x15f90

    .line 78
    iput p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->biI:I

    .line 79
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTo:Ljava/util/LinkedList;

    const-string p1, "vide"

    .line 80
    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->handler:Ljava/lang/String;

    .line 81
    new-instance p1, Ldef/ve;

    invoke-direct {p1}, Ldef/ve;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTn:Ldef/ss;

    .line 82
    new-instance p1, Ldef/uk;

    invoke-direct {p1}, Ldef/uk;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->baO:Ldef/uk;

    const-string p1, "mime"

    .line 83
    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "video/avc"

    .line 84
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/16 v1, 0x18

    const-wide/high16 v3, 0x4052000000000000L    # 72.0

    if-eqz p3, :cond_1

    .line 85
    new-instance p1, Ldef/wl;

    const-string p3, "avc1"

    invoke-direct {p1, p3}, Ldef/wl;-><init>(Ljava/lang/String;)V

    .line 86
    invoke-virtual {p1, v0}, Ldef/wl;->eh(I)V

    .line 87
    invoke-virtual {p1, v1}, Ldef/wl;->eq(I)V

    .line 88
    invoke-virtual {p1, v0}, Ldef/wl;->ep(I)V

    .line 89
    invoke-virtual {p1, v3, v4}, Ldef/wl;->n(D)V

    .line 90
    invoke-virtual {p1, v3, v4}, Ldef/wl;->o(D)V

    .line 91
    iget p3, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->width:I

    invoke-virtual {p1, p3}, Ldef/wl;->setWidth(I)V

    .line 92
    iget p3, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->height:I

    invoke-virtual {p1, p3}, Ldef/wl;->setHeight(I)V

    .line 94
    new-instance p3, Ldef/bms;

    invoke-direct {p3}, Ldef/bms;-><init>()V

    const-string v1, "csd-0"

    .line 96
    invoke-virtual {p2, v1}, Landroid/media/MediaFormat;->getByteBuffer(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 97
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "csd-0"

    .line 98
    invoke-virtual {p2, v3}, Landroid/media/MediaFormat;->getByteBuffer(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v3

    const/4 v4, 0x4

    .line 99
    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 100
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    new-array v5, v5, [B

    .line 101
    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 102
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-string v5, "csd-1"

    .line 105
    invoke-virtual {p2, v5}, Landroid/media/MediaFormat;->getByteBuffer(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 106
    invoke-virtual {p2, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 107
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    new-array v4, v4, [B

    .line 108
    invoke-virtual {p2, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 109
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    invoke-virtual {p3, v1}, Ldef/bms;->bI(Ljava/util/List;)V

    .line 111
    invoke-virtual {p3, v3}, Ldef/bms;->bJ(Ljava/util/List;)V

    :cond_0
    const/16 p2, 0xd

    .line 116
    invoke-virtual {p3, p2}, Ldef/bms;->pF(I)V

    const/16 p2, 0x64

    .line 117
    invoke-virtual {p3, p2}, Ldef/bms;->pD(I)V

    const/4 p2, -0x1

    .line 118
    invoke-virtual {p3, p2}, Ldef/bms;->pI(I)V

    .line 119
    invoke-virtual {p3, p2}, Ldef/bms;->pJ(I)V

    .line 120
    invoke-virtual {p3, p2}, Ldef/bms;->pH(I)V

    .line 121
    invoke-virtual {p3, v0}, Ldef/bms;->pC(I)V

    const/4 p2, 0x3

    .line 122
    invoke-virtual {p3, p2}, Ldef/bms;->pG(I)V

    .line 123
    invoke-virtual {p3, v2}, Ldef/bms;->pE(I)V

    .line 125
    invoke-virtual {p1, p3}, Ldef/wl;->b(Ldef/sv;)V

    .line 126
    iget-object p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->baO:Ldef/uk;

    invoke-virtual {p2, p1}, Ldef/uk;->b(Ldef/sv;)V

    goto/16 :goto_0

    :cond_1
    const-string p2, "video/mp4v"

    .line 127
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 128
    new-instance p1, Ldef/wl;

    const-string p2, "mp4v"

    invoke-direct {p1, p2}, Ldef/wl;-><init>(Ljava/lang/String;)V

    .line 129
    invoke-virtual {p1, v0}, Ldef/wl;->eh(I)V

    .line 130
    invoke-virtual {p1, v1}, Ldef/wl;->eq(I)V

    .line 131
    invoke-virtual {p1, v0}, Ldef/wl;->ep(I)V

    .line 132
    invoke-virtual {p1, v3, v4}, Ldef/wl;->n(D)V

    .line 133
    invoke-virtual {p1, v3, v4}, Ldef/wl;->o(D)V

    .line 134
    iget p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->width:I

    invoke-virtual {p1, p2}, Ldef/wl;->setWidth(I)V

    .line 135
    iget p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->height:I

    invoke-virtual {p1, p2}, Ldef/wl;->setHeight(I)V

    .line 137
    iget-object p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->baO:Ldef/uk;

    invoke-virtual {p2, p1}, Ldef/uk;->b(Ldef/sv;)V

    goto/16 :goto_0

    .line 140
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTp:Ljava/util/ArrayList;

    const-wide/16 v3, 0x400

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 141
    iput-wide v3, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->duration:J

    const/high16 p1, 0x3f800000    # 1.0f

    .line 143
    iput p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->aLt:F

    const-string p1, "sample-rate"

    .line 144
    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->biI:I

    const-string p1, "soun"

    .line 145
    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->handler:Ljava/lang/String;

    .line 146
    new-instance p1, Ldef/uq;

    invoke-direct {p1}, Ldef/uq;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTn:Ldef/ss;

    .line 147
    new-instance p1, Ldef/uk;

    invoke-direct {p1}, Ldef/uk;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->baO:Ldef/uk;

    .line 148
    new-instance p1, Ldef/wg;

    const-string p3, "mp4a"

    invoke-direct {p1, p3}, Ldef/wg;-><init>(Ljava/lang/String;)V

    const-string p3, "channel-count"

    .line 149
    invoke-virtual {p2, p3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p1, p3}, Ldef/wg;->ei(I)V

    const-string p3, "sample-rate"

    .line 150
    invoke-virtual {p2, p3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p2

    int-to-long p2, p2

    invoke-virtual {p1, p2, p3}, Ldef/wg;->aI(J)V

    .line 151
    invoke-virtual {p1, v0}, Ldef/wg;->eh(I)V

    const/16 p2, 0x10

    .line 152
    invoke-virtual {p1, p2}, Ldef/wg;->dN(I)V

    .line 154
    new-instance p2, Ldef/aer;

    invoke-direct {p2}, Ldef/aer;-><init>()V

    .line 155
    new-instance p3, Ldef/afa;

    invoke-direct {p3}, Ldef/afa;-><init>()V

    .line 156
    invoke-virtual {p3, v2}, Ldef/afa;->gP(I)V

    .line 158
    new-instance v0, Ldef/afh;

    invoke-direct {v0}, Ldef/afh;-><init>()V

    const/4 v1, 0x2

    .line 159
    invoke-virtual {v0, v1}, Ldef/afh;->gX(I)V

    .line 160
    invoke-virtual {p3, v0}, Ldef/afa;->a(Ldef/afh;)V

    .line 162
    new-instance v0, Ldef/aex;

    invoke-direct {v0}, Ldef/aex;-><init>()V

    const/16 v2, 0x40

    .line 163
    invoke-virtual {v0, v2}, Ldef/aex;->gL(I)V

    const/4 v2, 0x5

    .line 164
    invoke-virtual {v0, v2}, Ldef/aex;->setStreamType(I)V

    const/16 v2, 0x600

    .line 165
    invoke-virtual {v0, v2}, Ldef/aex;->gN(I)V

    const-wide/32 v2, 0x17700

    .line 166
    invoke-virtual {v0, v2, v3}, Ldef/aex;->bl(J)V

    .line 167
    invoke-virtual {v0, v2, v3}, Ldef/aex;->bj(J)V

    .line 169
    new-instance v2, Ldef/aet;

    invoke-direct {v2}, Ldef/aet;-><init>()V

    .line 170
    invoke-virtual {v2, v1}, Ldef/aet;->gG(I)V

    .line 171
    sget-object v1, Lcom/mimikko/mimikkoui/compressor/compression/g;->bbP:Ljava/util/Map;

    invoke-virtual {p1}, Ldef/wg;->Ei()J

    move-result-wide v3

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Ldef/aet;->gH(I)V

    .line 172
    invoke-virtual {p1}, Ldef/wg;->getChannelCount()I

    move-result v1

    invoke-virtual {v2, v1}, Ldef/aet;->gJ(I)V

    .line 173
    invoke-virtual {v0, v2}, Ldef/aex;->a(Ldef/aet;)V

    .line 175
    invoke-virtual {p3, v0}, Ldef/afa;->a(Ldef/aex;)V

    .line 177
    invoke-virtual {p3}, Ldef/afa;->MM()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 178
    invoke-virtual {p2, p3}, Ldef/aer;->a(Ldef/afa;)V

    .line 179
    invoke-virtual {p2, v0}, Ldef/aer;->C(Ljava/nio/ByteBuffer;)V

    .line 180
    invoke-virtual {p1, p2}, Ldef/wg;->b(Ldef/sv;)V

    .line 181
    iget-object p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->baO:Ldef/uk;

    invoke-virtual {p2, p1}, Ldef/uk;->b(Ldef/sv;)V

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public CG()Ldef/ss;
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTn:Ldef/ss;

    return-object v0
.end method

.method public DK()J
    .locals 2

    .line 186
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->aMy:J

    return-wide v0
.end method

.method public Dk()Ldef/uk;
    .locals 1

    .line 223
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->baO:Ldef/uk;

    return-object v0
.end method

.method public JK()[J
    .locals 4

    .line 227
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTo:Ljava/util/LinkedList;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTo:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 230
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTo:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    new-array v0, v0, [J

    const/4 v1, 0x0

    .line 231
    :goto_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTo:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 232
    iget-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTo:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-long v2, v2

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public Mg()I
    .locals 1

    .line 238
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->biI:I

    return v0
.end method

.method public a(JLandroid/media/MediaCodec$BufferInfo;)V
    .locals 7

    .line 190
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTq:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    iget v0, p3, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/2addr v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 191
    :goto_0
    iget-object v3, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bgb:Ljava/util/ArrayList;

    new-instance v4, Lcom/mimikko/mimikkoui/compressor/compression/e;

    iget v5, p3, Landroid/media/MediaCodec$BufferInfo;->size:I

    int-to-long v5, v5

    invoke-direct {v4, p1, p2, v5, v6}, Lcom/mimikko/mimikkoui/compressor/compression/e;-><init>(JJ)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 192
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTo:Ljava/util/LinkedList;

    if-eqz p1, :cond_1

    if-eqz v0, :cond_1

    .line 193
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTo:Ljava/util/LinkedList;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bgb:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 196
    :cond_1
    iget-wide p1, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-wide v3, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTr:J

    sub-long/2addr p1, v3

    .line 197
    iget-wide v3, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iput-wide v3, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTr:J

    .line 198
    iget p3, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->biI:I

    int-to-long v3, p3

    mul-long p1, p1, v3

    const-wide/32 v3, 0x7a120

    add-long/2addr p1, v3

    const-wide/32 v3, 0xf4240

    div-long/2addr p1, v3

    .line 199
    iget-boolean p3, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTs:Z

    if-nez p3, :cond_2

    .line 200
    iget-object p3, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTp:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTp:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {p3, v0, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 201
    iget-wide v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->duration:J

    add-long/2addr v2, p1

    iput-wide v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->duration:J

    .line 203
    :cond_2
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTs:Z

    return-void
.end method

.method public aai()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/compressor/compression/e;",
            ">;"
        }
    .end annotation

    .line 207
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bgb:Ljava/util/ArrayList;

    return-object v0
.end method

.method public aaj()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 258
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTp:Ljava/util/ArrayList;

    return-object v0
.end method

.method public aak()Z
    .locals 1

    .line 262
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->bTq:Z

    return v0
.end method

.method public getCreationTime()Ljava/util/Date;
    .locals 1

    .line 242
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->creationTime:Ljava/util/Date;

    return-object v0
.end method

.method public getDuration()J
    .locals 2

    .line 211
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->duration:J

    return-wide v0
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->handler:Ljava/lang/String;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 250
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->height:I

    return v0
.end method

.method public getVolume()F
    .locals 1

    .line 254
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->aLt:F

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 246
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/g;->width:I

    return v0
.end method
