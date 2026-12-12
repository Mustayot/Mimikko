.class public Ldef/aeb;
.super Ldef/we;
.source "QuicktimeTextSampleEntry.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "text"


# instance fields
.field aLm:I

.field biA:J

.field biB:S

.field biC:S

.field biD:B

.field biE:S

.field biF:I

.field biG:I

.field biH:I

.field biu:I

.field biv:I

.field biw:I

.field bix:I

.field biy:I

.field biz:J

.field ih:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "text"

    .line 63
    invoke-direct {p0, v0}, Ldef/we;-><init>(Ljava/lang/String;)V

    const v0, 0xffff

    .line 55
    iput v0, p0, Ldef/aeb;->biF:I

    .line 56
    iput v0, p0, Ldef/aeb;->biG:I

    .line 57
    iput v0, p0, Ldef/aeb;->biH:I

    const-string v0, ""

    .line 59
    iput-object v0, p0, Ldef/aeb;->ih:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public F(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/sv;",
            ">;)V"
        }
    .end annotation

    .line 99
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "QuicktimeTextSampleEntries may not have child boxes"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public LR()I
    .locals 1

    .line 145
    iget v0, p0, Ldef/aeb;->biu:I

    return v0
.end method

.method public LS()I
    .locals 1

    .line 153
    iget v0, p0, Ldef/aeb;->biv:I

    return v0
.end method

.method public LT()I
    .locals 1

    .line 161
    iget v0, p0, Ldef/aeb;->biw:I

    return v0
.end method

.method public LU()I
    .locals 1

    .line 169
    iget v0, p0, Ldef/aeb;->bix:I

    return v0
.end method

.method public LV()I
    .locals 1

    .line 177
    iget v0, p0, Ldef/aeb;->biy:I

    return v0
.end method

.method public LW()J
    .locals 2

    .line 185
    iget-wide v0, p0, Ldef/aeb;->biz:J

    return-wide v0
.end method

.method public LX()J
    .locals 2

    .line 193
    iget-wide v0, p0, Ldef/aeb;->biA:J

    return-wide v0
.end method

.method public LY()S
    .locals 1

    .line 201
    iget-short v0, p0, Ldef/aeb;->biB:S

    return v0
.end method

.method public LZ()S
    .locals 1

    .line 209
    iget-short v0, p0, Ldef/aeb;->biC:S

    return v0
.end method

.method public Ma()B
    .locals 1

    .line 217
    iget-byte v0, p0, Ldef/aeb;->biD:B

    return v0
.end method

.method public Mb()S
    .locals 1

    .line 225
    iget-short v0, p0, Ldef/aeb;->biE:S

    return v0
.end method

.method public Mc()I
    .locals 1

    .line 233
    iget v0, p0, Ldef/aeb;->biF:I

    return v0
.end method

.method public Md()I
    .locals 1

    .line 241
    iget v0, p0, Ldef/aeb;->biG:I

    return v0
.end method

.method public Me()I
    .locals 1

    .line 249
    iget v0, p0, Ldef/aeb;->biH:I

    return v0
.end method

