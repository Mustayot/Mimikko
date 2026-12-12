.class public Ldef/aex;
.super Ldef/aeu;
.source "DecoderConfigDescriptor.java"


# annotations
.annotation runtime Ldef/aez;
    Nb = {
        0x4
    }
.end annotation


# static fields
.field private static bjE:Ljava/util/logging/Logger;


# instance fields
.field bbS:I

.field bbT:J

.field bbU:J

.field bkW:I

.field bkX:I

.field bkY:Ldef/aey;

.field bkZ:Ldef/aet;

.field bla:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/afg;",
            ">;"
        }
    .end annotation
.end field

.field blb:[B

.field streamType:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    const-class v0, Ldef/aex;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Ldef/aex;->bjE:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Ldef/aeu;-><init>()V

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/aex;->bla:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public KV()J
    .locals 2

    .line 184
    iget-wide v0, p0, Ldef/aex;->bbU:J

    return-wide v0
.end method

.method public KX()J
    .locals 2

    .line 176
    iget-wide v0, p0, Ldef/aex;->bbT:J

    return-wide v0
.end method

.method public ML()I
    .locals 1

    .line 109
    iget-object v0, p0, Ldef/aex;->bkZ:Ldef/aet;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/aex;->bkZ:Ldef/aet;

    invoke-virtual {v0}, Ldef/aet;->ML()I

    move-result v0

    :goto_0
    add-int/lit8 v0, v0, 0xf

    return v0
.end method

.method public MM()Ljava/nio/ByteBuffer;
    .locals 3

    .line 113
    invoke-virtual {p0}, Ldef/aex;->ML()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x4

    .line 114
    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 115
    invoke-virtual {p0}, Ldef/aex;->ML()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 116
    iget v1, p0, Ldef/aex;->bkW:I

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 117
    iget v1, p0, Ldef/aex;->streamType:I

    shl-int/lit8 v1, v1, 0x2

    iget v2, p0, Ldef/aex;->bkX:I

    shl-int/lit8 v2, v2, 0x1

    or-int/2addr v1, v2

    or-int/lit8 v1, v1, 0x1

    .line 118
    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 119
    iget v1, p0, Ldef/aex;->bbS:I

    invoke-static {v0, v1}, Ldef/so;->c(Ljava/nio/ByteBuffer;I)V

    .line 120
    iget-wide v1, p0, Ldef/aex;->bbT:J

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 121
    iget-wide v1, p0, Ldef/aex;->bbU:J

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 122
    iget-object v1, p0, Ldef/aex;->bkZ:Ldef/aet;

    if-eqz v1, :cond_0

    .line 123
    iget-object v1, p0, Ldef/aex;->bkZ:Ldef/aet;

    invoke-virtual {v1}, Ldef/aet;->MM()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    :cond_0
    return-object v0
.end method

.method public MV()Ldef/aey;
    .locals 1

    .line 128
    iget-object v0, p0, Ldef/aex;->bkY:Ldef/aey;

    return-object v0
.end method

.method public MW()Ldef/aet;
    .locals 1

    .line 132
    iget-object v0, p0, Ldef/aex;->bkZ:Ldef/aet;

    return-object v0
.end method

.method public MX()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/afg;",
            ">;"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Ldef/aex;->bla:Ljava/util/List;

    return-object v0
.end method

.method public MY()I
    .locals 1

    .line 144
    iget v0, p0, Ldef/aex;->bkW:I

    return v0
.end method

.method public MZ()I
    .locals 1

    .line 160
    iget v0, p0, Ldef/aex;->bkX:I

    return v0
.end method

.method public Na()I
    .locals 1

    .line 168
    iget v0, p0, Ldef/aex;->bbS:I

    return v0
.end method

.method public V(Ljava/nio/ByteBuffer;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/aex;->bkW:I

    .line 66
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    ushr-int/lit8 v1, v0, 0x2

    .line 67
    iput v1, p0, Ldef/aex;->streamType:I

    shr-int/lit8 v0, v0, 0x1

    and-int/lit8 v0, v0, 0x1

    .line 68
    iput v0, p0, Ldef/aex;->bkX:I

    .line 70
    invoke-static {p1}, Ldef/sm;->o(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/aex;->bbS:I

    .line 71
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/aex;->bbT:J

    .line 72
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/aex;->bbU:J

    .line 77
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-le v0, v2, :cond_3

    .line 78
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 79
    iget v3, p0, Ldef/aex;->bkW:I

    invoke-static {v3, p1}, Ldef/aff;->f(ILjava/nio/ByteBuffer;)Ldef/aeu;

    move-result-object v3

    .line 80
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    sub-int/2addr v4, v0

    .line 81
    sget-object v0, Ldef/aex;->bjE:Ljava/util/logging/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " - DecoderConfigDescr1 read: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", size: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ldef/aeu;->getSize()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_0

    :cond_0
    move-object v6, v1

    :goto_0
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    if-eqz v3, :cond_1

    .line 83
    invoke-virtual {v3}, Ldef/aeu;->getSize()I

    move-result v0

    if-ge v4, v0, :cond_1

    sub-int/2addr v0, v4

    .line 86
    new-array v0, v0, [B

    iput-object v0, p0, Ldef/aex;->blb:[B

    .line 87
    iget-object v0, p0, Ldef/aex;->blb:[B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 90
    :cond_1
    instance-of v0, v3, Ldef/aey;

    if-eqz v0, :cond_2

    .line 91
    move-object v0, v3

    check-cast v0, Ldef/aey;

    iput-object v0, p0, Ldef/aex;->bkY:Ldef/aey;

    .line 93
    :cond_2
    instance-of v0, v3, Ldef/aet;

    if-eqz v0, :cond_3

    .line 94
    check-cast v3, Ldef/aet;

    iput-object v3, p0, Ldef/aex;->bkZ:Ldef/aet;

    .line 98
    :cond_3
    :goto_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-gt v0, v2, :cond_4

    return-void

    .line 99
    :cond_4
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v3, v0

    .line 100
    iget v0, p0, Ldef/aex;->bkW:I

    invoke-static {v0, p1}, Ldef/aff;->f(ILjava/nio/ByteBuffer;)Ldef/aeu;

    move-result-object v0

    .line 101
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    int-to-long v5, v5

    sub-long/2addr v5, v3

    .line 102
    sget-object v3, Ldef/aex;->bjE:Ljava/util/logging/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " - DecoderConfigDescr2 read: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ", size: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ldef/aeu;->getSize()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    goto :goto_2

    :cond_5
    move-object v5, v1

    :goto_2
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    .line 103
    instance-of v3, v0, Ldef/afg;

    if-eqz v3, :cond_3

    .line 104
    iget-object v3, p0, Ldef/aex;->bla:Ljava/util/List;

    check-cast v0, Ldef/afg;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1
.end method

.method public a(Ldef/aet;)V
    .locals 0

    .line 136
    iput-object p1, p0, Ldef/aex;->bkZ:Ldef/aet;

    return-void
.end method

.method public bj(J)V
    .locals 0

    .line 188
    iput-wide p1, p0, Ldef/aex;->bbU:J

    return-void
.end method

.method public bl(J)V
    .locals 0

    .line 180
    iput-wide p1, p0, Ldef/aex;->bbT:J

    return-void
.end method

.method public gL(I)V
    .locals 0

    .line 148
    iput p1, p0, Ldef/aex;->bkW:I

    return-void
.end method

.method public gM(I)V
    .locals 0

    .line 164
    iput p1, p0, Ldef/aex;->bkX:I

    return-void
.end method

.method public gN(I)V
    .locals 0

    .line 172
    iput p1, p0, Ldef/aex;->bbS:I

    return-void
.end method

.method public getStreamType()I
    .locals 1

    .line 152
    iget v0, p0, Ldef/aex;->streamType:I

    return v0
.end method

.method public setStreamType(I)V
    .locals 0

    .line 156
    iput p1, p0, Ldef/aex;->streamType:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DecoderConfigDescriptor"

    .line 194
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "{objectTypeIndication="

    .line 195
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aex;->bkW:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", streamType="

    .line 196
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aex;->streamType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", upStream="

    .line 197
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aex;->bkX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bufferSizeDB="

    .line 198
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aex;->bbS:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxBitRate="

    .line 199
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/aex;->bbT:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", avgBitRate="

    .line 200
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/aex;->bbU:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", decoderSpecificInfo="

    .line 201
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/aex;->bkY:Ldef/aey;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", audioSpecificInfo="

    .line 202
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/aex;->bkZ:Ldef/aet;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", configDescriptorDeadBytes="

    .line 203
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/aex;->blb:[B

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldef/aex;->blb:[B

    goto :goto_0

    :cond_0
    new-array v1, v2, [B

    :goto_0
    invoke-static {v1}, Ldef/sk;->z([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", profileLevelIndicationDescriptors="

    .line 204
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/aex;->bla:Ljava/util/List;

    if-nez v1, :cond_1

    const-string v1, "null"

    goto :goto_1

    :cond_1
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/util/List;

    iget-object v3, p0, Ldef/aex;->bla:Ljava/util/List;

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 205
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 206
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
