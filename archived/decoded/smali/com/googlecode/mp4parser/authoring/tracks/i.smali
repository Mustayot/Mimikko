.class public Lcom/googlecode/mp4parser/authoring/tracks/i;
.super Ljava/lang/Object;
.source "CencEncryptingTrackImpl.java"

# interfaces
.implements Lcom/googlecode/mp4parser/authoring/tracks/h;


# instance fields
.field aNE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation
.end field

.field baC:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ldef/afk;",
            "[J>;"
        }
    .end annotation
.end field

.field baE:Ljava/util/UUID;

.field bcE:Ldef/ahg;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ahg<",
            "Ljava/lang/Integer;",
            "Ljavax/crypto/SecretKey;",
            ">;"
        }
    .end annotation
.end field

.field private final bcF:Ljava/lang/String;

.field bcG:Ldef/abf;

.field bcH:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/util/UUID;",
            "Ljavax/crypto/SecretKey;",
            ">;"
        }
    .end annotation
.end field

.field bcI:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bni;",
            ">;"
        }
    .end annotation
.end field

.field bcJ:Z

.field bcK:Z

.field bcu:Ldef/uk;


# direct methods
.method public constructor <init>(Ldef/abf;Ljava/util/UUID;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/abf;",
            "Ljava/util/UUID;",
            "Ljava/util/Map<",
            "Ljava/util/UUID;",
            "Ljavax/crypto/SecretKey;",
            ">;",
            "Ljava/util/Map<",
            "Ldef/afj;",
            "[J>;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    .line 60
    invoke-direct/range {v0 .. v7}, Lcom/googlecode/mp4parser/authoring/tracks/i;-><init>(Ldef/abf;Ljava/util/UUID;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public constructor <init>(Ldef/abf;Ljava/util/UUID;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;ZZ)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/abf;",
            "Ljava/util/UUID;",
            "Ljava/util/Map<",
            "Ljava/util/UUID;",
            "Ljavax/crypto/SecretKey;",
            ">;",
            "Ljava/util/Map<",
            "Ldef/afj;",
            "[J>;",
            "Ljava/lang/String;",
            "ZZ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v4, p6

    .line 75
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    iput-object v5, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcH:Ljava/util/Map;

    const/4 v5, 0x0

    .line 44
    iput-boolean v5, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcJ:Z

    .line 45
    iput-boolean v5, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcK:Z

    const/4 v6, 0x0

    .line 46
    iput-object v6, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcu:Ldef/uk;

    move-object/from16 v7, p1

    .line 78
    iput-object v7, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    .line 79
    iput-object v2, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcH:Ljava/util/Map;

    .line 80
    iput-object v1, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->baE:Ljava/util/UUID;

    .line 81
    iput-boolean v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcJ:Z

    move-object/from16 v8, p5

    .line 82
    iput-object v8, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcF:Ljava/lang/String;

    .line 83
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    iput-object v8, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->baC:Ljava/util/Map;

    .line 84
    invoke-interface/range {p1 .. p1}, Ldef/abf;->JO()Ljava/util/Map;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_17

    if-eqz p4, :cond_1

    .line 90
    invoke-interface/range {p4 .. p4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_0

    goto :goto_2

    :cond_0
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 91
    iget-object v10, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->baC:Ljava/util/Map;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldef/afk;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [J

    invoke-interface {v10, v11, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 94
    :cond_1
    :goto_2
    new-instance v8, Lcom/googlecode/mp4parser/authoring/tracks/i$1;

    iget-object v9, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->baC:Ljava/util/Map;

    invoke-direct {v8, v0, v9}, Lcom/googlecode/mp4parser/authoring/tracks/i$1;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/i;Ljava/util/Map;)V

    iput-object v8, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->baC:Ljava/util/Map;

    .line 105
    invoke-interface/range {p1 .. p1}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v8

    iput-object v8, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->aNE:Ljava/util/List;

    .line 106
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcI:Ljava/util/List;

    .line 108
    new-instance v9, Ljava/math/BigInteger;

    const-string v8, "1"

    invoke-direct {v9, v8}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    const/16 v10, 0x8

    .line 109
    new-array v8, v10, [B

    if-nez v4, :cond_2

    .line 112
    new-instance v4, Ljava/security/SecureRandom;

    invoke-direct {v4}, Ljava/security/SecureRandom;-><init>()V

    .line 113
    invoke-virtual {v4, v8}, Ljava/util/Random;->nextBytes([B)V

    .line 115
    :cond_2
    new-instance v11, Ljava/math/BigInteger;

    const/4 v12, 0x1

    invoke-direct {v11, v12, v8}, Ljava/math/BigInteger;-><init>(I[B)V

    .line 118
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    if-eqz p4, :cond_3

    .line 120
    invoke-interface/range {p4 .. p4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v13, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 122
    :cond_3
    new-instance v3, Ldef/ahg;

    invoke-direct {v3}, Ldef/ahg;-><init>()V

    iput-object v3, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcE:Ldef/ahg;

    const/4 v14, -0x1

    const/4 v3, -0x1

    const/4 v15, 0x0

    .line 124
    :goto_3
    invoke-interface/range {p1 .. p1}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lt v15, v4, :cond_10

    .line 154
    invoke-interface/range {p1 .. p1}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object v1

    invoke-virtual {v1}, Ldef/uk;->Dh()Ldef/we;

    move-result-object v1

    invoke-virtual {v1}, Ldef/we;->Ch()Ljava/util/List;

    move-result-object v1

    .line 156
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_e

    const/4 v1, 0x0

    .line 170
    :goto_5
    iget-object v2, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->aNE:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_5

    .line 214
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    .line 171
    :cond_5
    iget-object v2, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->aNE:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/abd;

    .line 172
    new-instance v3, Ldef/bni;

    invoke-direct {v3}, Ldef/bni;-><init>()V

    .line 173
    iget-object v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcI:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    iget-object v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcE:Ldef/ahg;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v6}, Ldef/ahg;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_d

    .line 175
    invoke-virtual {v11}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v4

    .line 176
    new-array v6, v10, [B

    .line 179
    array-length v7, v4

    sub-int/2addr v7, v10

    if-lez v7, :cond_6

    array-length v7, v4

    sub-int/2addr v7, v10

    goto :goto_6

    :cond_6
    const/4 v7, 0x0

    .line 181
    :goto_6
    array-length v8, v4

    rsub-int/lit8 v8, v8, 0x8

    if-gez v8, :cond_7

    const/4 v8, 0x0

    goto :goto_7

    :cond_7
    array-length v8, v4

    rsub-int/lit8 v8, v8, 0x8

    .line 182
    :goto_7
    array-length v13, v4

    if-le v13, v10, :cond_8

    const/16 v13, 0x8

    goto :goto_8

    :cond_8
    array-length v13, v4

    .line 177
    :goto_8
    invoke-static {v4, v7, v6, v8, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 184
    iput-object v6, v3, Ldef/bni;->iv:[B

    .line 186
    invoke-interface {v2}, Ldef/abd;->asByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    .line 189
    iget-boolean v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcK:Z

    if-eqz v4, :cond_c

    if-eqz p7, :cond_9

    .line 191
    new-array v4, v12, [Ldef/bni$j;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    const-wide/16 v6, 0x0

    invoke-virtual {v3, v2, v6, v7}, Ldef/bni;->o(IJ)Ldef/bni$j;

    move-result-object v2

    aput-object v2, v4, v5

    iput-object v4, v3, Ldef/bni;->dzD:[Ldef/bni$j;

    goto :goto_b

    .line 193
    :cond_9
    new-instance v4, Ljava/util/ArrayList;

    const/4 v6, 0x5

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 194
    :goto_9
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    if-gtz v6, :cond_a

    .line 206
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Ldef/bni$j;

    invoke-interface {v4, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ldef/bni$j;

    iput-object v2, v3, Ldef/bni;->dzD:[Ldef/bni$j;

    goto :goto_b

    .line 195
    :cond_a
    invoke-static {v2, v14}, Ldef/sn;->b(Ljava/nio/ByteBuffer;I)J

    move-result-wide v6

    invoke-static {v6, v7}, Ldef/agv;->bA(J)I

    move-result v6

    add-int v7, v6, v14

    const/16 v8, 0x70

    if-lt v7, v8, :cond_b

    .line 199
    rem-int/lit8 v8, v7, 0x10

    add-int/lit8 v8, v8, 0x60

    goto :goto_a

    :cond_b
    move v8, v7

    :goto_a
    sub-int/2addr v7, v8

    int-to-long v12, v7

    .line 203
    invoke-virtual {v3, v8, v12, v13}, Ldef/bni;->o(IJ)Ldef/bni$j;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 204
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    add-int/2addr v7, v6

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v12, 0x1

    goto :goto_9

    .line 210
    :cond_c
    :goto_b
    invoke-virtual {v11, v9}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    move-object v11, v2

    :cond_d
    add-int/lit8 v1, v1, 0x1

    const/4 v12, 0x1

    goto/16 :goto_5

    .line 156
    :cond_e
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/sv;

    .line 157
    instance-of v2, v1, Ldef/bms;

    if-eqz v2, :cond_f

    .line 158
    move-object v2, v1

    check-cast v2, Ldef/bms;

    const/4 v12, 0x1

    .line 159
    iput-boolean v12, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcK:Z

    .line 160
    invoke-virtual {v2}, Ldef/bms;->Mn()I

    move-result v2

    add-int/2addr v2, v12

    move v14, v2

    goto :goto_c

    :cond_f
    const/4 v12, 0x1

    .line 162
    :goto_c
    instance-of v2, v1, Ldef/bmu;

    if-eqz v2, :cond_4

    .line 163
    check-cast v1, Ldef/bmu;

    .line 164
    iput-boolean v12, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcK:Z

    .line 165
    invoke-virtual {v1}, Ldef/bmu;->Mn()I

    move-result v1

    add-int/lit8 v14, v1, 0x1

    goto/16 :goto_4

    :cond_10
    const/4 v4, 0x0

    const/4 v8, 0x0

    .line 126
    :goto_d
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v5

    if-lt v4, v5, :cond_15

    if-eq v3, v8, :cond_14

    if-nez v8, :cond_11

    .line 135
    iget-object v3, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcE:Ldef/ahg;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljavax/crypto/SecretKey;

    invoke-virtual {v3, v4, v5}, Ldef/ahg;->a(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    :cond_11
    add-int/lit8 v3, v8, -0x1

    .line 137
    invoke-interface {v13, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/afj;

    invoke-virtual {v4}, Ldef/afj;->Nv()Ljava/util/UUID;

    move-result-object v4

    if-eqz v4, :cond_13

    .line 138
    invoke-interface {v13, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/afj;

    invoke-virtual {v4}, Ldef/afj;->Nv()Ljava/util/UUID;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljavax/crypto/SecretKey;

    if-eqz v4, :cond_12

    .line 142
    iget-object v3, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcE:Ldef/ahg;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5, v4}, Ldef/ahg;->a(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    .line 140
    :cond_12
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Key "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v13, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/afj;

    invoke-virtual {v3}, Ldef/afj;->Nv()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " was not supplied for decryption"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 144
    :cond_13
    iget-object v3, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcE:Ldef/ahg;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4, v6}, Ldef/ahg;->a(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_e
    move v3, v8

    :cond_14
    add-int/lit8 v15, v15, 0x1

    const/4 v5, 0x0

    goto/16 :goto_3

    .line 127
    :cond_15
    invoke-interface {v13, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/afk;

    .line 128
    invoke-virtual/range {p0 .. p0}, Lcom/googlecode/mp4parser/authoring/tracks/i;->JO()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [J

    move-object/from16 v16, v11

    int-to-long v10, v15

    .line 129
    invoke-static {v5, v10, v11}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result v5

    if-ltz v5, :cond_16

    add-int/lit8 v5, v4, 0x1

    move v8, v5

    :cond_16
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v11, v16

    const/4 v6, 0x0

    const/16 v10, 0x8

    goto/16 :goto_d

    .line 84
    :cond_17
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 85
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    instance-of v6, v6, Ldef/afj;

    if-nez v6, :cond_18

    .line 86
    iget-object v6, v0, Lcom/googlecode/mp4parser/authoring/tracks/i;->baC:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldef/afk;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [J

    invoke-interface {v6, v9, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_18
    const/4 v5, 0x0

    const/4 v6, 0x0

    goto/16 :goto_0
.end method

.method public constructor <init>(Ldef/abf;Ljava/util/UUID;Ljavax/crypto/SecretKey;Z)V
    .locals 7

    .line 52
    invoke-static {p2, p3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    const-string v5, "cenc"

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v6, p4

    .line 54
    invoke-direct/range {v0 .. v6}, Lcom/googlecode/mp4parser/authoring/tracks/i;-><init>(Ldef/abf;Ljava/util/UUID;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public declared-synchronized Dk()Ldef/uk;
    .locals 6

    monitor-enter p0

    .line 230
    :try_start_0
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcu:Ldef/uk;

    if-nez v0, :cond_5

    .line 231
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 233
    :try_start_1
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    invoke-interface {v1}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object v1

    invoke-static {v0}, Ljava/nio/channels/Channels;->newChannel(Ljava/io/OutputStream;)Ljava/nio/channels/WritableByteChannel;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldef/uk;->a(Ljava/nio/channels/WritableByteChannel;)V

    .line 234
    new-instance v1, Ldef/sl;

    new-instance v2, Ldef/aat;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-direct {v2, v0}, Ldef/aat;-><init>([B)V

    invoke-direct {v1, v2}, Ldef/sl;-><init>(Ldef/aap;)V

    invoke-virtual {v1}, Ldef/sl;->Ch()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/uk;

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcu:Ldef/uk;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 240
    :try_start_2
    new-instance v0, Ldef/ud;

    invoke-direct {v0}, Ldef/ud;-><init>()V

    .line 241
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcu:Ldef/uk;

    invoke-virtual {v2}, Ldef/uk;->Dh()Ldef/we;

    move-result-object v2

    invoke-virtual {v2}, Ldef/we;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldef/ud;->bu(Ljava/lang/String;)V

    .line 243
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcu:Ldef/uk;

    invoke-virtual {v2}, Ldef/uk;->Dh()Ldef/we;

    move-result-object v2

    instance-of v2, v2, Ldef/wg;

    if-eqz v2, :cond_0

    .line 244
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcu:Ldef/uk;

    invoke-virtual {v2}, Ldef/uk;->Dh()Ldef/we;

    move-result-object v2

    check-cast v2, Ldef/wg;

    const-string v3, "enca"

    invoke-virtual {v2, v3}, Ldef/wg;->setType(Ljava/lang/String;)V

    goto :goto_0

    .line 245
    :cond_0
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcu:Ldef/uk;

    invoke-virtual {v2}, Ldef/uk;->Dh()Ldef/we;

    move-result-object v2

    instance-of v2, v2, Ldef/wl;

    if-eqz v2, :cond_4

    .line 246
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcu:Ldef/uk;

    invoke-virtual {v2}, Ldef/uk;->Dh()Ldef/we;

    move-result-object v2

    check-cast v2, Ldef/wl;

    const-string v3, "encv"

    invoke-virtual {v2, v3}, Ldef/wl;->setType(Ljava/lang/String;)V

    .line 250
    :goto_0
    new-instance v2, Ldef/ug;

    invoke-direct {v2}, Ldef/ug;-><init>()V

    .line 251
    invoke-virtual {v2, v0}, Ldef/ug;->b(Ldef/sv;)V

    .line 253
    new-instance v0, Ldef/up;

    invoke-direct {v0}, Ldef/up;-><init>()V

    .line 254
    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcF:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ldef/up;->bz(Ljava/lang/String;)V

    const/high16 v3, 0x10000

    .line 255
    invoke-virtual {v0, v3}, Ldef/up;->dF(I)V

    .line 256
    invoke-virtual {v2, v0}, Ldef/ug;->b(Ldef/sv;)V

    .line 258
    new-instance v0, Ldef/uo;

    invoke-direct {v0}, Ldef/uo;-><init>()V

    .line 259
    new-instance v3, Ldef/bnk;

    invoke-direct {v3}, Ldef/bnk;-><init>()V

    .line 260
    iget-object v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->baE:Ljava/util/UUID;

    if-nez v4, :cond_1

    const/4 v4, 0x0

    goto :goto_1

    :cond_1
    const/16 v4, 0x8

    :goto_1
    invoke-virtual {v3, v4}, Ldef/bnk;->fH(I)V

    .line 261
    iget-object v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->baE:Ljava/util/UUID;

    if-nez v4, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x1

    :goto_2
    invoke-virtual {v3, v1}, Ldef/bnk;->fG(I)V

    .line 262
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->baE:Ljava/util/UUID;

    if-nez v1, :cond_3

    new-instance v1, Ljava/util/UUID;

    const-wide/16 v4, 0x0

    invoke-direct {v1, v4, v5, v4, v5}, Ljava/util/UUID;-><init>(JJ)V

    goto :goto_3

    :cond_3
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->baE:Ljava/util/UUID;

    :goto_3
    invoke-virtual {v3, v1}, Ldef/bnk;->a(Ljava/util/UUID;)V

    .line 263
    invoke-virtual {v0, v3}, Ldef/uo;->b(Ldef/sv;)V

    .line 265
    invoke-virtual {v2, v0}, Ldef/ug;->b(Ldef/sv;)V

    .line 266
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcu:Ldef/uk;

    invoke-virtual {v0}, Ldef/uk;->Dh()Ldef/we;

    move-result-object v0

    invoke-virtual {v0, v2}, Ldef/we;->b(Ldef/sv;)V

    goto :goto_4

    .line 248
    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "I don\'t know how to cenc "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcu:Ldef/uk;

    invoke-virtual {v2}, Ldef/uk;->Dh()Ldef/we;

    move-result-object v2

    invoke-virtual {v2}, Ldef/we;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 236
    :catch_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Dumping stsd to memory failed"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 268
    :cond_5
    :goto_4
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcu:Ldef/uk;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 229
    monitor-exit p0

    throw v0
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

    .line 281
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JJ()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JK()[J
    .locals 1

    .line 285
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JK()[J

    move-result-object v0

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

    .line 289
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JM()Ldef/us;
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JM()Ldef/us;

    move-result-object v0

    return-object v0
.end method

.method public JN()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/aba;",
            ">;"
        }
    .end annotation

    .line 317
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JO()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ldef/afk;",
            "[J>;"
        }
    .end annotation

    .line 321
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->baC:Ljava/util/Map;

    return-object v0
.end method

.method public JP()Ljava/util/UUID;
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->baE:Ljava/util/UUID;

    return-object v0
.end method

.method public JQ()Z
    .locals 1

    .line 222
    iget-boolean v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcK:Z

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

    .line 226
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcI:Ljava/util/List;

    return-object v0
.end method

.method public JY()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    .line 301
    new-instance v0, Ldef/aek;

    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcE:Ldef/ahg;

    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    invoke-interface {v2}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcI:Ljava/util/List;

    iget-object v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcF:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, v4}, Ldef/aek;-><init>(Ldef/ahg;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    return-object v0
.end method

.method public JZ()[J
    .locals 1

    .line 273
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JZ()[J

    move-result-object v0

    return-object v0
.end method

.method public Ka()Ldef/abg;
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    return-object v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 309
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->close()V

    return-void
.end method

.method public getDuration()J
    .locals 2

    .line 277
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->getDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    .line 297
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 313
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enc("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/i;->bcG:Ldef/abf;

    invoke-interface {v1}, Ldef/abf;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