.method public Mf()Ljava/lang/String;
    .locals 1

    .line 257
    iget-object v0, p0, Ldef/aeb;->ih:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    invoke-static {p3, p4}, Ldef/agv;->bA(J)I

    move-result p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 69
    invoke-interface {p1, p2}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    const/4 p1, 0x6

    .line 70
    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 71
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Ldef/aeb;->aLm:I

    .line 72
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    iput p1, p0, Ldef/aeb;->biu:I

    .line 73
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    iput p1, p0, Ldef/aeb;->biv:I

    .line 74
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Ldef/aeb;->biw:I

    .line 75
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Ldef/aeb;->bix:I

    .line 76
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Ldef/aeb;->biy:I

    .line 77
    invoke-static {p2}, Ldef/sm;->t(Ljava/nio/ByteBuffer;)J

    move-result-wide p3

    iput-wide p3, p0, Ldef/aeb;->biz:J

    .line 78
    invoke-static {p2}, Ldef/sm;->t(Ljava/nio/ByteBuffer;)J

    move-result-wide p3

    iput-wide p3, p0, Ldef/aeb;->biA:J

    .line 79
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    iput-short p1, p0, Ldef/aeb;->biB:S

    .line 80
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    iput-short p1, p0, Ldef/aeb;->biC:S

    .line 81
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    iput-byte p1, p0, Ldef/aeb;->biD:B

    .line 82
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    iput-short p1, p0, Ldef/aeb;->biE:S

    .line 83
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Ldef/aeb;->biF:I

    .line 84
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Ldef/aeb;->biG:I

    .line 85
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Ldef/aeb;->biH:I

    .line 86
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    if-lez p1, :cond_0

    .line 87
    invoke-static {p2}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result p1

    .line 88
    new-array p1, p1, [B

    .line 89
    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 90
    new-instance p2, Ljava/lang/String;

    invoke-direct {p2, p1}, Ljava/lang/String;-><init>([B)V

    iput-object p2, p0, Ldef/aeb;->ih:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 92
    iput-object p1, p0, Ldef/aeb;->ih:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method public a(Ljava/nio/channels/WritableByteChannel;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    invoke-virtual {p0}, Ldef/aeb;->JD()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 111
    iget-object v0, p0, Ldef/aeb;->ih:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aeb;->ih:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/lit8 v0, v0, 0x34

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x6

    .line 112
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 113
    iget v1, p0, Ldef/aeb;->aLm:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 114
    iget v1, p0, Ldef/aeb;->biu:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 115
    iget v1, p0, Ldef/aeb;->biv:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 116
    iget v1, p0, Ldef/aeb;->biw:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 117
    iget v1, p0, Ldef/aeb;->bix:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 118
    iget v1, p0, Ldef/aeb;->biy:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 119
    iget-wide v1, p0, Ldef/aeb;->biz:J

    invoke-static {v0, v1, v2}, Ldef/so;->a(Ljava/nio/ByteBuffer;J)V

    .line 120
    iget-wide v1, p0, Ldef/aeb;->biA:J

    invoke-static {v0, v1, v2}, Ldef/so;->a(Ljava/nio/ByteBuffer;J)V

    .line 121
    iget-short v1, p0, Ldef/aeb;->biB:S

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 122
    iget-short v1, p0, Ldef/aeb;->biC:S

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 123
    iget-byte v1, p0, Ldef/aeb;->biD:B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 124
    iget-short v1, p0, Ldef/aeb;->biE:S

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 126
    iget v1, p0, Ldef/aeb;->biF:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 127
    iget v1, p0, Ldef/aeb;->biG:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 128
    iget v1, p0, Ldef/aeb;->biH:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 129
    iget-object v1, p0, Ldef/aeb;->ih:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 130
    iget-object v1, p0, Ldef/aeb;->ih:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 131
    iget-object v1, p0, Ldef/aeb;->ih:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 133
    :cond_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    return-void
.end method

.method public b(Ldef/sv;)V
    .locals 1

    .line 104
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "QuicktimeTextSampleEntries may not have child boxes"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bn(J)V
    .locals 0

    .line 189
    iput-wide p1, p0, Ldef/aeb;->biz:J

    return-void
.end method

.method public bo(J)V
    .locals 0

    .line 197
    iput-wide p1, p0, Ldef/aeb;->biA:J

    return-void
.end method

.method public cI(Ljava/lang/String;)V
    .locals 0

    .line 261
    iput-object p1, p0, Ldef/aeb;->ih:Ljava/lang/String;

    return-void
.end method

.method public f(S)V
    .locals 0

    .line 205
    iput-short p1, p0, Ldef/aeb;->biB:S

    return-void
.end method

.method public g(S)V
    .locals 0

    .line 213
    iput-short p1, p0, Ldef/aeb;->biC:S

    return-void
.end method

.method public getSize()J
    .locals 7

    .line 139
    invoke-virtual {p0}, Ldef/aeb;->JE()J

    move-result-wide v0

    const-wide/16 v2, 0x34

    add-long/2addr v0, v2

    iget-object v2, p0, Ldef/aeb;->ih:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v2, p0, Ldef/aeb;->ih:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 140
    iget-boolean v2, p0, Ldef/aeb;->aNC:Z

    if-nez v2, :cond_2

    const-wide/16 v2, 0x8

    add-long/2addr v2, v0

    const-wide v4, 0x100000000L

    cmp-long v6, v2, v4

    if-ltz v6, :cond_1

    goto :goto_1

    :cond_1
    const/16 v2, 0x8

    goto :goto_2

    :cond_2
    :goto_1
    const/16 v2, 0x10

    :goto_2
    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public gs(I)V
    .locals 0

    .line 149
    iput p1, p0, Ldef/aeb;->biu:I

    return-void
.end method

.method public gt(I)V
    .locals 0

    .line 157
    iput p1, p0, Ldef/aeb;->biv:I

    return-void
.end method

.method public gu(I)V
    .locals 0

    .line 165
    iput p1, p0, Ldef/aeb;->biw:I

    return-void
.end method

.method public gv(I)V
    .locals 0

    .line 173
    iput p1, p0, Ldef/aeb;->bix:I

    return-void
.end method

.method public gw(I)V
    .locals 0

    .line 181
    iput p1, p0, Ldef/aeb;->biy:I

    return-void
.end method

.method public gx(I)V
    .locals 0

    .line 237
    iput p1, p0, Ldef/aeb;->biF:I

    return-void
.end method

.method public gy(I)V
    .locals 0

    .line 245
    iput p1, p0, Ldef/aeb;->biG:I

    return-void
.end method

.method public gz(I)V
    .locals 0

    .line 253
    iput p1, p0, Ldef/aeb;->biH:I

    return-void
.end method

.method public h(S)V
    .locals 0

    .line 229
    iput-short p1, p0, Ldef/aeb;->biE:S

    return-void
.end method

.method public i(B)V
    .locals 0

    .line 221
    iput-byte p1, p0, Ldef/aeb;->biD:B

    return-void
.end method
