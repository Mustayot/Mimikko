.class public Ldef/aaz;
.super Ldef/abc;
.source "CencMp4TrackImplImpl.java"

# interfaces
.implements Lcom/googlecode/mp4parser/authoring/tracks/h;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/aaz$a;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private baD:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bni;",
            ">;"
        }
    .end annotation
.end field

.field private baE:Ljava/util/UUID;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public varargs constructor <init>(Ljava/lang/String;Ldef/ux;[Ldef/sl;)V
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 42
    invoke-direct/range {p0 .. p3}, Ldef/abc;-><init>(Ljava/lang/String;Ldef/ux;[Ldef/sl;)V

    const-string v2, "mdia[0]/minf[0]/stbl[0]/stsd[0]/enc.[0]/sinf[0]/schm[0]"

    .line 44
    invoke-static {v1, v2}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v2

    check-cast v2, Ldef/up;

    .line 47
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Ldef/aaz;->baD:Ljava/util/List;

    .line 48
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->DI()Ldef/uy;

    move-result-object v2

    invoke-virtual {v2}, Ldef/uy;->DK()J

    move-result-wide v2

    .line 49
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->BV()Ldef/tb;

    move-result-object v4

    const-class v5, Ldef/vo;

    invoke-interface {v4, v5}, Ldef/tb;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_7

    .line 52
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->BV()Ldef/tb;

    move-result-object v4

    check-cast v4, Ldef/sv;

    invoke-interface {v4}, Ldef/sv;->BV()Ldef/tb;

    move-result-object v4

    const-class v8, Ldef/vq;

    invoke-interface {v4, v8}, Ldef/tb;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_0

    goto/16 :goto_a

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldef/vq;

    .line 53
    const-class v9, Ldef/vy;

    invoke-virtual {v8, v9}, Ldef/vq;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v9

    .line 54
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_1
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ldef/vy;

    .line 55
    invoke-virtual {v10}, Ldef/vy;->EA()Ldef/vz;

    move-result-object v11

    invoke-virtual {v11}, Ldef/vz;->DK()J

    move-result-wide v11

    cmp-long v13, v11, v2

    if-nez v13, :cond_1

    const-string v11, "mdia[0]/minf[0]/stbl[0]/stsd[0]/enc.[0]/sinf[0]/schi[0]/tenc[0]"

    .line 56
    invoke-static {v1, v11}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v11

    check-cast v11, Ldef/bnk;

    .line 57
    invoke-virtual {v11}, Ldef/bnk;->KU()Ljava/util/UUID;

    move-result-object v12

    iput-object v12, v0, Ldef/aaz;->baE:Ljava/util/UUID;

    .line 60
    invoke-virtual {v10}, Ldef/vy;->EA()Ldef/vz;

    move-result-object v12

    invoke-virtual {v12}, Ldef/vz;->EB()Z

    move-result v12

    if-eqz v12, :cond_3

    .line 61
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->BV()Ldef/tb;

    move-result-object v12

    check-cast v12, Ldef/sv;

    invoke-interface {v12}, Ldef/sv;->BV()Ldef/tb;

    move-result-object v12

    .line 62
    invoke-virtual {v10}, Ldef/vy;->EA()Ldef/vz;

    move-result-object v13

    invoke-virtual {v13}, Ldef/vz;->EG()J

    move-result-wide v13

    goto :goto_2

    :cond_3
    move-object v12, v8

    const-wide/16 v13, 0x0

    .line 68
    :goto_2
    new-instance v15, Ldef/aaz$a;

    invoke-direct {v15, v0, v10}, Ldef/aaz$a;-><init>(Ldef/aaz;Ldef/tb;)V

    invoke-virtual {v15}, Ldef/aaz$a;->JU()Ldef/aaz$a;

    move-result-object v15

    .line 69
    invoke-virtual {v15}, Ldef/aaz$a;->JT()Ldef/bmq;

    move-result-object v16

    .line 70
    invoke-virtual {v15}, Ldef/aaz$a;->JS()Ldef/bmr;

    move-result-object v15

    .line 73
    invoke-virtual/range {v16 .. v16}, Ldef/bmq;->aDs()[J

    move-result-object v5

    .line 77
    const-class v6, Ldef/wb;

    invoke-virtual {v10, v6}, Ldef/vy;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v6

    const/4 v10, 0x0

    const/16 v16, 0x0

    .line 79
    :goto_3
    array-length v7, v5

    if-lt v10, v7, :cond_4

    goto :goto_1

    .line 80
    :cond_4
    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/wb;

    invoke-virtual {v7}, Ldef/wb;->Cg()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    .line 81
    aget-wide v19, v5, v10

    move-wide/from16 v21, v2

    move-object/from16 v23, v4

    move-object/from16 v24, v5

    move/from16 v2, v16

    const-wide/16 v3, 0x0

    :goto_4
    add-int v5, v16, v7

    if-lt v2, v5, :cond_6

    move-object/from16 v25, v6

    add-long v6, v13, v19

    .line 87
    invoke-interface {v12, v6, v7, v3, v4}, Ldef/tb;->k(JJ)Ljava/nio/ByteBuffer;

    move-result-object v6

    move/from16 v2, v16

    :goto_5
    if-lt v2, v5, :cond_5

    add-int/lit8 v10, v10, 0x1

    move/from16 v16, v5

    move-wide/from16 v2, v21

    move-object/from16 v4, v23

    move-object/from16 v5, v24

    move-object/from16 v6, v25

    goto :goto_3

    .line 89
    :cond_5
    invoke-virtual {v15, v2}, Ldef/bmr;->pz(I)S

    move-result v3

    .line 90
    iget-object v4, v0, Ldef/aaz;->baD:Ljava/util/List;

    .line 91
    invoke-virtual {v11}, Ldef/bnk;->KT()I

    move-result v7

    move-object/from16 v26, v8

    move-object/from16 v27, v9

    int-to-long v8, v3

    invoke-direct {v0, v7, v6, v8, v9}, Ldef/aaz;->a(ILjava/nio/ByteBuffer;J)Ldef/bni;

    move-result-object v3

    .line 90
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v8, v26

    move-object/from16 v9, v27

    goto :goto_5

    :cond_6
    move-object/from16 v25, v6

    move-object/from16 v26, v8

    move-object/from16 v27, v9

    .line 85
    invoke-virtual {v15, v2}, Ldef/bmr;->pz(I)S

    move-result v5

    int-to-long v5, v5

    add-long/2addr v3, v5

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v6, v25

    goto :goto_4

    :cond_7
    const-string v2, "mdia[0]/minf[0]/stbl[0]/stsd[0]/enc.[0]/sinf[0]/schi[0]/tenc[0]"

    .line 103
    invoke-static {v1, v2}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v2

    check-cast v2, Ldef/bnk;

    .line 104
    invoke-virtual {v2}, Ldef/bnk;->KU()Ljava/util/UUID;

    move-result-object v3

    iput-object v3, v0, Ldef/aaz;->baE:Ljava/util/UUID;

    const-string v3, "mdia[0]/minf[0]/stbl[0]/stco[0]"

    .line 105
    invoke-static {v1, v3}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v3

    check-cast v3, Ldef/sx;

    if-nez v3, :cond_8

    const-string v3, "mdia[0]/minf[0]/stbl[0]/co64[0]"

    .line 108
    invoke-static {v1, v3}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v3

    check-cast v3, Ldef/sx;

    .line 110
    :cond_8
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->CF()Ldef/um;

    move-result-object v4

    invoke-virtual {v4}, Ldef/um;->Dm()Ldef/un;

    move-result-object v4

    invoke-virtual {v3}, Ldef/sx;->BX()[J

    move-result-object v3

    array-length v3, v3

    invoke-virtual {v4, v3}, Ldef/un;->dE(I)[J

    move-result-object v3

    .line 113
    new-instance v4, Ldef/aaz$a;

    const-string v5, "mdia[0]/minf[0]/stbl[0]"

    invoke-static {v1, v5}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v5

    check-cast v5, Ldef/tb;

    invoke-direct {v4, v0, v5}, Ldef/aaz$a;-><init>(Ldef/aaz;Ldef/tb;)V

    invoke-virtual {v4}, Ldef/aaz$a;->JU()Ldef/aaz$a;

    move-result-object v4

    .line 114
    invoke-static {v4}, Ldef/aaz$a;->a(Ldef/aaz$a;)Ldef/bmq;

    move-result-object v5

    .line 115
    invoke-static {v4}, Ldef/aaz$a;->b(Ldef/aaz$a;)Ldef/bmr;

    move-result-object v4

    .line 117
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->BV()Ldef/tb;

    move-result-object v1

    check-cast v1, Ldef/tz;

    invoke-virtual {v1}, Ldef/tz;->BV()Ldef/tb;

    move-result-object v1

    .line 119
    invoke-virtual {v5}, Ldef/bmq;->aDs()[J

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_c

    .line 120
    invoke-virtual {v5}, Ldef/bmq;->aDs()[J

    move-result-object v3

    const/4 v6, 0x0

    aget-wide v7, v3, v6

    .line 122
    invoke-virtual {v4}, Ldef/bmr;->aDt()I

    move-result v3

    if-lez v3, :cond_9

    .line 123
    invoke-virtual {v4}, Ldef/bmr;->aDv()I

    move-result v3

    invoke-virtual {v4}, Ldef/bmr;->aDt()I

    move-result v5

    mul-int v3, v3, v5

    add-int/2addr v3, v6

    goto :goto_7

    :cond_9
    const/4 v3, 0x0

    const/4 v5, 0x0

    .line 125
    :goto_6
    invoke-virtual {v4}, Ldef/bmr;->aDv()I

    move-result v9

    if-lt v3, v9, :cond_b

    move v3, v5

    :goto_7
    int-to-long v9, v3

    .line 129
    invoke-interface {v1, v7, v8, v9, v10}, Ldef/tb;->k(JJ)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 130
    :goto_8
    invoke-virtual {v4}, Ldef/bmr;->aDv()I

    move-result v1

    if-lt v6, v1, :cond_a

    goto :goto_a

    .line 131
    :cond_a
    iget-object v1, v0, Ldef/aaz;->baD:Ljava/util/List;

    .line 132
    invoke-virtual {v2}, Ldef/bnk;->KT()I

    move-result v3

    invoke-virtual {v4, v6}, Ldef/bmr;->pz(I)S

    move-result v5

    int-to-long v7, v5

    invoke-direct {v0, v3, v9, v7, v8}, Ldef/aaz;->a(ILjava/nio/ByteBuffer;J)Ldef/bni;

    move-result-object v3

    .line 131
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 126
    :cond_b
    invoke-virtual {v4}, Ldef/bmr;->aDu()[S

    move-result-object v9

    aget-short v9, v9, v3

    add-int/2addr v5, v9

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_c
    const/4 v6, 0x0

    .line 136
    invoke-virtual {v5}, Ldef/bmq;->aDs()[J

    move-result-object v7

    array-length v7, v7

    array-length v8, v3

    if-ne v7, v8, :cond_11

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 138
    :goto_9
    array-length v9, v3

    if-lt v7, v9, :cond_d

    :goto_a
    return-void

    .line 139
    :cond_d
    invoke-virtual {v5}, Ldef/bmq;->aDs()[J

    move-result-object v9

    aget-wide v10, v9, v7

    .line 141
    invoke-virtual {v4}, Ldef/bmr;->aDt()I

    move-result v9

    if-lez v9, :cond_e

    .line 142
    invoke-virtual {v4}, Ldef/bmr;->aDv()I

    move-result v9

    int-to-long v12, v9

    aget-wide v14, v3, v7

    mul-long v12, v12, v14

    const-wide/16 v14, 0x0

    add-long/2addr v12, v14

    goto :goto_c

    :cond_e
    const-wide/16 v14, 0x0

    move-wide v12, v14

    const/4 v9, 0x0

    :goto_b
    int-to-long v14, v9

    .line 144
    aget-wide v16, v3, v7

    cmp-long v18, v14, v16

    if-ltz v18, :cond_10

    .line 149
    :goto_c
    invoke-interface {v1, v10, v11, v12, v13}, Ldef/tb;->k(JJ)Ljava/nio/ByteBuffer;

    move-result-object v14

    const/4 v9, 0x0

    :goto_d
    int-to-long v10, v9

    .line 150
    aget-wide v12, v3, v7

    cmp-long v15, v10, v12

    if-ltz v15, :cond_f

    int-to-long v8, v8

    .line 157
    aget-wide v10, v3, v7

    add-long/2addr v8, v10

    long-to-int v8, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_9

    :cond_f
    add-int v10, v8, v9

    .line 151
    invoke-virtual {v4, v10}, Ldef/bmr;->pz(I)S

    move-result v10

    int-to-long v10, v10

    .line 152
    iget-object v12, v0, Ldef/aaz;->baD:Ljava/util/List;

    .line 154
    invoke-virtual {v2}, Ldef/bnk;->KT()I

    move-result v13

    invoke-direct {v0, v13, v14, v10, v11}, Ldef/aaz;->a(ILjava/nio/ByteBuffer;J)Ldef/bni;

    move-result-object v10

    .line 152
    invoke-interface {v12, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_d

    :cond_10
    add-int v14, v8, v9

    .line 145
    invoke-virtual {v4, v14}, Ldef/bmr;->pz(I)S

    move-result v14

    int-to-long v14, v14

    add-long/2addr v12, v14

    add-int/lit8 v9, v9, 0x1

    goto :goto_b

    .line 160
    :cond_11
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Number of saio offsets must be either 1 or number of chunks"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private a(ILjava/nio/ByteBuffer;J)Ldef/bni;
    .locals 4

    .line 166
    new-instance v0, Ldef/bni;

    invoke-direct {v0}, Ldef/bni;-><init>()V

    const-wide/16 v1, 0x0

    cmp-long v3, p3, v1

    if-lez v3, :cond_1

    .line 168
    new-array v1, p1, [B

    iput-object v1, v0, Ldef/bni;->iv:[B

    .line 169
    iget-object v1, v0, Ldef/bni;->iv:[B

    invoke-virtual {p2, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    int-to-long v1, p1

    cmp-long p1, p3, v1

    if-lez p1, :cond_1

    .line 171
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result p1

    .line 172
    new-array p1, p1, [Ldef/bni$j;

    iput-object p1, v0, Ldef/bni;->dzD:[Ldef/bni$j;

    const/4 p1, 0x0

    .line 173
    :goto_0
    iget-object p3, v0, Ldef/bni;->dzD:[Ldef/bni$j;

    array-length p3, p3

    if-lt p1, p3, :cond_0

    goto :goto_1

    .line 174
    :cond_0
    iget-object p3, v0, Ldef/bni;->dzD:[Ldef/bni$j;

    .line 175
    invoke-static {p2}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result p4

    .line 176
    invoke-static {p2}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    .line 174
    invoke-virtual {v0, p4, v1, v2}, Ldef/bni;->o(IJ)Ldef/bni$j;

    move-result-object p4

    aput-object p4, p3, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-object v0
.end method


# virtual methods
.method public JP()Ljava/util/UUID;
    .locals 1

    .line 184
    iget-object v0, p0, Ldef/aaz;->baE:Ljava/util/UUID;

    return-object v0
.end method

.method public JQ()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public JR()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/bni;",
            ">;"
        }
    .end annotation

    .line 192
    iget-object v0, p0, Ldef/aaz;->baD:Ljava/util/List;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enc("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-super {p0}, Ldef/abc;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CencMp4TrackImpl{handler=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 198
    invoke-virtual {p0}, Ldef/aaz;->getHandler()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 199
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 197
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
