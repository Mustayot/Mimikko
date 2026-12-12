.class public Ldef/bmv;
.super Ljava/lang/Object;
.source "HevcDecoderConfigurationRecord.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bmv$a;
    }
.end annotation


# instance fields
.field aOd:I

.field bhN:I

.field dyB:I

.field dyC:Z

.field dyD:I

.field dyE:J

.field dyF:J

.field dyG:I

.field dyH:I

.field dyI:I

.field dyJ:I

.field dyK:I

.field dyL:I

.field dyM:I

.field dyN:I

.field dyO:I

.field dyP:Z

.field dyQ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bmv$a;",
            ">;"
        }
    .end annotation
.end field

.field dyR:Z

.field dyS:Z

.field dyT:Z

.field dyU:Z

.field dyj:I

.field dyn:I

.field dyr:I

.field dys:I

.field dyt:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xf

    .line 24
    iput v0, p0, Ldef/bmv;->aOd:I

    const/16 v0, 0x3f

    .line 27
    iput v0, p0, Ldef/bmv;->bhN:I

    .line 30
    iput v0, p0, Ldef/bmv;->dyJ:I

    const/16 v0, 0x1f

    .line 33
    iput v0, p0, Ldef/bmv;->dyK:I

    .line 36
    iput v0, p0, Ldef/bmv;->dyL:I

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/bmv;->dyQ:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public H(Ljava/nio/ByteBuffer;)V
    .locals 9

    .line 59
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/bmv;->dyj:I

    .line 66
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    and-int/lit16 v1, v0, 0xc0

    shr-int/lit8 v1, v1, 0x6

    .line 67
    iput v1, p0, Ldef/bmv;->dyB:I

    and-int/lit8 v1, v0, 0x20

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 68
    :goto_0
    iput-boolean v1, p0, Ldef/bmv;->dyC:Z

    and-int/lit8 v0, v0, 0x1f

    .line 69
    iput v0, p0, Ldef/bmv;->dyD:I

    .line 72
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/bmv;->dyE:J

    .line 76
    invoke-static {p1}, Ldef/sm;->z(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/bmv;->dyF:J

    .line 78
    iget-wide v0, p0, Ldef/bmv;->dyF:J

    const/16 v4, 0x2c

    shr-long/2addr v0, v4

    const-wide/16 v5, 0x8

    and-long/2addr v0, v5

    const-wide/16 v5, 0x0

    cmp-long v7, v0, v5

    if-lez v7, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Ldef/bmv;->dyR:Z

    .line 79
    iget-wide v0, p0, Ldef/bmv;->dyF:J

    shr-long/2addr v0, v4

    const-wide/16 v7, 0x4

    and-long/2addr v0, v7

    cmp-long v7, v0, v5

    if-lez v7, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    iput-boolean v0, p0, Ldef/bmv;->dyS:Z

    .line 80
    iget-wide v0, p0, Ldef/bmv;->dyF:J

    shr-long/2addr v0, v4

    const-wide/16 v7, 0x2

    and-long/2addr v0, v7

    cmp-long v7, v0, v5

    if-lez v7, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    iput-boolean v0, p0, Ldef/bmv;->dyT:Z

    .line 81
    iget-wide v0, p0, Ldef/bmv;->dyF:J

    shr-long/2addr v0, v4

    const-wide/16 v7, 0x1

    and-long/2addr v0, v7

    cmp-long v4, v0, v5

    if-lez v4, :cond_4

    const/4 v0, 0x1

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    :goto_4
    iput-boolean v0, p0, Ldef/bmv;->dyU:Z

    .line 83
    iget-wide v0, p0, Ldef/bmv;->dyF:J

    const-wide v4, 0x7fffffffffffL

    and-long/2addr v0, v4

    iput-wide v0, p0, Ldef/bmv;->dyF:J

    .line 86
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/bmv;->dyG:I

    .line 92
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    const v1, 0xf000

    and-int/2addr v1, v0

    shr-int/lit8 v1, v1, 0xc

    .line 93
    iput v1, p0, Ldef/bmv;->aOd:I

    and-int/lit16 v0, v0, 0xfff

    .line 94
    iput v0, p0, Ldef/bmv;->dyH:I

    .line 96
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    and-int/lit16 v1, v0, 0xfc

    shr-int/lit8 v1, v1, 0x2

    .line 97
    iput v1, p0, Ldef/bmv;->bhN:I

    and-int/lit8 v0, v0, 0x3

    .line 98
    iput v0, p0, Ldef/bmv;->dyI:I

    .line 100
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    and-int/lit16 v1, v0, 0xfc

    shr-int/lit8 v1, v1, 0x2

    .line 101
    iput v1, p0, Ldef/bmv;->dyJ:I

    and-int/lit8 v0, v0, 0x3

    .line 102
    iput v0, p0, Ldef/bmv;->dyr:I

    .line 104
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    and-int/lit16 v1, v0, 0xf8

    shr-int/lit8 v1, v1, 0x3

    .line 105
    iput v1, p0, Ldef/bmv;->dyK:I

    and-int/lit8 v0, v0, 0x7

    .line 106
    iput v0, p0, Ldef/bmv;->dys:I

    .line 108
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    and-int/lit16 v1, v0, 0xf8

    shr-int/lit8 v1, v1, 0x3

    .line 109
    iput v1, p0, Ldef/bmv;->dyL:I

    and-int/lit8 v0, v0, 0x7

    .line 110
    iput v0, p0, Ldef/bmv;->dyt:I

    .line 112
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/bmv;->dyM:I

    .line 114
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    and-int/lit16 v1, v0, 0xc0

    shr-int/lit8 v1, v1, 0x6

    .line 115
    iput v1, p0, Ldef/bmv;->dyN:I

    and-int/lit8 v1, v0, 0x38

    shr-int/lit8 v1, v1, 0x3

    .line 116
    iput v1, p0, Ldef/bmv;->dyO:I

    and-int/lit8 v1, v0, 0x4

    if-lez v1, :cond_5

    const/4 v1, 0x1

    goto :goto_5

    :cond_5
    const/4 v1, 0x0

    .line 117
    :goto_5
    iput-boolean v1, p0, Ldef/bmv;->dyP:Z

    and-int/lit8 v0, v0, 0x3

    .line 118
    iput v0, p0, Ldef/bmv;->dyn:I

    .line 121
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    .line 122
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldef/bmv;->dyQ:Ljava/util/List;

    const/4 v1, 0x0

    :goto_6
    if-lt v1, v0, :cond_6

    return-void

    .line 124
    :cond_6
    new-instance v4, Ldef/bmv$a;

    invoke-direct {v4}, Ldef/bmv$a;-><init>()V

    .line 126
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v5

    and-int/lit16 v6, v5, 0x80

    if-lez v6, :cond_7

    const/4 v6, 0x1

    goto :goto_7

    :cond_7
    const/4 v6, 0x0

    .line 127
    :goto_7
    iput-boolean v6, v4, Ldef/bmv$a;->dyV:Z

    and-int/lit8 v6, v5, 0x40

    if-lez v6, :cond_8

    const/4 v6, 0x1

    goto :goto_8

    :cond_8
    const/4 v6, 0x0

    .line 128
    :goto_8
    iput-boolean v6, v4, Ldef/bmv$a;->dyW:Z

    and-int/lit8 v5, v5, 0x3f

    .line 129
    iput v5, v4, Ldef/bmv$a;->dyX:I

    .line 131
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v5

    .line 132
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v4, Ldef/bmv$a;->dyY:Ljava/util/List;

    const/4 v6, 0x0

    :goto_9
    if-lt v6, v5, :cond_9

    .line 139
    iget-object v5, p0, Ldef/bmv;->dyQ:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 134
    :cond_9
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v7

    .line 135
    new-array v7, v7, [B

    .line 136
    invoke-virtual {p1, v7}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 137
    iget-object v8, v4, Ldef/bmv$a;->dyY:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_9
.end method

.method public KB()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/bmv$a;",
            ">;"
        }
    .end annotation

    .line 436
    iget-object v0, p0, Ldef/bmv;->dyQ:Ljava/util/List;

    return-object v0
.end method

.method public Mn()I
    .locals 1

    .line 412
    iget v0, p0, Ldef/bmv;->dyn:I

    return v0
.end method

.method public aDC()I
    .locals 1

    .line 372
    iget v0, p0, Ldef/bmv;->dyr:I

    return v0
.end method

.method public aDD()I
    .locals 1

    .line 380
    iget v0, p0, Ldef/bmv;->dys:I

    return v0
.end method

.method public aDE()I
    .locals 1

    .line 388
    iget v0, p0, Ldef/bmv;->dyt:I

    return v0
.end method

.method public aDJ()I
    .locals 1

    .line 308
    iget v0, p0, Ldef/bmv;->dyB:I

    return v0
.end method

.method public aDK()Z
    .locals 1

    .line 316
    iget-boolean v0, p0, Ldef/bmv;->dyC:Z

    return v0
.end method

.method public aDL()I
    .locals 1

    .line 324
    iget v0, p0, Ldef/bmv;->dyD:I

    return v0
.end method

.method public aDM()J
    .locals 2

    .line 332
    iget-wide v0, p0, Ldef/bmv;->dyE:J

    return-wide v0
.end method

.method public aDN()J
    .locals 2

    .line 340
    iget-wide v0, p0, Ldef/bmv;->dyF:J

    return-wide v0
.end method

.method public aDO()I
    .locals 1

    .line 348
    iget v0, p0, Ldef/bmv;->dyG:I

    return v0
.end method

.method public aDP()I
    .locals 1

    .line 356
    iget v0, p0, Ldef/bmv;->dyH:I

    return v0
.end method

.method public aDQ()I
    .locals 1

    .line 364
    iget v0, p0, Ldef/bmv;->dyI:I

    return v0
.end method

.method public aDR()I
    .locals 1

    .line 396
    iget v0, p0, Ldef/bmv;->dyM:I

    return v0
.end method

.method public aDS()I
    .locals 1

    .line 404
    iget v0, p0, Ldef/bmv;->dyO:I

    return v0
.end method

.method public aDT()Z
    .locals 1

    .line 420
    iget-boolean v0, p0, Ldef/bmv;->dyP:Z

    return v0
.end method

.method public aDU()I
    .locals 1

    .line 428
    iget v0, p0, Ldef/bmv;->dyN:I

    return v0
.end method

.method public aDV()Z
    .locals 1

    .line 444
    iget-boolean v0, p0, Ldef/bmv;->dyR:Z

    return v0
.end method

.method public aDW()Z
    .locals 1

    .line 452
    iget-boolean v0, p0, Ldef/bmv;->dyS:Z

    return v0
.end method

.method public aDX()Z
    .locals 1

    .line 460
    iget-boolean v0, p0, Ldef/bmv;->dyT:Z

    return v0
.end method

.method public aDY()Z
    .locals 1

    .line 468
    iget-boolean v0, p0, Ldef/bmv;->dyU:Z

    return v0
.end method

.method public aDw()I
    .locals 1

    .line 300
    iget v0, p0, Ldef/bmv;->dyj:I

    return v0
.end method

.method public ah(Ljava/nio/ByteBuffer;)V
    .locals 5

    .line 144
    iget v0, p0, Ldef/bmv;->dyj:I

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 147
    iget v0, p0, Ldef/bmv;->dyB:I

    shl-int/lit8 v0, v0, 0x6

    iget-boolean v1, p0, Ldef/bmv;->dyC:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/16 v1, 0x20

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-int/2addr v0, v1

    iget v1, p0, Ldef/bmv;->dyD:I

    add-int/2addr v0, v1

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 149
    iget-wide v0, p0, Ldef/bmv;->dyE:J

    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 150
    iget-wide v0, p0, Ldef/bmv;->dyF:J

    .line 151
    iget-boolean v3, p0, Ldef/bmv;->dyR:Z

    if-eqz v3, :cond_1

    const-wide v3, 0x800000000000L

    or-long/2addr v0, v3

    .line 154
    :cond_1
    iget-boolean v3, p0, Ldef/bmv;->dyS:Z

    if-eqz v3, :cond_2

    const-wide v3, 0x400000000000L

    or-long/2addr v0, v3

    .line 157
    :cond_2
    iget-boolean v3, p0, Ldef/bmv;->dyT:Z

    if-eqz v3, :cond_3

    const-wide v3, 0x200000000000L

    or-long/2addr v0, v3

    .line 160
    :cond_3
    iget-boolean v3, p0, Ldef/bmv;->dyU:Z

    if-eqz v3, :cond_4

    const-wide v3, 0x100000000000L

    or-long/2addr v0, v3

    .line 164
    :cond_4
    invoke-static {p1, v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;J)V

    .line 167
    iget v0, p0, Ldef/bmv;->dyG:I

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 169
    iget v0, p0, Ldef/bmv;->aOd:I

    shl-int/lit8 v0, v0, 0xc

    iget v1, p0, Ldef/bmv;->dyH:I

    add-int/2addr v0, v1

    invoke-static {p1, v0}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 171
    iget v0, p0, Ldef/bmv;->bhN:I

    shl-int/lit8 v0, v0, 0x2

    iget v1, p0, Ldef/bmv;->dyI:I

    add-int/2addr v0, v1

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 173
    iget v0, p0, Ldef/bmv;->dyJ:I

    shl-int/lit8 v0, v0, 0x2

    iget v1, p0, Ldef/bmv;->dyr:I

    add-int/2addr v0, v1

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 175
    iget v0, p0, Ldef/bmv;->dyK:I

    shl-int/lit8 v0, v0, 0x3

    iget v1, p0, Ldef/bmv;->dys:I

    add-int/2addr v0, v1

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 177
    iget v0, p0, Ldef/bmv;->dyL:I

    shl-int/lit8 v0, v0, 0x3

    iget v1, p0, Ldef/bmv;->dyt:I

    add-int/2addr v0, v1

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 179
    iget v0, p0, Ldef/bmv;->dyM:I

    invoke-static {p1, v0}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 181
    iget v0, p0, Ldef/bmv;->dyN:I

    shl-int/lit8 v0, v0, 0x6

    iget v1, p0, Ldef/bmv;->dyO:I

    shl-int/lit8 v1, v1, 0x3

    add-int/2addr v0, v1

    iget-boolean v1, p0, Ldef/bmv;->dyP:Z

    if-eqz v1, :cond_5

    const/4 v1, 0x4

    goto :goto_1

    :cond_5
    const/4 v1, 0x0

    :goto_1
    add-int/2addr v0, v1

    iget v1, p0, Ldef/bmv;->dyn:I

    add-int/2addr v0, v1

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 183
    iget-object v0, p0, Ldef/bmv;->dyQ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 185
    iget-object v0, p0, Ldef/bmv;->dyQ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_6

    return-void

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bmv$a;

    .line 186
    iget-boolean v3, v1, Ldef/bmv$a;->dyV:Z

    if-eqz v3, :cond_7

    const/16 v3, 0x80

    goto :goto_3

    :cond_7
    const/4 v3, 0x0

    :goto_3
    iget-boolean v4, v1, Ldef/bmv$a;->dyW:Z

    if-eqz v4, :cond_8

    const/16 v4, 0x40

    goto :goto_4

    :cond_8
    const/4 v4, 0x0

    :goto_4
    add-int/2addr v3, v4

    iget v4, v1, Ldef/bmv$a;->dyX:I

    add-int/2addr v3, v4

    invoke-static {p1, v3}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 188
    iget-object v3, v1, Ldef/bmv$a;->dyY:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {p1, v3}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 189
    iget-object v1, v1, Ldef/bmv$a;->dyY:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_9

    goto :goto_2

    :cond_9
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 190
    array-length v4, v3

    invoke-static {p1, v4}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 191
    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    goto :goto_5
.end method

.method public bL(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/bmv$a;",
            ">;)V"
        }
    .end annotation

    .line 440
    iput-object p1, p0, Ldef/bmv;->dyQ:Ljava/util/List;

    return-void
.end method

.method public cV(J)V
    .locals 0

    .line 336
    iput-wide p1, p0, Ldef/bmv;->dyE:J

    return-void
.end method

.method public cW(J)V
    .locals 0

    .line 344
    iput-wide p1, p0, Ldef/bmv;->dyF:J

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1a

    .line 211
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto/16 :goto_1

    .line 213
    :cond_1
    check-cast p1, Ldef/bmv;

    .line 215
    iget v2, p0, Ldef/bmv;->dyM:I

    iget v3, p1, Ldef/bmv;->dyM:I

    if-eq v2, v3, :cond_2

    return v1

    .line 216
    :cond_2
    iget v2, p0, Ldef/bmv;->dyt:I

    iget v3, p1, Ldef/bmv;->dyt:I

    if-eq v2, v3, :cond_3

    return v1

    .line 217
    :cond_3
    iget v2, p0, Ldef/bmv;->dys:I

    iget v3, p1, Ldef/bmv;->dys:I

    if-eq v2, v3, :cond_4

    return v1

    .line 218
    :cond_4
    iget v2, p0, Ldef/bmv;->dyr:I

    iget v3, p1, Ldef/bmv;->dyr:I

    if-eq v2, v3, :cond_5

    return v1

    .line 219
    :cond_5
    iget v2, p0, Ldef/bmv;->dyj:I

    iget v3, p1, Ldef/bmv;->dyj:I

    if-eq v2, v3, :cond_6

    return v1

    .line 220
    :cond_6
    iget v2, p0, Ldef/bmv;->dyN:I

    iget v3, p1, Ldef/bmv;->dyN:I

    if-eq v2, v3, :cond_7

    return v1

    .line 221
    :cond_7
    iget-wide v2, p0, Ldef/bmv;->dyF:J

    iget-wide v4, p1, Ldef/bmv;->dyF:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_8

    return v1

    .line 222
    :cond_8
    iget v2, p0, Ldef/bmv;->dyG:I

    iget v3, p1, Ldef/bmv;->dyG:I

    if-eq v2, v3, :cond_9

    return v1

    .line 223
    :cond_9
    iget-wide v2, p0, Ldef/bmv;->dyE:J

    iget-wide v4, p1, Ldef/bmv;->dyE:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_a

    return v1

    .line 224
    :cond_a
    iget v2, p0, Ldef/bmv;->dyD:I

    iget v3, p1, Ldef/bmv;->dyD:I

    if-eq v2, v3, :cond_b

    return v1

    .line 225
    :cond_b
    iget v2, p0, Ldef/bmv;->dyB:I

    iget v3, p1, Ldef/bmv;->dyB:I

    if-eq v2, v3, :cond_c

    return v1

    .line 226
    :cond_c
    iget-boolean v2, p0, Ldef/bmv;->dyC:Z

    iget-boolean v3, p1, Ldef/bmv;->dyC:Z

    if-eq v2, v3, :cond_d

    return v1

    .line 227
    :cond_d
    iget v2, p0, Ldef/bmv;->dyn:I

    iget v3, p1, Ldef/bmv;->dyn:I

    if-eq v2, v3, :cond_e

    return v1

    .line 228
    :cond_e
    iget v2, p0, Ldef/bmv;->dyH:I

    iget v3, p1, Ldef/bmv;->dyH:I

    if-eq v2, v3, :cond_f

    return v1

    .line 229
    :cond_f
    iget v2, p0, Ldef/bmv;->dyO:I

    iget v3, p1, Ldef/bmv;->dyO:I

    if-eq v2, v3, :cond_10

    return v1

    .line 230
    :cond_10
    iget v2, p0, Ldef/bmv;->dyI:I

    iget v3, p1, Ldef/bmv;->dyI:I

    if-eq v2, v3, :cond_11

    return v1

    .line 231
    :cond_11
    iget v2, p0, Ldef/bmv;->aOd:I

    iget v3, p1, Ldef/bmv;->aOd:I

    if-eq v2, v3, :cond_12

    return v1

    .line 232
    :cond_12
    iget v2, p0, Ldef/bmv;->bhN:I

    iget v3, p1, Ldef/bmv;->bhN:I

    if-eq v2, v3, :cond_13

    return v1

    .line 233
    :cond_13
    iget v2, p0, Ldef/bmv;->dyJ:I

    iget v3, p1, Ldef/bmv;->dyJ:I

    if-eq v2, v3, :cond_14

    return v1

    .line 234
    :cond_14
    iget v2, p0, Ldef/bmv;->dyK:I

    iget v3, p1, Ldef/bmv;->dyK:I

    if-eq v2, v3, :cond_15

    return v1

    .line 235
    :cond_15
    iget v2, p0, Ldef/bmv;->dyL:I

    iget v3, p1, Ldef/bmv;->dyL:I

    if-eq v2, v3, :cond_16

    return v1

    .line 236
    :cond_16
    iget-boolean v2, p0, Ldef/bmv;->dyP:Z

    iget-boolean v3, p1, Ldef/bmv;->dyP:Z

    if-eq v2, v3, :cond_17

    return v1

    .line 237
    :cond_17
    iget-object v2, p0, Ldef/bmv;->dyQ:Ljava/util/List;

    if-eqz v2, :cond_18

    iget-object v2, p0, Ldef/bmv;->dyQ:Ljava/util/List;

    iget-object p1, p1, Ldef/bmv;->dyQ:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_19

    goto :goto_0

    :cond_18
    iget-object p1, p1, Ldef/bmv;->dyQ:Ljava/util/List;

    if-eqz p1, :cond_19

    :goto_0
    return v1

    :cond_19
    return v0

    :cond_1a
    :goto_1
    return v1
.end method

.method public fK(Z)V
    .locals 0

    .line 320
    iput-boolean p1, p0, Ldef/bmv;->dyC:Z

    return-void
.end method

.method public fL(Z)V
    .locals 0

    .line 424
    iput-boolean p1, p0, Ldef/bmv;->dyP:Z

    return-void
.end method

.method public fM(Z)V
    .locals 0

    .line 448
    iput-boolean p1, p0, Ldef/bmv;->dyR:Z

    return-void
.end method

.method public fN(Z)V
    .locals 0

    .line 456
    iput-boolean p1, p0, Ldef/bmv;->dyS:Z

    return-void
.end method

.method public fO(Z)V
    .locals 0

    .line 464
    iput-boolean p1, p0, Ldef/bmv;->dyT:Z

    return-void
.end method

.method public fP(Z)V
    .locals 0

    .line 472
    iput-boolean p1, p0, Ldef/bmv;->dyU:Z

    return-void
.end method

.method public getSize()I
    .locals 4

    .line 198
    iget-object v0, p0, Ldef/bmv;->dyQ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/16 v1, 0x17

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    return v1

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/bmv$a;

    add-int/lit8 v1, v1, 0x3

    .line 200
    iget-object v2, v2, Ldef/bmv$a;->dyY:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    add-int/lit8 v1, v1, 0x2

    .line 202
    array-length v3, v3

    add-int/2addr v1, v3

    goto :goto_1
.end method

.method public hashCode()I
    .locals 6

    .line 244
    iget v0, p0, Ldef/bmv;->dyj:I

    mul-int/lit8 v0, v0, 0x1f

    .line 245
    iget v1, p0, Ldef/bmv;->dyB:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 246
    iget-boolean v1, p0, Ldef/bmv;->dyC:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 247
    iget v1, p0, Ldef/bmv;->dyD:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 248
    iget-wide v1, p0, Ldef/bmv;->dyE:J

    iget-wide v3, p0, Ldef/bmv;->dyE:J

    const/16 v5, 0x20

    ushr-long/2addr v3, v5

    xor-long/2addr v1, v3

    long-to-int v1, v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 249
    iget-wide v1, p0, Ldef/bmv;->dyF:J

    iget-wide v3, p0, Ldef/bmv;->dyF:J

    ushr-long/2addr v3, v5

    xor-long/2addr v1, v3

    long-to-int v1, v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 250
    iget v1, p0, Ldef/bmv;->dyG:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 251
    iget v1, p0, Ldef/bmv;->aOd:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 252
    iget v1, p0, Ldef/bmv;->dyH:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 253
    iget v1, p0, Ldef/bmv;->bhN:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 254
    iget v1, p0, Ldef/bmv;->dyI:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 255
    iget v1, p0, Ldef/bmv;->dyJ:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 256
    iget v1, p0, Ldef/bmv;->dyr:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 257
    iget v1, p0, Ldef/bmv;->dyK:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 258
    iget v1, p0, Ldef/bmv;->dys:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 259
    iget v1, p0, Ldef/bmv;->dyL:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 260
    iget v1, p0, Ldef/bmv;->dyt:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 261
    iget v1, p0, Ldef/bmv;->dyM:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 262
    iget v1, p0, Ldef/bmv;->dyN:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 263
    iget v1, p0, Ldef/bmv;->dyO:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 264
    iget-boolean v1, p0, Ldef/bmv;->dyP:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 265
    iget v1, p0, Ldef/bmv;->dyn:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 266
    iget-object v1, p0, Ldef/bmv;->dyQ:Ljava/util/List;

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldef/bmv;->dyQ:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method

.method public pC(I)V
    .locals 0

    .line 304
    iput p1, p0, Ldef/bmv;->dyj:I

    return-void
.end method

.method public pG(I)V
    .locals 0

    .line 416
    iput p1, p0, Ldef/bmv;->dyn:I

    return-void
.end method

.method public pH(I)V
    .locals 0

    .line 376
    iput p1, p0, Ldef/bmv;->dyr:I

    return-void
.end method

.method public pI(I)V
    .locals 0

    .line 384
    iput p1, p0, Ldef/bmv;->dys:I

    return-void
.end method

.method public pJ(I)V
    .locals 0

    .line 392
    iput p1, p0, Ldef/bmv;->dyt:I

    return-void
.end method

.method public pK(I)V
    .locals 0

    .line 312
    iput p1, p0, Ldef/bmv;->dyB:I

    return-void
.end method

.method public pL(I)V
    .locals 0

    .line 328
    iput p1, p0, Ldef/bmv;->dyD:I

    return-void
.end method

.method public pM(I)V
    .locals 0

    .line 352
    iput p1, p0, Ldef/bmv;->dyG:I

    return-void
.end method

.method public pN(I)V
    .locals 0

    .line 360
    iput p1, p0, Ldef/bmv;->dyH:I

    return-void
.end method

.method public pO(I)V
    .locals 0

    .line 368
    iput p1, p0, Ldef/bmv;->dyI:I

    return-void
.end method

.method public pP(I)V
    .locals 0

    .line 400
    iput p1, p0, Ldef/bmv;->dyM:I

    return-void
.end method

.method public pQ(I)V
    .locals 0

    .line 408
    iput p1, p0, Ldef/bmv;->dyO:I

    return-void
.end method

.method public pR(I)V
    .locals 0

    .line 432
    iput p1, p0, Ldef/bmv;->dyN:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HEVCDecoderConfigurationRecord{configurationVersion="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 273
    iget v1, p0, Ldef/bmv;->dyj:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", general_profile_space="

    .line 274
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmv;->dyB:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", general_tier_flag="

    .line 275
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/bmv;->dyC:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", general_profile_idc="

    .line 276
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmv;->dyD:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", general_profile_compatibility_flags="

    .line 277
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/bmv;->dyE:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", general_constraint_indicator_flags="

    .line 278
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/bmv;->dyF:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", general_level_idc="

    .line 279
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmv;->dyG:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 280
    iget v1, p0, Ldef/bmv;->aOd:I

    const/16 v2, 0xf

    if-eq v1, v2, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", reserved1="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Ldef/bmv;->aOd:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", min_spatial_segmentation_idc="

    .line 281
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmv;->dyH:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 282
    iget v1, p0, Ldef/bmv;->bhN:I

    const/16 v2, 0x3f

    if-eq v1, v2, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, ", reserved2="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Ldef/bmv;->bhN:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", parallelismType="

    .line 283
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmv;->dyI:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 284
    iget v1, p0, Ldef/bmv;->dyJ:I

    if-eq v1, v2, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", reserved3="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Ldef/bmv;->dyJ:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_2
    const-string v1, ""

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", chromaFormat="

    .line 285
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmv;->dyr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 286
    iget v1, p0, Ldef/bmv;->dyK:I

    const/16 v2, 0x1f

    if-eq v1, v2, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, ", reserved4="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Ldef/bmv;->dyK:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_3
    const-string v1, ""

    :goto_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", bitDepthLumaMinus8="

    .line 287
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmv;->dys:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 288
    iget v1, p0, Ldef/bmv;->dyL:I

    if-eq v1, v2, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", reserved5="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Ldef/bmv;->dyL:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_4
    const-string v1, ""

    :goto_4
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", bitDepthChromaMinus8="

    .line 289
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmv;->dyt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", avgFrameRate="

    .line 290
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmv;->dyM:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", constantFrameRate="

    .line 291
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmv;->dyN:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", numTemporalLayers="

    .line 292
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmv;->dyO:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", temporalIdNested="

    .line 293
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/bmv;->dyP:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", lengthSizeMinusOne="

    .line 294
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmv;->dyn:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", arrays="

    .line 295
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/bmv;->dyQ:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 296
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 272
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
