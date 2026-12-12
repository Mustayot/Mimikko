.class public Lcom/googlecode/mp4parser/authoring/tracks/m;
.super Ldef/aay;
.source "DTSTrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/googlecode/mp4parser/authoring/tracks/m$a;
    }
.end annotation


# static fields
.field private static final bcm:I = 0x4000000


# instance fields
.field private aND:Ldef/aap;

.field private aNE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation
.end field

.field aNV:I

.field private aNx:I

.field axt:I

.field baO:Ldef/uk;

.field baT:Ldef/abg;

.field bcQ:I

.field bcR:I

.field bcS:I

.field bcT:I

.field private bcU:[J

.field bcV:Ldef/ace;

.field bcW:Z

.field bcX:Z

.field bcY:Z

.field bcZ:I

.field bda:I

.field bdb:I

.field bdc:I

.field bdd:I

.field bde:I

.field bdf:I

.field bdg:I

.field bdh:I

.field bdi:I

.field bdj:I

.field bdk:I

.field bdl:I

.field bdm:I

.field bdn:I

.field bdo:I

.field bdp:I

.field bdq:I

.field bdr:I

.field bds:I

.field private lang:Ljava/lang/String;

.field type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ldef/aap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldef/aay;-><init>(Ljava/lang/String;)V

    .line 21
    new-instance v0, Ldef/abg;

    invoke-direct {v0}, Ldef/abg;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->baT:Ldef/abg;

    const/4 v0, 0x0

    .line 26
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcS:I

    .line 31
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->aNx:I

    .line 32
    new-instance v1, Ldef/ace;

    invoke-direct {v1}, Ldef/ace;-><init>()V

    iput-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    .line 38
    iput-boolean v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcW:Z

    .line 39
    iput-boolean v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcX:Z

    .line 40
    iput-boolean v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcY:Z

    .line 41
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcZ:I

    .line 42
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bda:I

    .line 43
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdb:I

    .line 44
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdc:I

    .line 45
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdd:I

    .line 46
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bde:I

    .line 47
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdf:I

    .line 48
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdg:I

    .line 49
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdh:I

    .line 51
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdi:I

    .line 52
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdj:I

    .line 53
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdk:I

    .line 54
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdl:I

    .line 55
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdm:I

    .line 56
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdn:I

    .line 57
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdo:I

    .line 58
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdp:I

    .line 59
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdq:I

    .line 60
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdr:I

    .line 61
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bds:I

    const-string v0, "none"

    .line 63
    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->type:Ljava/lang/String;

    const-string v0, "eng"

    .line 64
    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->lang:Ljava/lang/String;

    .line 75
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->aND:Ldef/aap;

    .line 76
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m;->Kn()V

    return-void
.end method

.method public constructor <init>(Ldef/aap;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldef/aay;-><init>(Ljava/lang/String;)V

    .line 21
    new-instance v0, Ldef/abg;

    invoke-direct {v0}, Ldef/abg;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->baT:Ldef/abg;

    const/4 v0, 0x0

    .line 26
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcS:I

    .line 31
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->aNx:I

    .line 32
    new-instance v1, Ldef/ace;

    invoke-direct {v1}, Ldef/ace;-><init>()V

    iput-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    .line 38
    iput-boolean v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcW:Z

    .line 39
    iput-boolean v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcX:Z

    .line 40
    iput-boolean v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcY:Z

    .line 41
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcZ:I

    .line 42
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bda:I

    .line 43
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdb:I

    .line 44
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdc:I

    .line 45
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdd:I

    .line 46
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bde:I

    .line 47
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdf:I

    .line 48
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdg:I

    .line 49
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdh:I

    .line 51
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdi:I

    .line 52
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdj:I

    .line 53
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdk:I

    .line 54
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdl:I

    .line 55
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdm:I

    .line 56
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdn:I

    .line 57
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdo:I

    .line 58
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdp:I

    .line 59
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdq:I

    .line 60
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdr:I

    .line 61
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bds:I

    const-string v0, "none"

    .line 63
    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->type:Ljava/lang/String;

    const-string v0, "eng"

    .line 64
    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->lang:Ljava/lang/String;

    .line 68
    iput-object p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->lang:Ljava/lang/String;

    .line 69
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->aND:Ldef/aap;

    .line 70
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m;->Kn()V

    return-void
.end method

.method private Kn()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m;->Ko()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    new-instance v0, Ldef/uk;

    invoke-direct {v0}, Ldef/uk;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->baO:Ldef/uk;

    .line 89
    new-instance v0, Ldef/wg;

    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->type:Ljava/lang/String;

    invoke-direct {v0, v1}, Ldef/wg;-><init>(Ljava/lang/String;)V

    .line 90
    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->aNV:I

    invoke-virtual {v0, v1}, Ldef/wg;->ei(I)V

    .line 91
    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcQ:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Ldef/wg;->aI(J)V

    const/4 v1, 0x1

    .line 92
    invoke-virtual {v0, v1}, Ldef/wg;->eh(I)V

    const/16 v1, 0x10

    .line 93
    invoke-virtual {v0, v1}, Ldef/wg;->dN(I)V

    .line 96
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    invoke-virtual {v0, v1}, Ldef/wg;->b(Ldef/sv;)V

    .line 97
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->baO:Ldef/uk;

    invoke-virtual {v1, v0}, Ldef/uk;->b(Ldef/sv;)V

    .line 99
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->baT:Ldef/abg;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ldef/abg;->setCreationTime(Ljava/util/Date;)V

    .line 100
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->baT:Ldef/abg;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ldef/abg;->b(Ljava/util/Date;)V

    .line 101
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->baT:Ldef/abg;

    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->lang:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ldef/abg;->setLanguage(Ljava/lang/String;)V

    .line 102
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->baT:Ldef/abg;

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcQ:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Ldef/abg;->ai(J)V

    return-void

    .line 85
    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
.end method

.method private Ko()Z
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v6, p0

    .line 247
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->aND:Ldef/aap;

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x61a8

    invoke-interface {v0, v1, v2, v3, v4}, Ldef/aap;->l(JJ)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 248
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 249
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    const v3, 0x44545348

    if-ne v1, v3, :cond_4b

    const v4, 0x44484452

    if-ne v2, v4, :cond_4b

    :goto_0
    const v4, 0x5354524d

    const/4 v5, 0x0

    if-ne v1, v4, :cond_0

    const v4, 0x44415441

    if-eq v2, v4, :cond_1

    .line 254
    :cond_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    const/16 v7, 0x64

    if-gt v4, v7, :cond_44

    .line 278
    :cond_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v3

    .line 279
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    iput v1, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->aNx:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v11, -0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    :goto_1
    const/4 v7, 0x2

    if-eqz v2, :cond_2b

    .line 468
    iget v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcT:I

    const/16 v2, 0x200

    if-eq v0, v2, :cond_5

    const/16 v2, 0x400

    if-eq v0, v2, :cond_4

    const/16 v2, 0x800

    if-eq v0, v2, :cond_3

    const/16 v2, 0x1000

    if-eq v0, v2, :cond_2

    const/4 v0, -0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x3

    goto :goto_2

    :cond_3
    const/4 v0, 0x2

    goto :goto_2

    :cond_4
    const/4 v0, 0x1

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    :goto_2
    if-ne v0, v1, :cond_6

    return v5

    :cond_6
    const/16 v1, 0x1f

    if-eqz v9, :cond_7

    if-eq v9, v7, :cond_7

    packed-switch v9, :pswitch_data_0

    goto :goto_3

    :cond_7
    :pswitch_0
    move v1, v9

    :goto_3
    if-nez v8, :cond_e

    const/4 v2, 0x1

    if-ne v10, v2, :cond_9

    if-nez v12, :cond_8

    const/16 v9, 0x11

    const-string v10, "dtsl"

    .line 514
    iput-object v10, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->type:Ljava/lang/String;

    goto :goto_4

    :cond_8
    const/16 v9, 0x15

    const-string v10, "dtsh"

    .line 517
    iput-object v10, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->type:Ljava/lang/String;

    goto :goto_4

    :cond_9
    if-ne v13, v2, :cond_a

    const/16 v9, 0x12

    const-string v10, "dtse"

    .line 521
    iput-object v10, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->type:Ljava/lang/String;

    goto :goto_4

    :cond_a
    if-ne v12, v2, :cond_d

    const-string v9, "dtsh"

    .line 523
    iput-object v9, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->type:Ljava/lang/String;

    move/from16 v9, v17

    if-nez v9, :cond_b

    if-nez v10, :cond_b

    const/16 v9, 0x13

    goto :goto_4

    :cond_b
    if-ne v9, v2, :cond_c

    if-nez v10, :cond_c

    const/16 v9, 0x14

    goto :goto_4

    :cond_c
    if-nez v9, :cond_d

    if-ne v10, v2, :cond_d

    const/16 v2, 0x15

    const/16 v9, 0x15

    goto :goto_4

    :cond_d
    const/4 v9, 0x0

    .line 532
    :goto_4
    iget v2, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdi:I

    iput v2, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcQ:I

    const/16 v2, 0x18

    .line 533
    iput v2, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->axt:I

    move v2, v9

    goto/16 :goto_5

    :cond_e
    move/from16 v9, v17

    const/4 v2, 0x1

    if-ge v11, v2, :cond_14

    if-lez v14, :cond_13

    move/from16 v2, v16

    if-eqz v2, :cond_12

    if-eq v2, v7, :cond_11

    const/4 v9, 0x6

    if-eq v2, v9, :cond_10

    const-string v2, "dtsh"

    .line 555
    iput-object v2, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->type:Ljava/lang/String;

    :cond_f
    const/4 v2, 0x0

    goto/16 :goto_5

    :cond_10
    const-string v2, "dtsh"

    .line 550
    iput-object v2, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->type:Ljava/lang/String;

    const/4 v2, 0x3

    goto/16 :goto_5

    :cond_11
    const-string v2, "dtsc"

    .line 545
    iput-object v2, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->type:Ljava/lang/String;

    const/4 v2, 0x4

    goto/16 :goto_5

    :cond_12
    const-string v2, "dtsc"

    .line 540
    iput-object v2, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->type:Ljava/lang/String;

    const/4 v2, 0x2

    goto/16 :goto_5

    :cond_13
    const-string v2, "dtsc"

    .line 560
    iput-object v2, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->type:Ljava/lang/String;

    const/4 v2, 0x1

    goto/16 :goto_5

    :cond_14
    move/from16 v2, v16

    const-string v11, "dtsh"

    .line 563
    iput-object v11, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->type:Ljava/lang/String;

    if-nez v14, :cond_1d

    if-nez v12, :cond_15

    const/4 v2, 0x1

    if-ne v9, v2, :cond_15

    move/from16 v11, v18

    if-nez v11, :cond_16

    move/from16 v14, v19

    if-nez v14, :cond_17

    if-nez v10, :cond_17

    if-nez v13, :cond_17

    const/4 v2, 0x5

    goto/16 :goto_5

    :cond_15
    move/from16 v11, v18

    :cond_16
    move/from16 v14, v19

    :cond_17
    if-nez v12, :cond_18

    if-nez v9, :cond_18

    if-nez v11, :cond_18

    const/4 v2, 0x1

    if-ne v14, v2, :cond_19

    if-nez v10, :cond_19

    if-nez v13, :cond_19

    const/4 v2, 0x6

    goto/16 :goto_5

    :cond_18
    const/4 v2, 0x1

    :cond_19
    if-nez v12, :cond_1a

    if-ne v9, v2, :cond_1a

    if-nez v11, :cond_1a

    if-ne v14, v2, :cond_1a

    if-nez v10, :cond_1a

    if-nez v13, :cond_1a

    const/16 v2, 0x9

    goto/16 :goto_5

    :cond_1a
    if-nez v12, :cond_1b

    if-nez v9, :cond_1b

    const/4 v2, 0x1

    if-ne v11, v2, :cond_1b

    if-nez v14, :cond_1b

    if-nez v10, :cond_1b

    if-nez v13, :cond_1b

    const/16 v2, 0xa

    goto/16 :goto_5

    :cond_1b
    if-nez v12, :cond_1c

    const/4 v2, 0x1

    if-ne v9, v2, :cond_1c

    if-ne v11, v2, :cond_1c

    if-nez v14, :cond_1c

    if-nez v10, :cond_1c

    if-nez v13, :cond_1c

    const/16 v2, 0xd

    goto/16 :goto_5

    :cond_1c
    if-nez v12, :cond_f

    if-nez v9, :cond_f

    if-nez v11, :cond_f

    if-nez v14, :cond_f

    const/4 v2, 0x1

    if-ne v10, v2, :cond_f

    if-nez v13, :cond_f

    const/16 v2, 0xe

    goto/16 :goto_5

    :cond_1d
    move/from16 v11, v18

    move/from16 v14, v19

    if-nez v2, :cond_1e

    if-nez v12, :cond_1e

    if-nez v9, :cond_1e

    if-nez v11, :cond_1e

    const/4 v15, 0x1

    if-ne v14, v15, :cond_1e

    if-nez v10, :cond_1e

    if-nez v13, :cond_1e

    const/4 v2, 0x7

    goto/16 :goto_5

    :cond_1e
    const/4 v15, 0x6

    if-ne v2, v15, :cond_1f

    if-nez v12, :cond_1f

    if-nez v9, :cond_1f

    if-nez v11, :cond_1f

    const/4 v15, 0x1

    if-ne v14, v15, :cond_1f

    if-nez v10, :cond_1f

    if-nez v13, :cond_1f

    const/16 v2, 0x8

    goto :goto_5

    :cond_1f
    if-nez v2, :cond_20

    if-nez v12, :cond_20

    if-nez v9, :cond_20

    const/4 v15, 0x1

    if-ne v11, v15, :cond_20

    if-nez v14, :cond_20

    if-nez v10, :cond_20

    if-nez v13, :cond_20

    const/16 v2, 0xb

    goto :goto_5

    :cond_20
    const/4 v15, 0x6

    if-ne v2, v15, :cond_21

    if-nez v12, :cond_21

    if-nez v9, :cond_21

    const/4 v15, 0x1

    if-ne v11, v15, :cond_21

    if-nez v14, :cond_21

    if-nez v10, :cond_21

    if-nez v13, :cond_21

    const/16 v2, 0xc

    goto :goto_5

    :cond_21
    if-nez v2, :cond_22

    if-nez v12, :cond_22

    if-nez v9, :cond_22

    if-nez v11, :cond_22

    if-nez v14, :cond_22

    const/4 v15, 0x1

    if-ne v10, v15, :cond_22

    if-nez v13, :cond_22

    const/16 v2, 0xf

    goto :goto_5

    :cond_22
    if-ne v2, v7, :cond_f

    if-nez v12, :cond_f

    if-nez v9, :cond_f

    if-nez v11, :cond_f

    if-nez v14, :cond_f

    const/4 v2, 0x1

    if-ne v10, v2, :cond_f

    if-nez v13, :cond_f

    const/16 v2, 0x10

    .line 595
    :goto_5
    iget-object v9, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    iget v10, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdi:I

    int-to-long v10, v10

    invoke-virtual {v9, v10, v11}, Ldef/ace;->bk(J)V

    .line 596
    iget-boolean v9, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcW:Z

    if-eqz v9, :cond_23

    .line 597
    iget-object v9, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    iget v10, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdb:I

    iget v11, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdf:I

    add-int/2addr v10, v11

    mul-int/lit16 v10, v10, 0x3e8

    int-to-long v10, v10

    invoke-virtual {v9, v10, v11}, Ldef/ace;->bl(J)V

    goto :goto_6

    .line 599
    :cond_23
    iget-object v9, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    iget v10, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdb:I

    iget v11, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bde:I

    add-int/2addr v10, v11

    mul-int/lit16 v10, v10, 0x3e8

    int-to-long v10, v10

    invoke-virtual {v9, v10, v11}, Ldef/ace;->bl(J)V

    .line 601
    :goto_6
    iget-object v9, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    iget v10, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdb:I

    iget v11, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bde:I

    add-int/2addr v10, v11

    mul-int/lit16 v10, v10, 0x3e8

    int-to-long v10, v10

    invoke-virtual {v9, v10, v11}, Ldef/ace;->bj(J)V

    .line 602
    iget-object v9, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    iget v10, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->axt:I

    invoke-virtual {v9, v10}, Ldef/ace;->fI(I)V

    .line 603
    iget-object v9, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    invoke-virtual {v9, v0}, Ldef/ace;->fJ(I)V

    .line 604
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    invoke-virtual {v0, v2}, Ldef/ace;->fK(I)V

    .line 605
    iget v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdc:I

    const/16 v2, 0x8

    and-int/2addr v0, v2

    if-gtz v0, :cond_25

    iget v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdc:I

    and-int/lit16 v0, v0, 0x1000

    if-lez v0, :cond_24

    goto :goto_7

    .line 608
    :cond_24
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    invoke-virtual {v0, v5}, Ldef/ace;->fL(I)V

    goto :goto_8

    .line 606
    :cond_25
    :goto_7
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ldef/ace;->fL(I)V

    .line 610
    :goto_8
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    invoke-virtual {v0, v1}, Ldef/ace;->fM(I)V

    .line 611
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    iget v1, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdd:I

    invoke-virtual {v0, v1}, Ldef/ace;->fN(I)V

    .line 612
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    invoke-virtual {v0, v5}, Ldef/ace;->fO(I)V

    .line 613
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ldef/ace;->fP(I)V

    .line 614
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    iget v1, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdn:I

    invoke-virtual {v0, v1}, Ldef/ace;->fQ(I)V

    .line 615
    iget v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bda:I

    if-lez v0, :cond_26

    iget v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bde:I

    if-lez v0, :cond_26

    .line 616
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ldef/ace;->fR(I)V

    goto :goto_9

    .line 618
    :cond_26
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    invoke-virtual {v0, v5}, Ldef/ace;->fR(I)V

    .line 620
    :goto_9
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    iget v1, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdj:I

    invoke-virtual {v0, v1}, Ldef/ace;->fS(I)V

    .line 621
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcV:Ldef/ace;

    invoke-virtual {v0, v5}, Ldef/ace;->fT(I)V

    .line 623
    iput v5, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->aNV:I

    :goto_a
    const/16 v0, 0x10

    if-lt v5, v0, :cond_27

    .line 643
    iget-object v1, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->aND:Ldef/aap;

    iget v2, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->aNx:I

    move-object/from16 v0, p0

    move v5, v8

    invoke-direct/range {v0 .. v5}, Lcom/googlecode/mp4parser/authoring/tracks/m;->a(Ldef/aap;IJI)Ljava/util/List;

    move-result-object v0

    iput-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->aNE:Ljava/util/List;

    .line 644
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->aNE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [J

    iput-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcU:[J

    .line 645
    iget-object v0, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcU:[J

    iget v1, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcT:I

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([JJ)V

    const/4 v0, 0x1

    return v0

    :cond_27
    const/4 v0, 0x1

    .line 625
    iget v1, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdn:I

    shr-int/2addr v1, v5

    and-int/2addr v1, v0

    if-ne v1, v0, :cond_2a

    if-eqz v5, :cond_28

    const/16 v0, 0xc

    if-eq v5, v0, :cond_29

    const/16 v1, 0xe

    if-eq v5, v1, :cond_29

    packed-switch v5, :pswitch_data_1

    packed-switch v5, :pswitch_data_2

    .line 638
    iget v1, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->aNV:I

    add-int/2addr v1, v7

    iput v1, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->aNV:I

    goto :goto_b

    :cond_28
    const/16 v0, 0xc

    .line 634
    :cond_29
    :pswitch_1
    iget v1, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->aNV:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->aNV:I

    goto :goto_c

    :cond_2a
    const/16 v0, 0xc

    :goto_b
    const/4 v2, 0x1

    :goto_c
    add-int/lit8 v5, v5, 0x1

    goto :goto_a

    :cond_2b
    move/from16 v20, v17

    move/from16 v21, v18

    move/from16 v22, v19

    const/4 v1, 0x1

    const/16 v17, 0xc

    .line 299
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v18

    .line 300
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    const v5, 0x7ffe8001

    if-ne v7, v5, :cond_31

    if-ne v8, v1, :cond_2c

    move/from16 v17, v20

    move/from16 v18, v21

    move/from16 v19, v22

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v5, 0x0

    goto/16 :goto_1

    .line 306
    :cond_2c
    new-instance v5, Ldef/aev;

    invoke-direct {v5, v0}, Ldef/aev;-><init>(Ljava/nio/ByteBuffer;)V

    .line 308
    invoke-virtual {v5, v1}, Ldef/aev;->gK(I)I

    move-result v7

    const/4 v8, 0x5

    .line 309
    invoke-virtual {v5, v8}, Ldef/aev;->gK(I)I

    move-result v9

    .line 310
    invoke-virtual {v5, v1}, Ldef/aev;->gK(I)I

    move-result v8

    if-ne v7, v1, :cond_30

    const/16 v7, 0x1f

    if-ne v9, v7, :cond_30

    if-eqz v8, :cond_2d

    goto/16 :goto_f

    :cond_2d
    const/4 v7, 0x7

    .line 317
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    move-result v7

    add-int/2addr v7, v1

    mul-int/lit8 v7, v7, 0x20

    .line 318
    iput v7, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcT:I

    const/16 v1, 0xe

    .line 319
    invoke-virtual {v5, v1}, Ldef/aev;->gK(I)I

    move-result v1

    .line 320
    iget v7, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcS:I

    add-int/lit8 v9, v1, 0x1

    add-int/2addr v7, v9

    iput v7, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcS:I

    const/4 v7, 0x6

    .line 321
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    move-result v9

    const/4 v7, 0x4

    .line 322
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    move-result v14

    .line 324
    invoke-direct {v6, v14}, Lcom/googlecode/mp4parser/authoring/tracks/m;->fz(I)I

    move-result v7

    iput v7, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcQ:I

    const/4 v7, 0x5

    .line 326
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    move-result v7

    .line 328
    invoke-direct {v6, v7}, Lcom/googlecode/mp4parser/authoring/tracks/m;->fy(I)I

    move-result v7

    iput v7, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcR:I

    const/4 v7, 0x1

    .line 330
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    move-result v14

    if-eqz v14, :cond_2e

    const/4 v14, 0x0

    return v14

    .line 337
    :cond_2e
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    .line 338
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    .line 339
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    .line 340
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    const/4 v14, 0x3

    .line 341
    invoke-virtual {v5, v14}, Ldef/aev;->gK(I)I

    move-result v16

    .line 342
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    move-result v14

    .line 343
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    move/from16 v23, v2

    const/4 v2, 0x2

    .line 344
    invoke-virtual {v5, v2}, Ldef/aev;->gK(I)I

    .line 345
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    if-ne v8, v7, :cond_2f

    const/16 v8, 0x10

    .line 350
    invoke-virtual {v5, v8}, Ldef/aev;->gK(I)I

    .line 353
    :cond_2f
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    const/4 v7, 0x4

    .line 354
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    move-result v8

    .line 355
    invoke-virtual {v5, v2}, Ldef/aev;->gK(I)I

    const/4 v2, 0x3

    .line 356
    invoke-virtual {v5, v2}, Ldef/aev;->gK(I)I

    move-result v2

    packed-switch v2, :pswitch_data_3

    :pswitch_2
    const/4 v1, 0x0

    return v1

    :pswitch_3
    const/16 v2, 0x18

    .line 372
    iput v2, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->axt:I

    goto :goto_d

    :pswitch_4
    const/16 v2, 0x14

    .line 367
    iput v2, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->axt:I

    goto :goto_d

    :pswitch_5
    const/16 v2, 0x10

    .line 362
    iput v2, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->axt:I

    :goto_d
    const/4 v2, 0x1

    .line 379
    invoke-virtual {v5, v2}, Ldef/aev;->gK(I)I

    .line 380
    invoke-virtual {v5, v2}, Ldef/aev;->gK(I)I

    packed-switch v8, :pswitch_data_4

    const/4 v7, 0x4

    .line 397
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    goto :goto_e

    :pswitch_6
    const/4 v7, 0x4

    .line 392
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    goto :goto_e

    :pswitch_7
    const/4 v7, 0x4

    .line 387
    invoke-virtual {v5, v7}, Ldef/aev;->gK(I)I

    :goto_e
    add-int v18, v18, v1

    add-int/lit8 v1, v18, 0x1

    .line 400
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move/from16 v17, v20

    move/from16 v18, v21

    move/from16 v19, v22

    move/from16 v2, v23

    const/4 v1, -0x1

    const/4 v5, 0x0

    const/4 v8, 0x1

    goto/16 :goto_1

    :cond_30
    :goto_f
    const/4 v1, 0x0

    return v1

    :cond_31
    move/from16 v23, v2

    const/16 v1, 0x10

    const/16 v2, 0x14

    const v5, 0x64582025

    if-ne v7, v5, :cond_43

    const/4 v5, -0x1

    if-ne v8, v5, :cond_32

    .line 405
    iget v7, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdl:I

    iput v7, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcT:I

    const/4 v8, 0x0

    .line 408
    :cond_32
    new-instance v7, Ldef/aev;

    invoke-direct {v7, v0}, Ldef/aev;-><init>(Ljava/nio/ByteBuffer;)V

    const/16 v11, 0x8

    .line 409
    invoke-virtual {v7, v11}, Ldef/aev;->gK(I)I

    const/4 v1, 0x2

    .line 410
    invoke-virtual {v7, v1}, Ldef/aev;->gK(I)I

    const/4 v1, 0x1

    .line 411
    invoke-virtual {v7, v1}, Ldef/aev;->gK(I)I

    move-result v19

    if-nez v19, :cond_33

    const/16 v2, 0x10

    goto :goto_10

    :cond_33
    const/16 v11, 0xc

    .line 418
    :goto_10
    invoke-virtual {v7, v11}, Ldef/aev;->gK(I)I

    move-result v11

    add-int/2addr v11, v1

    .line 419
    invoke-virtual {v7, v2}, Ldef/aev;->gK(I)I

    move-result v2

    add-int/2addr v2, v1

    add-int v11, v18, v11

    .line 420
    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 421
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    const v11, 0x5a5a5a5a

    if-ne v7, v11, :cond_35

    if-ne v15, v1, :cond_34

    const/16 v23, 0x1

    :cond_34
    move-wide/from16 v24, v3

    move/from16 v17, v20

    move/from16 v5, v21

    move/from16 v19, v22

    const/4 v15, 0x1

    goto/16 :goto_11

    :cond_35
    const v11, 0x47004a03

    if-ne v7, v11, :cond_37

    move/from16 v11, v20

    if-ne v11, v1, :cond_36

    const/16 v23, 0x1

    :cond_36
    move-wide/from16 v24, v3

    move/from16 v5, v21

    move/from16 v19, v22

    const/16 v17, 0x1

    goto/16 :goto_11

    :cond_37
    move/from16 v11, v20

    const v5, 0x1d95f262

    if-ne v7, v5, :cond_39

    move/from16 v5, v21

    if-ne v5, v1, :cond_38

    const/16 v23, 0x1

    :cond_38
    move-wide/from16 v24, v3

    move/from16 v17, v11

    move/from16 v19, v22

    const/4 v5, 0x1

    goto :goto_11

    :cond_39
    move-wide/from16 v24, v3

    move/from16 v5, v21

    const v3, 0x655e315e

    if-ne v7, v3, :cond_3b

    move/from16 v3, v22

    if-ne v3, v1, :cond_3a

    const/16 v23, 0x1

    :cond_3a
    move/from16 v17, v11

    const/16 v19, 0x1

    goto :goto_11

    :cond_3b
    move/from16 v3, v22

    const v4, 0xa801921

    if-ne v7, v4, :cond_3d

    if-ne v13, v1, :cond_3c

    const/16 v23, 0x1

    :cond_3c
    move/from16 v19, v3

    move/from16 v17, v11

    const/4 v13, 0x1

    goto :goto_11

    :cond_3d
    const v4, 0x41a29547

    if-ne v7, v4, :cond_3f

    if-ne v10, v1, :cond_3e

    const/16 v23, 0x1

    :cond_3e
    move/from16 v19, v3

    move/from16 v17, v11

    const/4 v10, 0x1

    goto :goto_11

    :cond_3f
    const v4, 0x2b09261

    if-ne v7, v4, :cond_41

    if-ne v12, v1, :cond_40

    const/16 v23, 0x1

    :cond_40
    move/from16 v19, v3

    move/from16 v17, v11

    const/4 v12, 0x1

    goto :goto_11

    :cond_41
    move/from16 v19, v3

    move/from16 v17, v11

    :goto_11
    if-nez v23, :cond_42

    .line 459
    iget v3, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcS:I

    add-int/2addr v3, v2

    iput v3, v6, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcS:I

    :cond_42
    add-int v2, v18, v2

    .line 461
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move/from16 v18, v5

    move/from16 v2, v23

    move-wide/from16 v3, v24

    const/4 v1, -0x1

    const/4 v5, 0x0

    const/4 v11, 0x1

    goto/16 :goto_1

    .line 463
    :cond_43
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "No DTS_SYNCWORD_* found at "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 255
    :cond_44
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v4

    long-to-int v4, v4

    if-ne v1, v3, :cond_45

    const v5, 0x44484452

    if-ne v2, v5, :cond_45

    .line 257
    invoke-direct {v6, v4, v0}, Lcom/googlecode/mp4parser/authoring/tracks/m;->a(ILjava/nio/ByteBuffer;)V

    goto :goto_13

    :cond_45
    const v5, 0x434f5245

    if-ne v1, v5, :cond_46

    const v5, 0x53534d44

    if-ne v2, v5, :cond_46

    .line 259
    invoke-direct {v6, v4, v0}, Lcom/googlecode/mp4parser/authoring/tracks/m;->b(ILjava/nio/ByteBuffer;)Z

    move-result v1

    if-nez v1, :cond_49

    const/4 v14, 0x0

    return v14

    :cond_46
    const/4 v14, 0x0

    const v5, 0x41555052

    if-ne v1, v5, :cond_47

    const v5, 0x2d484452

    if-ne v2, v5, :cond_47

    .line 263
    invoke-direct {v6, v4, v0}, Lcom/googlecode/mp4parser/authoring/tracks/m;->c(ILjava/nio/ByteBuffer;)Z

    move-result v1

    if-nez v1, :cond_49

    return v14

    :cond_47
    const v5, 0x45585453

    if-ne v1, v5, :cond_48

    const v1, 0x535f4d44

    if-ne v2, v1, :cond_48

    .line 267
    invoke-direct {v6, v4, v0}, Lcom/googlecode/mp4parser/authoring/tracks/m;->d(ILjava/nio/ByteBuffer;)Z

    move-result v1

    if-nez v1, :cond_49

    return v14

    :cond_48
    :goto_12
    if-lt v14, v4, :cond_4a

    .line 275
    :cond_49
    :goto_13
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 276
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    goto/16 :goto_0

    .line 272
    :cond_4a
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    add-int/lit8 v14, v14, 0x1

    goto :goto_12

    .line 251
    :cond_4b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "data does not start with \'DTSHDHDR\' as required for a DTS-HD file"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x3
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x7
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_2
        :pswitch_3
        :pswitch_3
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x6
        :pswitch_7
        :pswitch_6
    .end packed-switch
.end method

.method private a(Ldef/aap;IJI)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/aap;",
            "IJI)",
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

    .line 651
    new-instance v8, Lcom/googlecode/mp4parser/authoring/tracks/m$a;

    int-to-long v3, p2

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move-wide v5, p3

    move v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/m;Ldef/aap;JJI)V

    .line 653
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 655
    :goto_0
    invoke-virtual {v8}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->Kp()Ljava/nio/ByteBuffer;

    move-result-object p2

    if-nez p2, :cond_0

    .line 672
    sget-object p2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string p3, "all samples found"

    invoke-virtual {p2, p3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-object p1

    .line 657
    :cond_0
    new-instance p3, Lcom/googlecode/mp4parser/authoring/tracks/m$1;

    invoke-direct {p3, p0, p2}, Lcom/googlecode/mp4parser/authoring/tracks/m$1;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/m;Ljava/nio/ByteBuffer;)V

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method private a(ILjava/nio/ByteBuffer;)V
    .locals 4

    .line 142
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    .line 143
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    .line 144
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    .line 145
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    .line 146
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    .line 147
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    .line 148
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    iput v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcZ:I

    and-int/lit8 v1, v0, 0x1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 151
    iput-boolean v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcW:Z

    :cond_0
    and-int/lit8 v1, v0, 0x8

    const/16 v3, 0x8

    if-ne v1, v3, :cond_1

    .line 154
    iput-boolean v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcX:Z

    :cond_1
    const/16 v1, 0x10

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_2

    .line 157
    iput-boolean v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcY:Z

    .line 158
    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcZ:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcZ:I

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 160
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcZ:I

    :goto_0
    const/16 v0, 0xe

    :goto_1
    if-lt v0, p1, :cond_3

    return-void

    .line 164
    :cond_3
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method private b(ILjava/nio/ByteBuffer;)Z
    .locals 3

    .line 170
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    .line 171
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    shl-int/lit8 v0, v0, 0x10

    const v2, 0xffff

    and-int/2addr v1, v2

    or-int/2addr v0, v1

    .line 172
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bda:I

    .line 173
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdb:I

    .line 174
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdc:I

    .line 175
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdd:I

    const/16 v0, 0xb

    :goto_0
    if-lt v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 178
    :cond_0
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private c(ILjava/nio/ByteBuffer;)Z
    .locals 4

    .line 185
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    .line 186
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    .line 187
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 188
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    shl-int/lit8 v1, v1, 0x10

    const v3, 0xffff

    and-int/2addr v2, v3

    or-int/2addr v1, v2

    .line 189
    iput v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdi:I

    .line 190
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdk:I

    .line 191
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdl:I

    .line 192
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 193
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    shl-int/lit8 v1, v1, 0x20

    and-int/2addr v2, v3

    or-int/2addr v1, v2

    .line 194
    iput v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdm:I

    .line 195
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdn:I

    .line 196
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdo:I

    and-int/lit8 v1, v0, 0x3

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 199
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 200
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    shl-int/lit8 v1, v1, 0x10

    and-int/2addr v2, v3

    or-int/2addr v1, v2

    .line 201
    iput v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdp:I

    .line 202
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdq:I

    .line 203
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdr:I

    const/16 v1, 0x1c

    goto :goto_0

    :cond_0
    const/16 v1, 0x15

    :goto_0
    and-int/lit8 v2, v0, 0x4

    if-lez v2, :cond_1

    .line 207
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    iput v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bds:I

    add-int/lit8 v1, v1, 0x1

    :cond_1
    and-int/lit8 v0, v0, 0x8

    const/4 v2, 0x1

    if-lez v0, :cond_2

    .line 211
    iput v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdj:I

    :cond_2
    :goto_1
    if-lt v1, p1, :cond_3

    return v2

    .line 214
    :cond_3
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private d(ILjava/nio/ByteBuffer;)Z
    .locals 3

    .line 225
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    .line 226
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    shl-int/lit8 v0, v0, 0x10

    const v2, 0xffff

    and-int/2addr v1, v2

    or-int/2addr v0, v1

    .line 227
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bde:I

    .line 229
    iget-boolean v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcW:Z

    if-eqz v0, :cond_0

    .line 230
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    .line 231
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    shl-int/lit8 v0, v0, 0x10

    and-int/2addr v1, v2

    or-int/2addr v0, v1

    .line 232
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdf:I

    .line 233
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdg:I

    const/16 v0, 0x8

    goto :goto_0

    .line 236
    :cond_0
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bdh:I

    const/4 v0, 0x7

    :goto_0
    if-lt v0, p1, :cond_1

    const/4 p1, 0x1

    return p1

    .line 240
    :cond_1
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private fy(I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    packed-switch p1, :pswitch_data_0

    .line 786
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unknown bitrate value"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    const/4 p1, -0x1

    goto :goto_0

    :pswitch_1
    const/16 p1, 0x600

    goto :goto_0

    :pswitch_2
    const/16 p1, 0x5c0

    goto :goto_0

    :pswitch_3
    const/16 p1, 0x583

    goto :goto_0

    :pswitch_4
    const/16 p1, 0x580

    goto :goto_0

    :pswitch_5
    const/16 p1, 0x540

    goto :goto_0

    :pswitch_6
    const/16 p1, 0x500

    goto :goto_0

    :pswitch_7
    const/16 p1, 0x480

    goto :goto_0

    :pswitch_8
    const/16 p1, 0x400

    goto :goto_0

    :pswitch_9
    const/16 p1, 0x3c0

    goto :goto_0

    :pswitch_a
    const/16 p1, 0x300

    goto :goto_0

    :pswitch_b
    const/16 p1, 0x280

    goto :goto_0

    :pswitch_c
    const/16 p1, 0x240

    goto :goto_0

    :pswitch_d
    const/16 p1, 0x200

    goto :goto_0

    :pswitch_e
    const/16 p1, 0x1c0

    goto :goto_0

    :pswitch_f
    const/16 p1, 0x180

    goto :goto_0

    :pswitch_10
    const/16 p1, 0x140

    goto :goto_0

    :pswitch_11
    const/16 p1, 0x100

    goto :goto_0

    :pswitch_12
    const/16 p1, 0xe0

    goto :goto_0

    :pswitch_13
    const/16 p1, 0xc0

    goto :goto_0

    :pswitch_14
    const/16 p1, 0x80

    goto :goto_0

    :pswitch_15
    const/16 p1, 0x70

    goto :goto_0

    :pswitch_16
    const/16 p1, 0x60

    goto :goto_0

    :pswitch_17
    const/16 p1, 0x40

    goto :goto_0

    :pswitch_18
    const/16 p1, 0x38

    goto :goto_0

    :pswitch_19
    const/16 p1, 0x20

    :goto_0
    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private fz(I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    packed-switch p1, :pswitch_data_0

    .line 834
    :pswitch_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unknown Sample Rate"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_1
    const p1, 0xbb80

    goto :goto_0

    :pswitch_2
    const/16 p1, 0x5dc0

    goto :goto_0

    :pswitch_3
    const/16 p1, 0x2ee0

    goto :goto_0

    :pswitch_4
    const p1, 0xac44

    goto :goto_0

    :pswitch_5
    const/16 p1, 0x5622

    goto :goto_0

    :pswitch_6
    const/16 p1, 0x2b11

    goto :goto_0

    :pswitch_7
    const/16 p1, 0x7d00

    goto :goto_0

    :pswitch_8
    const/16 p1, 0x3e80

    goto :goto_0

    :pswitch_9
    const/16 p1, 0x1f40

    :goto_0
    return p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->baO:Ldef/uk;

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

    .line 110
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->aNE:Ljava/util/List;

    return-object v0
.end method

.method public JZ()[J
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->bcU:[J

    return-object v0
.end method

.method public Ka()Ldef/abg;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->baT:Ldef/abg;

    return-object v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m;->aND:Ldef/aap;

    invoke-interface {v0}, Ldef/aap;->close()V

    return-void
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    const-string v0, "soun"

    return-object v0
.end method
