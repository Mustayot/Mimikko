.class public Lcom/googlecode/mp4parser/authoring/tracks/o;
.super Ldef/aay;
.source "EC3TrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/googlecode/mp4parser/authoring/tracks/o$a;
    }
.end annotation


# static fields
.field private static final bdy:J = 0x14L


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

.field private baP:[J

.field baT:Ldef/abg;

.field private bcR:I

.field private bcS:I

.field private bdz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/googlecode/mp4parser/authoring/tracks/o$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/aap;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldef/aay;-><init>(Ljava/lang/String;)V

    .line 30
    new-instance v0, Ldef/abg;

    invoke-direct {v0}, Ldef/abg;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->baT:Ldef/abg;

    .line 36
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bdz:Ljava/util/List;

    .line 42
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->aND:Ldef/aap;

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    const/4 v2, 0x1

    if-eqz v1, :cond_6

    .line 62
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bdz:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_5

    .line 65
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bdz:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/mp4parser/authoring/tracks/o$a;

    iget v1, v1, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcQ:I

    .line 67
    new-instance v3, Ldef/uk;

    invoke-direct {v3}, Ldef/uk;-><init>()V

    iput-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->baO:Ldef/uk;

    .line 68
    new-instance v3, Ldef/wg;

    const-string v4, "ec-3"

    invoke-direct {v3, v4}, Ldef/wg;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x2

    .line 69
    invoke-virtual {v3, v4}, Ldef/wg;->ei(I)V

    int-to-long v4, v1

    .line 70
    invoke-virtual {v3, v4, v5}, Ldef/wg;->aI(J)V

    .line 71
    invoke-virtual {v3, v2}, Ldef/wg;->eh(I)V

    const/16 v1, 0x10

    .line 72
    invoke-virtual {v3, v1}, Ldef/wg;->dN(I)V

    .line 74
    new-instance v1, Ldef/acf;

    invoke-direct {v1}, Ldef/acf;-><init>()V

    .line 75
    iget-object v6, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bdz:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    new-array v6, v6, [I

    .line 76
    iget-object v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bdz:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    new-array v7, v7, [I

    .line 77
    iget-object v8, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bdz:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_4

    .line 83
    iget-object v8, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bdz:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_2

    .line 101
    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bcR:I

    div-int/lit16 v0, v0, 0x3e8

    invoke-virtual {v1, v0}, Ldef/acf;->fU(I)V

    .line 102
    invoke-virtual {v3, v1}, Ldef/wg;->b(Ldef/sv;)V

    .line 103
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->baO:Ldef/uk;

    invoke-virtual {v0, v3}, Ldef/uk;->b(Ldef/sv;)V

    .line 105
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->baT:Ldef/abg;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ldef/abg;->setCreationTime(Ljava/util/Date;)V

    .line 106
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->baT:Ldef/abg;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ldef/abg;->b(Ljava/util/Date;)V

    .line 108
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->baT:Ldef/abg;

    invoke-virtual {v0, v4, v5}, Ldef/abg;->ai(J)V

    .line 109
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->baT:Ldef/abg;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Ldef/abg;->setVolume(F)V

    const-wide/16 v0, 0x0

    .line 111
    invoke-interface {p1, v0, v1}, Ldef/aap;->aO(J)V

    .line 112
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/o;->Kg()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->aNE:Ljava/util/List;

    .line 113
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->aNE:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [J

    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->baP:[J

    .line 114
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->baP:[J

    const-wide/16 v0, 0x600

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->fill([JJ)V

    return-void

    .line 83
    :cond_2
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/googlecode/mp4parser/authoring/tracks/o$a;

    .line 84
    iget v10, v8, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdC:I

    if-eq v10, v2, :cond_3

    .line 85
    new-instance v10, Ldef/acf$a;

    invoke-direct {v10}, Ldef/acf$a;-><init>()V

    .line 86
    iget v11, v8, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhi:I

    iput v11, v10, Ldef/acf$a;->bhi:I

    .line 87
    iget v11, v8, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhj:I

    iput v11, v10, Ldef/acf$a;->bhj:I

    .line 88
    iget v11, v8, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhk:I

    iput v11, v10, Ldef/acf$a;->bhk:I

    .line 89
    iget v11, v8, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhl:I

    iput v11, v10, Ldef/acf$a;->bhl:I

    .line 90
    iget v11, v8, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhm:I

    iput v11, v10, Ldef/acf$a;->bhm:I

    .line 91
    iput v0, v10, Ldef/acf$a;->aNp:I

    .line 92
    iget v11, v8, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdB:I

    aget v11, v6, v11

    iput v11, v10, Ldef/acf$a;->bhL:I

    .line 93
    iget v11, v8, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdB:I

    aget v11, v7, v11

    iput v11, v10, Ldef/acf$a;->bhM:I

    .line 94
    iput v0, v10, Ldef/acf$a;->bhN:I

    .line 95
    invoke-virtual {v1, v10}, Ldef/acf;->a(Ldef/acf$a;)V

    .line 97
    :cond_3
    iget v10, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bcR:I

    iget v11, v8, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcR:I

    add-int/2addr v10, v11

    iput v10, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bcR:I

    .line 98
    iget v10, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bcS:I

    iget v8, v8, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcS:I

    add-int/2addr v10, v8

    iput v10, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bcS:I

    goto/16 :goto_2

    .line 77
    :cond_4
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/googlecode/mp4parser/authoring/tracks/o$a;

    .line 78
    iget v10, v9, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdC:I

    if-ne v10, v2, :cond_1

    .line 79
    iget v10, v9, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdB:I

    aget v11, v6, v10

    add-int/2addr v11, v2

    aput v11, v6, v10

    .line 80
    iget v10, v9, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdB:I

    iget v11, v9, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdD:I

    shr-int/lit8 v11, v11, 0x6

    and-int/lit16 v11, v11, 0x100

    iget v9, v9, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdD:I

    shr-int/lit8 v9, v9, 0x5

    and-int/lit16 v9, v9, 0xff

    or-int/2addr v9, v11

    aput v9, v7, v10

    goto/16 :goto_1

    .line 63
    :cond_5
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1

    .line 47
    :cond_6
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/o;->Ky()Lcom/googlecode/mp4parser/authoring/tracks/o$a;

    move-result-object v3

    if-eqz v3, :cond_9

    .line 51
    iget-object v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bdz:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_7
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_8

    if-nez v1, :cond_0

    .line 57
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bdz:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 51
    :cond_8
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;

    .line 52
    iget v6, v3, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdC:I

    if-eq v6, v2, :cond_7

    iget v5, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdB:I

    iget v6, v3, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdB:I

    if-ne v5, v6, :cond_7

    const/4 v1, 0x1

    goto :goto_3

    .line 49
    :cond_9
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method

.method private Kg()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 381
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->aND:Ldef/aap;

    invoke-interface {v0}, Ldef/aap;->size()J

    move-result-wide v0

    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->aND:Ldef/aap;

    invoke-interface {v2}, Ldef/aap;->position()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bcS:I

    int-to-long v2, v2

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ldef/agv;->bA(J)I

    move-result v0

    .line 382
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v0, :cond_0

    return-object v1

    .line 384
    :cond_0
    iget v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bcS:I

    mul-int v3, v3, v2

    .line 385
    new-instance v4, Lcom/googlecode/mp4parser/authoring/tracks/o$1;

    invoke-direct {v4, p0, v3}, Lcom/googlecode/mp4parser/authoring/tracks/o$1;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/o;I)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private Ky()Lcom/googlecode/mp4parser/authoring/tracks/o$a;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 159
    iget-object v1, v0, Lcom/googlecode/mp4parser/authoring/tracks/o;->aND:Ldef/aap;

    invoke-interface {v1}, Ldef/aap;->position()J

    move-result-wide v1

    const/16 v3, 0xc8

    .line 160
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 161
    iget-object v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/o;->aND:Ldef/aap;

    invoke-interface {v4, v3}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    .line 162
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 164
    new-instance v4, Ldef/aev;

    invoke-direct {v4, v3}, Ldef/aev;-><init>(Ljava/nio/ByteBuffer;)V

    const/16 v3, 0x10

    .line 165
    invoke-virtual {v4, v3}, Ldef/aev;->gK(I)I

    move-result v5

    const/4 v6, 0x0

    const/16 v7, 0xb77

    if-eq v5, v7, :cond_0

    return-object v6

    .line 170
    :cond_0
    new-instance v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;

    invoke-direct {v5}, Lcom/googlecode/mp4parser/authoring/tracks/o$a;-><init>()V

    const/4 v7, 0x2

    .line 172
    invoke-virtual {v4, v7}, Ldef/aev;->gK(I)I

    move-result v8

    iput v8, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdC:I

    const/4 v8, 0x3

    .line 173
    invoke-virtual {v4, v8}, Ldef/aev;->gK(I)I

    move-result v9

    iput v9, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdB:I

    const/16 v9, 0xb

    .line 174
    invoke-virtual {v4, v9}, Ldef/aev;->gK(I)I

    move-result v9

    const/4 v10, 0x1

    add-int/2addr v9, v10

    mul-int/lit8 v9, v9, 0x2

    .line 175
    iput v9, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcS:I

    .line 177
    invoke-virtual {v4, v7}, Ldef/aev;->gK(I)I

    move-result v9

    iput v9, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhi:I

    const/4 v9, -0x1

    .line 180
    iget v11, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhi:I

    if-ne v11, v8, :cond_1

    .line 181
    invoke-virtual {v4, v7}, Ldef/aev;->gK(I)I

    move-result v9

    const/4 v11, 0x3

    goto :goto_0

    .line 184
    :cond_1
    invoke-virtual {v4, v7}, Ldef/aev;->gK(I)I

    move-result v11

    :goto_0
    const/4 v13, 0x6

    packed-switch v11, :pswitch_data_0

    const/4 v14, 0x0

    goto :goto_1

    :pswitch_0
    const/4 v14, 0x6

    goto :goto_1

    :pswitch_1
    const/4 v14, 0x3

    goto :goto_1

    :pswitch_2
    const/4 v14, 0x2

    goto :goto_1

    :pswitch_3
    const/4 v14, 0x1

    .line 204
    :goto_1
    iget v15, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcS:I

    .line 205
    div-int v16, v13, v14

    mul-int v15, v15, v16

    iput v15, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcS:I

    .line 207
    invoke-virtual {v4, v8}, Ldef/aev;->gK(I)I

    move-result v15

    iput v15, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhl:I

    .line 208
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v15

    iput v15, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhm:I

    const/4 v15, 0x5

    .line 209
    invoke-virtual {v4, v15}, Ldef/aev;->gK(I)I

    move-result v6

    iput v6, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhj:I

    .line 210
    invoke-virtual {v4, v15}, Ldef/aev;->gK(I)I

    .line 211
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v6

    const/16 v12, 0x8

    if-ne v10, v6, :cond_2

    .line 212
    invoke-virtual {v4, v12}, Ldef/aev;->gK(I)I

    .line 214
    :cond_2
    iget v6, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhl:I

    if-nez v6, :cond_3

    .line 215
    invoke-virtual {v4, v15}, Ldef/aev;->gK(I)I

    .line 216
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v6

    if-ne v10, v6, :cond_3

    .line 217
    invoke-virtual {v4, v12}, Ldef/aev;->gK(I)I

    .line 220
    :cond_3
    iget v6, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdC:I

    if-ne v10, v6, :cond_4

    .line 221
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v6

    if-ne v10, v6, :cond_4

    .line 222
    invoke-virtual {v4, v3}, Ldef/aev;->gK(I)I

    move-result v3

    iput v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdD:I

    .line 225
    :cond_4
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v3

    if-ne v10, v3, :cond_1f

    .line 226
    iget v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhl:I

    if-le v3, v7, :cond_5

    .line 227
    invoke-virtual {v4, v7}, Ldef/aev;->gK(I)I

    .line 229
    :cond_5
    iget v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhl:I

    and-int/2addr v3, v10

    if-ne v10, v3, :cond_6

    iget v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhl:I

    if-le v3, v7, :cond_6

    .line 230
    invoke-virtual {v4, v8}, Ldef/aev;->gK(I)I

    .line 231
    invoke-virtual {v4, v8}, Ldef/aev;->gK(I)I

    .line 233
    :cond_6
    iget v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhl:I

    const/4 v6, 0x4

    and-int/2addr v3, v6

    if-lez v3, :cond_7

    .line 234
    invoke-virtual {v4, v8}, Ldef/aev;->gK(I)I

    .line 235
    invoke-virtual {v4, v8}, Ldef/aev;->gK(I)I

    .line 237
    :cond_7
    iget v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhm:I

    if-ne v10, v3, :cond_8

    .line 238
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v3

    if-ne v10, v3, :cond_8

    .line 239
    invoke-virtual {v4, v15}, Ldef/aev;->gK(I)I

    .line 242
    :cond_8
    iget v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bdC:I

    if-nez v3, :cond_1f

    .line 243
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v3

    if-ne v10, v3, :cond_9

    .line 244
    invoke-virtual {v4, v13}, Ldef/aev;->gK(I)I

    .line 246
    :cond_9
    iget v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhl:I

    if-nez v3, :cond_a

    .line 247
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v3

    if-ne v10, v3, :cond_a

    .line 248
    invoke-virtual {v4, v13}, Ldef/aev;->gK(I)I

    .line 251
    :cond_a
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v3

    if-ne v10, v3, :cond_b

    .line 252
    invoke-virtual {v4, v13}, Ldef/aev;->gK(I)I

    .line 254
    :cond_b
    invoke-virtual {v4, v7}, Ldef/aev;->gK(I)I

    move-result v3

    if-ne v10, v3, :cond_c

    .line 256
    invoke-virtual {v4, v15}, Ldef/aev;->gK(I)I

    goto/16 :goto_3

    :cond_c
    if-ne v7, v3, :cond_d

    const/16 v3, 0xc

    .line 258
    invoke-virtual {v4, v3}, Ldef/aev;->gK(I)I

    goto/16 :goto_3

    :cond_d
    if-ne v8, v3, :cond_19

    .line 260
    invoke-virtual {v4, v15}, Ldef/aev;->gK(I)I

    move-result v3

    .line 261
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v13

    if-ne v10, v13, :cond_16

    .line 262
    invoke-virtual {v4, v15}, Ldef/aev;->gK(I)I

    .line 263
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v13

    if-ne v10, v13, :cond_e

    .line 264
    invoke-virtual {v4, v6}, Ldef/aev;->gK(I)I

    .line 266
    :cond_e
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v13

    if-ne v10, v13, :cond_f

    .line 267
    invoke-virtual {v4, v6}, Ldef/aev;->gK(I)I

    .line 269
    :cond_f
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v13

    if-ne v10, v13, :cond_10

    .line 270
    invoke-virtual {v4, v6}, Ldef/aev;->gK(I)I

    .line 272
    :cond_10
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v13

    if-ne v10, v13, :cond_11

    .line 273
    invoke-virtual {v4, v6}, Ldef/aev;->gK(I)I

    .line 275
    :cond_11
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v13

    if-ne v10, v13, :cond_12

    .line 276
    invoke-virtual {v4, v6}, Ldef/aev;->gK(I)I

    .line 278
    :cond_12
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v13

    if-ne v10, v13, :cond_13

    .line 279
    invoke-virtual {v4, v6}, Ldef/aev;->gK(I)I

    .line 281
    :cond_13
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v13

    if-ne v10, v13, :cond_14

    .line 282
    invoke-virtual {v4, v6}, Ldef/aev;->gK(I)I

    .line 284
    :cond_14
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v13

    if-ne v10, v13, :cond_16

    .line 285
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v13

    if-ne v10, v13, :cond_15

    .line 286
    invoke-virtual {v4, v6}, Ldef/aev;->gK(I)I

    .line 288
    :cond_15
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v13

    if-ne v10, v13, :cond_16

    .line 289
    invoke-virtual {v4, v6}, Ldef/aev;->gK(I)I

    .line 293
    :cond_16
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v6

    if-ne v10, v6, :cond_17

    .line 294
    invoke-virtual {v4, v15}, Ldef/aev;->gK(I)I

    .line 295
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v6

    if-ne v10, v6, :cond_17

    const/4 v6, 0x7

    .line 296
    invoke-virtual {v4, v6}, Ldef/aev;->gK(I)I

    .line 297
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v6

    if-ne v10, v6, :cond_17

    .line 298
    invoke-virtual {v4, v12}, Ldef/aev;->gK(I)I

    :cond_17
    const/4 v6, 0x0

    :goto_2
    add-int/lit8 v13, v3, 0x2

    if-lt v6, v13, :cond_18

    .line 305
    invoke-virtual {v4}, Ldef/aev;->MT()I

    goto :goto_3

    .line 303
    :cond_18
    invoke-virtual {v4, v12}, Ldef/aev;->gK(I)I

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 307
    :cond_19
    :goto_3
    iget v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhl:I

    if-ge v3, v7, :cond_1f

    .line 308
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v3

    const/16 v6, 0xe

    if-ne v10, v3, :cond_1a

    .line 309
    invoke-virtual {v4, v6}, Ldef/aev;->gK(I)I

    .line 311
    :cond_1a
    iget v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhl:I

    if-nez v3, :cond_1b

    .line 312
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v3

    if-ne v10, v3, :cond_1b

    .line 313
    invoke-virtual {v4, v6}, Ldef/aev;->gK(I)I

    .line 316
    :cond_1b
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v3

    if-ne v10, v3, :cond_1f

    if-nez v11, :cond_1c

    .line 318
    invoke-virtual {v4, v15}, Ldef/aev;->gK(I)I

    goto :goto_5

    :cond_1c
    const/4 v3, 0x0

    :goto_4
    if-lt v3, v14, :cond_1d

    goto :goto_5

    .line 321
    :cond_1d
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v6

    if-ne v10, v6, :cond_1e

    .line 322
    invoke-virtual {v4, v15}, Ldef/aev;->gK(I)I

    :cond_1e
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 331
    :cond_1f
    :goto_5
    invoke-virtual {v4, v10}, Ldef/aev;->gK(I)I

    move-result v3

    if-ne v10, v3, :cond_20

    .line 332
    invoke-virtual {v4, v8}, Ldef/aev;->gK(I)I

    move-result v3

    iput v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhk:I

    .line 335
    :cond_20
    iget v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bhi:I

    packed-switch v3, :pswitch_data_1

    goto :goto_6

    :pswitch_4
    packed-switch v9, :pswitch_data_2

    goto :goto_6

    :pswitch_5
    const/4 v3, 0x0

    .line 363
    iput v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcQ:I

    goto :goto_6

    :pswitch_6
    const/16 v3, 0x3e80

    .line 359
    iput v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcQ:I

    goto :goto_6

    :pswitch_7
    const/16 v3, 0x5622

    .line 355
    iput v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcQ:I

    goto :goto_6

    :pswitch_8
    const/16 v3, 0x5dc0

    .line 351
    iput v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcQ:I

    goto :goto_6

    :pswitch_9
    const/16 v3, 0x7d00

    .line 345
    iput v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcQ:I

    goto :goto_6

    :pswitch_a
    const v3, 0xac44

    .line 341
    iput v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcQ:I

    goto :goto_6

    :pswitch_b
    const v3, 0xbb80

    .line 337
    iput v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcQ:I

    .line 370
    :goto_6
    iget v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcQ:I

    if-nez v3, :cond_21

    const/4 v3, 0x0

    return-object v3

    .line 374
    :cond_21
    iget v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcQ:I

    int-to-double v3, v3

    const-wide/high16 v6, 0x4098000000000000L    # 1536.0

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v6

    iget v6, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcS:I

    int-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v6

    const-wide/high16 v6, 0x4020000000000000L    # 8.0

    mul-double v3, v3, v6

    double-to-int v3, v3

    iput v3, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcR:I

    .line 376
    iget-object v3, v0, Lcom/googlecode/mp4parser/authoring/tracks/o;->aND:Ldef/aap;

    iget v4, v5, Lcom/googlecode/mp4parser/authoring/tracks/o$a;->bcS:I

    int-to-long v6, v4

    add-long/2addr v1, v6

    invoke-interface {v3, v1, v2}, Ldef/aap;->aO(J)V

    return-object v5

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch
.end method

.method static synthetic a(Lcom/googlecode/mp4parser/authoring/tracks/o;)Ldef/aap;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->aND:Ldef/aap;

    return-object p0
.end method

.method static synthetic b(Lcom/googlecode/mp4parser/authoring/tracks/o;)I
    .locals 0

    .line 34
    iget p0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bcS:I

    return p0
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->baO:Ldef/uk;

    return-object v0
.end method

.method public JJ()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public JK()[J
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public JL()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/uj$a;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public JM()Ldef/us;
    .locals 1

    const/4 v0, 0x0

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

    .line 123
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->aNE:Ljava/util/List;

    return-object v0
.end method

.method public JZ()[J
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->baP:[J

    return-object v0
.end method

.method public Ka()Ldef/abg;
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->baT:Ldef/abg;

    return-object v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->aND:Ldef/aap;

    invoke-interface {v0}, Ldef/aap;->close()V

    return-void
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    const-string v0, "soun"

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 430
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EC3TrackImpl{bitrate="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 431
    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bcR:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bitStreamInfos="

    .line 432
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/o;->bdz:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 433
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 430
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
