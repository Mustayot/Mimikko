.class public Ldef/abr;
.super Ljava/util/AbstractList;
.source "DefaultMp4SampleList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ldef/abd;",
        ">;"
    }
.end annotation


# static fields
.field private static final bbt:J = 0x10000000L


# instance fields
.field aKw:[J

.field baM:Ldef/ux;

.field bbA:I

.field bbu:Ldef/tb;

.field bbv:[[Ljava/nio/ByteBuffer;

.field bbw:[I

.field bbx:[J

.field bby:[[J

.field bbz:Ldef/ul;


# direct methods
.method public constructor <init>(JLdef/tb;)V
    .locals 19

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p3

    .line 31
    invoke-direct/range {p0 .. p0}, Ljava/util/AbstractList;-><init>()V

    const/4 v4, 0x0

    .line 21
    iput-object v4, v0, Ldef/abr;->baM:Ldef/ux;

    .line 22
    iput-object v4, v0, Ldef/abr;->bbv:[[Ljava/nio/ByteBuffer;

    const/4 v4, 0x0

    .line 28
    iput v4, v0, Ldef/abr;->bbA:I

    .line 32
    iput-object v3, v0, Ldef/abr;->bbu:Ldef/tb;

    .line 33
    const-class v5, Ldef/tz;

    invoke-interface {v3, v5}, Ldef/tb;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/tz;

    .line 34
    const-class v5, Ldef/ux;

    invoke-virtual {v3, v5}, Ldef/tz;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v3

    .line 36
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_a

    .line 41
    iget-object v3, v0, Ldef/abr;->baM:Ldef/ux;

    if-eqz v3, :cond_9

    .line 44
    iget-object v1, v0, Ldef/abr;->baM:Ldef/ux;

    invoke-virtual {v1}, Ldef/ux;->CF()Ldef/um;

    move-result-object v1

    invoke-virtual {v1}, Ldef/um;->Dn()Ldef/sx;

    move-result-object v1

    invoke-virtual {v1}, Ldef/sx;->BX()[J

    move-result-object v1

    iput-object v1, v0, Ldef/abr;->aKw:[J

    .line 45
    iget-object v1, v0, Ldef/abr;->aKw:[J

    array-length v1, v1

    new-array v1, v1, [J

    iput-object v1, v0, Ldef/abr;->bbx:[J

    .line 47
    iget-object v1, v0, Ldef/abr;->aKw:[J

    array-length v1, v1

    new-array v1, v1, [[Ljava/nio/ByteBuffer;

    iput-object v1, v0, Ldef/abr;->bbv:[[Ljava/nio/ByteBuffer;

    .line 48
    iget-object v1, v0, Ldef/abr;->aKw:[J

    array-length v1, v1

    new-array v1, v1, [[J

    iput-object v1, v0, Ldef/abr;->bby:[[J

    .line 49
    iget-object v1, v0, Ldef/abr;->baM:Ldef/ux;

    invoke-virtual {v1}, Ldef/ux;->CF()Ldef/um;

    move-result-object v1

    invoke-virtual {v1}, Ldef/um;->Dl()Ldef/ul;

    move-result-object v1

    iput-object v1, v0, Ldef/abr;->bbz:Ldef/ul;

    .line 50
    iget-object v1, v0, Ldef/abr;->baM:Ldef/ux;

    invoke-virtual {v1}, Ldef/ux;->CF()Ldef/um;

    move-result-object v1

    invoke-virtual {v1}, Ldef/um;->Dm()Ldef/un;

    move-result-object v1

    invoke-virtual {v1}, Ldef/un;->Cg()Ljava/util/List;

    move-result-object v1

    .line 51
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Ldef/un$a;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, [Ldef/un$a;

    .line 55
    aget-object v1, v3, v4

    .line 59
    invoke-virtual {v1}, Ldef/un$a;->Ds()J

    move-result-wide v5

    .line 60
    invoke-virtual {v1}, Ldef/un$a;->Dt()J

    move-result-wide v1

    invoke-static {v1, v2}, Ldef/agv;->bA(J)I

    move-result v1

    .line 63
    invoke-virtual/range {p0 .. p0}, Ldef/abr;->size()I

    move-result v7

    const/4 v8, 0x1

    move v2, v1

    const/4 v1, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x1

    :cond_1
    add-int/2addr v1, v8

    int-to-long v12, v1

    const/16 v16, -0x1

    cmp-long v17, v12, v5

    if-nez v17, :cond_3

    .line 71
    array-length v5, v3

    if-le v5, v9, :cond_2

    add-int/lit8 v5, v9, 0x1

    .line 72
    aget-object v6, v3, v9

    .line 73
    invoke-virtual {v6}, Ldef/un$a;->Dt()J

    move-result-wide v9

    invoke-static {v9, v10}, Ldef/agv;->bA(J)I

    move-result v9

    .line 74
    invoke-virtual {v6}, Ldef/un$a;->Ds()J

    move-result-wide v12

    move v10, v2

    move v2, v9

    move v9, v5

    move-wide v5, v12

    goto :goto_1

    :cond_2
    move v10, v2

    const/4 v2, -0x1

    const-wide v5, 0x7fffffffffffffffL

    .line 80
    :cond_3
    :goto_1
    iget-object v12, v0, Ldef/abr;->bby:[[J

    add-int/lit8 v13, v1, -0x1

    new-array v14, v10, [J

    aput-object v14, v12, v13

    add-int/2addr v11, v10

    if-le v11, v7, :cond_1

    add-int/2addr v1, v8

    .line 83
    new-array v1, v1, [I

    iput-object v1, v0, Ldef/abr;->bbw:[I

    .line 86
    aget-object v1, v3, v4

    .line 90
    invoke-virtual {v1}, Ldef/un$a;->Ds()J

    move-result-wide v5

    .line 91
    invoke-virtual {v1}, Ldef/un$a;->Dt()J

    move-result-wide v1

    invoke-static {v1, v2}, Ldef/agv;->bA(J)I

    move-result v1

    move-wide v14, v5

    const/4 v2, 0x1

    const/4 v6, 0x1

    const/4 v9, 0x0

    move v5, v1

    const/4 v1, 0x0

    .line 95
    :goto_2
    iget-object v10, v0, Ldef/abr;->bbw:[I

    add-int/lit8 v11, v1, 0x1

    aput v2, v10, v1

    int-to-long v12, v11

    cmp-long v1, v12, v14

    if-nez v1, :cond_5

    .line 98
    array-length v1, v3

    if-le v1, v6, :cond_4

    add-int/lit8 v1, v6, 0x1

    .line 99
    aget-object v6, v3, v6

    .line 100
    invoke-virtual {v6}, Ldef/un$a;->Dt()J

    move-result-wide v9

    invoke-static {v9, v10}, Ldef/agv;->bA(J)I

    move-result v9

    .line 101
    invoke-virtual {v6}, Ldef/un$a;->Ds()J

    move-result-wide v14

    move v6, v1

    move/from16 v18, v9

    move v9, v5

    move/from16 v5, v18

    goto :goto_3

    :cond_4
    move v9, v5

    const/4 v5, -0x1

    const-wide v14, 0x7fffffffffffffffL

    :cond_5
    :goto_3
    add-int/2addr v2, v9

    if-le v2, v7, :cond_8

    .line 109
    iget-object v1, v0, Ldef/abr;->bbw:[I

    const v2, 0x7fffffff

    aput v2, v1, v11

    const-wide/16 v1, 0x0

    move-wide v5, v1

    const/4 v10, 0x1

    :goto_4
    int-to-long v7, v10

    .line 113
    iget-object v3, v0, Ldef/abr;->bbz:Ldef/ul;

    invoke-virtual {v3}, Ldef/ul;->Di()J

    move-result-wide v11

    cmp-long v3, v7, v11

    if-lez v3, :cond_6

    return-void

    .line 114
    :cond_6
    :goto_5
    iget-object v3, v0, Ldef/abr;->bbw:[I

    aget v3, v3, v4

    if-eq v10, v3, :cond_7

    .line 119
    iget-object v3, v0, Ldef/abr;->bbx:[J

    add-int/lit8 v7, v4, -0x1

    aget-wide v8, v3, v7

    iget-object v11, v0, Ldef/abr;->bbz:Ldef/ul;

    add-int/lit8 v12, v10, -0x1

    invoke-virtual {v11, v12}, Ldef/ul;->dD(I)J

    move-result-wide v13

    add-long/2addr v8, v13

    aput-wide v8, v3, v7

    .line 120
    iget-object v3, v0, Ldef/abr;->bby:[[J

    aget-object v3, v3, v7

    .line 121
    iget-object v8, v0, Ldef/abr;->bbw:[I

    aget v7, v8, v7

    sub-int v7, v10, v7

    .line 122
    aput-wide v5, v3, v7

    .line 123
    iget-object v3, v0, Ldef/abr;->bbz:Ldef/ul;

    invoke-virtual {v3, v12}, Ldef/ul;->dD(I)J

    move-result-wide v7

    add-long/2addr v5, v7

    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    :cond_7
    add-int/lit8 v4, v4, 0x1

    move-wide v5, v1

    goto :goto_5

    :cond_8
    move v1, v11

    goto :goto_2

    .line 42
    :cond_9
    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "This MP4 does not contain track "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 36
    :cond_a
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/ux;

    .line 37
    invoke-virtual {v5}, Ldef/ux;->DI()Ldef/uy;

    move-result-object v6

    invoke-virtual {v6}, Ldef/uy;->DK()J

    move-result-wide v6

    cmp-long v8, v6, v1

    if-nez v8, :cond_0

    .line 38
    iput-object v5, v0, Ldef/abr;->baM:Ldef/ux;

    goto/16 :goto_0
.end method


# virtual methods
.method public eg(I)Ldef/abd;
    .locals 22

    move-object/from16 v8, p0

    move/from16 v0, p1

    int-to-long v1, v0

    .line 156
    iget-object v3, v8, Ldef/abr;->bbz:Ldef/ul;

    invoke-virtual {v3}, Ldef/ul;->Di()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-gez v5, :cond_5

    .line 160
    invoke-virtual/range {p0 .. p1}, Ldef/abr;->fx(I)I

    move-result v1

    .line 161
    iget-object v2, v8, Ldef/abr;->bbw:[I

    aget v2, v2, v1

    add-int/lit8 v2, v2, -0x1

    .line 162
    iget-object v3, v8, Ldef/abr;->aKw:[J

    int-to-long v4, v1

    invoke-static {v4, v5}, Ldef/agv;->bA(J)I

    move-result v1

    aget-wide v6, v3, v1

    sub-int v1, v0, v2

    .line 164
    iget-object v3, v8, Ldef/abr;->bby:[[J

    invoke-static {v4, v5}, Ldef/agv;->bA(J)I

    move-result v9

    aget-object v3, v3, v9

    .line 165
    aget-wide v9, v3, v1

    .line 168
    iget-object v1, v8, Ldef/abr;->bbv:[[Ljava/nio/ByteBuffer;

    invoke-static {v4, v5}, Ldef/agv;->bA(J)I

    move-result v11

    aget-object v1, v1, v11

    if-nez v1, :cond_2

    .line 170
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v12, 0x0

    move-wide v13, v12

    const/4 v12, 0x0

    .line 173
    :goto_0
    :try_start_0
    array-length v15, v3

    if-lt v12, v15, :cond_0

    .line 181
    iget-object v12, v8, Ldef/abr;->bbu:Ldef/tb;

    const/4 v15, 0x0

    add-long/2addr v6, v13

    neg-long v13, v13

    .line 183
    array-length v15, v3

    add-int/lit8 v15, v15, -0x1

    aget-wide v15, v3, v15

    const/16 v17, 0x0

    add-long/2addr v13, v15

    iget-object v15, v8, Ldef/abr;->bbz:Ldef/ul;

    array-length v3, v3

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v15, v2}, Ldef/ul;->dD(I)J

    move-result-wide v2

    const/4 v15, 0x0

    add-long/2addr v13, v2

    .line 181
    invoke-interface {v12, v6, v7, v13, v14}, Ldef/tb;->k(JJ)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Ljava/nio/ByteBuffer;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/nio/ByteBuffer;

    .line 185
    iget-object v2, v8, Ldef/abr;->bbv:[[Ljava/nio/ByteBuffer;

    invoke-static {v4, v5}, Ldef/agv;->bA(J)I

    move-result v3

    aput-object v1, v2, v3

    goto :goto_2

    .line 174
    :cond_0
    aget-wide v15, v3, v12

    iget-object v11, v8, Ldef/abr;->bbz:Ldef/ul;

    move-wide/from16 v18, v4

    add-int v4, v12, v2

    invoke-virtual {v11, v4}, Ldef/ul;->dD(I)J

    move-result-wide v4

    const/4 v11, 0x0

    add-long/2addr v15, v4

    sub-long/2addr v15, v13

    const-wide/32 v4, 0x10000000

    cmp-long v11, v15, v4

    if-lez v11, :cond_1

    .line 175
    iget-object v4, v8, Ldef/abr;->bbu:Ldef/tb;

    const/4 v5, 0x0

    move-wide/from16 v20, v9

    add-long v9, v6, v13

    .line 177
    aget-wide v15, v3, v12

    const/4 v5, 0x0

    sub-long v13, v15, v13

    .line 175
    invoke-interface {v4, v9, v10, v13, v14}, Ldef/tb;->k(JJ)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    aget-wide v4, v3, v12
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-wide v13, v4

    goto :goto_1

    :cond_1
    move-wide/from16 v20, v9

    :goto_1
    add-int/lit8 v12, v12, 0x1

    move-wide/from16 v4, v18

    move-wide/from16 v9, v20

    goto :goto_0

    :catch_0
    move-exception v0

    .line 187
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_2
    move-wide/from16 v20, v9

    const/4 v2, 0x0

    .line 193
    array-length v3, v1

    move-wide/from16 v6, v20

    const/4 v4, 0x0

    :goto_3
    if-lt v4, v3, :cond_3

    move-object v5, v2

    goto :goto_4

    :cond_3
    aget-object v5, v1, v4

    .line 194
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->limit()I

    move-result v9

    int-to-long v9, v9

    cmp-long v11, v6, v9

    if-gez v11, :cond_4

    .line 202
    :goto_4
    iget-object v1, v8, Ldef/abr;->bbz:Ldef/ul;

    invoke-virtual {v1, v0}, Ldef/ul;->dD(I)J

    move-result-wide v3

    .line 205
    new-instance v0, Ldef/abr$1;

    move-object v1, v0

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v7}, Ldef/abr$1;-><init>(Ldef/abr;JLjava/nio/ByteBuffer;J)V

    return-object v0

    .line 198
    :cond_4
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->limit()I

    move-result v5

    int-to-long v9, v5

    sub-long/2addr v6, v9

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 157
    :cond_5
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method declared-synchronized fx(I)I
    .locals 2

    monitor-enter p0

    add-int/lit8 p1, p1, 0x1

    .line 131
    :try_start_0
    iget-object v0, p0, Ldef/abr;->bbw:[I

    iget v1, p0, Ldef/abr;->bbA:I

    aget v0, v0, v1

    if-lt p1, v0, :cond_0

    iget-object v0, p0, Ldef/abr;->bbw:[I

    iget v1, p0, Ldef/abr;->bbA:I

    add-int/lit8 v1, v1, 0x1

    aget v0, v0, v1

    if-ge p1, v0, :cond_0

    .line 132
    iget p1, p0, Ldef/abr;->bbA:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    .line 133
    :cond_0
    :try_start_1
    iget-object v0, p0, Ldef/abr;->bbw:[I

    iget v1, p0, Ldef/abr;->bbA:I

    aget v0, v0, v1

    if-ge p1, v0, :cond_2

    const/4 v0, 0x0

    .line 136
    iput v0, p0, Ldef/abr;->bbA:I

    .line 138
    :goto_0
    iget-object v0, p0, Ldef/abr;->bbw:[I

    iget v1, p0, Ldef/abr;->bbA:I

    add-int/lit8 v1, v1, 0x1

    aget v0, v0, v1

    if-le v0, p1, :cond_1

    .line 141
    iget p1, p0, Ldef/abr;->bbA:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    .line 139
    :cond_1
    :try_start_2
    iget v0, p0, Ldef/abr;->bbA:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/abr;->bbA:I

    goto :goto_0

    .line 144
    :cond_2
    iget v0, p0, Ldef/abr;->bbA:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/abr;->bbA:I

    .line 146
    :goto_1
    iget-object v0, p0, Ldef/abr;->bbw:[I

    iget v1, p0, Ldef/abr;->bbA:I

    add-int/lit8 v1, v1, 0x1

    aget v0, v0, v1

    if-le v0, p1, :cond_3

    .line 149
    iget p1, p0, Ldef/abr;->bbA:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return p1

    .line 147
    :cond_3
    :try_start_3
    iget v0, p0, Ldef/abr;->bbA:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/abr;->bbA:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 128
    monitor-exit p0

    throw p1
.end method

.method public synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Ldef/abr;->eg(I)Ldef/abd;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .locals 2

    .line 228
    iget-object v0, p0, Ldef/abr;->baM:Ldef/ux;

    invoke-virtual {v0}, Ldef/ux;->CF()Ldef/um;

    move-result-object v0

    invoke-virtual {v0}, Ldef/um;->Dl()Ldef/ul;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ul;->Di()J

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/agv;->bA(J)I

    move-result v0

    return v0
.end method
