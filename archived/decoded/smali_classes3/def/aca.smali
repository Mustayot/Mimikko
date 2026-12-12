.class public Ldef/aca;
.super Ldef/aay;
.source "OneJpegPerIframe.java"


# instance fields
.field baR:[J

.field baT:Ldef/abg;

.field bcU:[J

.field bcu:Ldef/uk;

.field bhe:[Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/lang/String;[Ljava/io/File;Ldef/abf;)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 40
    invoke-direct/range {p0 .. p1}, Ldef/aay;-><init>(Ljava/lang/String;)V

    .line 33
    new-instance v2, Ldef/abg;

    invoke-direct {v2}, Ldef/abg;-><init>()V

    iput-object v2, v0, Ldef/aca;->baT:Ldef/abg;

    .line 41
    iput-object v1, v0, Ldef/aca;->bhe:[Ljava/io/File;

    .line 42
    invoke-interface/range {p3 .. p3}, Ldef/abf;->JK()[J

    move-result-object v2

    array-length v2, v2

    array-length v3, v1

    if-ne v2, v3, :cond_d

    const/4 v2, 0x0

    .line 45
    aget-object v3, v1, v2

    invoke-static {v3}, Ljavax/imageio/ImageIO;->read(Ljava/io/File;)Ljava/awt/image/BufferedImage;

    move-result-object v3

    .line 46
    iget-object v4, v0, Ldef/aca;->baT:Ldef/abg;

    invoke-virtual {v3}, Ljava/awt/image/BufferedImage;->getWidth()I

    move-result v5

    int-to-double v5, v5

    invoke-virtual {v4, v5, v6}, Ldef/abg;->l(D)V

    .line 47
    iget-object v4, v0, Ldef/aca;->baT:Ldef/abg;

    invoke-virtual {v3}, Ljava/awt/image/BufferedImage;->getHeight()I

    move-result v3

    int-to-double v5, v3

    invoke-virtual {v4, v5, v6}, Ldef/abg;->m(D)V

    .line 48
    iget-object v3, v0, Ldef/aca;->baT:Ldef/abg;

    invoke-interface/range {p3 .. p3}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v4

    invoke-virtual {v4}, Ldef/abg;->CE()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ldef/abg;->ai(J)V

    .line 52
    invoke-interface/range {p3 .. p3}, Ldef/abf;->JZ()[J

    move-result-object v3

    .line 53
    invoke-interface/range {p3 .. p3}, Ldef/abf;->JK()[J

    move-result-object v4

    .line 56
    array-length v5, v4

    new-array v5, v5, [J

    iput-object v5, v0, Ldef/aca;->bcU:[J

    const-wide/16 v5, 0x0

    const/4 v7, 0x1

    move-wide v9, v5

    const/4 v8, 0x1

    const/4 v11, 0x1

    .line 58
    :goto_0
    array-length v12, v3

    if-lt v8, v12, :cond_b

    .line 66
    iget-object v3, v0, Ldef/aca;->bcU:[J

    iget-object v4, v0, Ldef/aca;->bcU:[J

    array-length v4, v4

    sub-int/2addr v4, v7

    aput-wide v9, v3, v4

    .line 68
    new-instance v3, Ldef/uk;

    invoke-direct {v3}, Ldef/uk;-><init>()V

    iput-object v3, v0, Ldef/aca;->bcu:Ldef/uk;

    .line 69
    new-instance v3, Ldef/wl;

    const-string v4, "mp4v"

    invoke-direct {v3, v4}, Ldef/wl;-><init>(Ljava/lang/String;)V

    .line 70
    iget-object v4, v0, Ldef/aca;->bcu:Ldef/uk;

    invoke-virtual {v4, v3}, Ldef/uk;->b(Ldef/sv;)V

    .line 71
    new-instance v4, Ldef/aer;

    invoke-direct {v4}, Ldef/aer;-><init>()V

    const-string v8, "038080801B000100048080800D6C11000000000A1CB4000A1CB4068080800102"

    .line 72
    invoke-static {v8}, Ldef/sk;->bj(Ljava/lang/String;)[B

    move-result-object v8

    invoke-static {v8}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v4, v8}, Ldef/aer;->C(Ljava/nio/ByteBuffer;)V

    const/4 v8, -0x1

    const-string v9, "038080801B000100048080800D6C11000000000A1CB4000A1CB4068080800102"

    .line 73
    invoke-static {v9}, Ldef/sk;->bj(Ljava/lang/String;)[B

    move-result-object v9

    invoke-static {v9}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-static {v8, v9}, Ldef/aff;->f(ILjava/nio/ByteBuffer;)Ldef/aeu;

    move-result-object v8

    check-cast v8, Ldef/afa;

    invoke-virtual {v4, v8}, Ldef/aer;->a(Ldef/afa;)V

    .line 74
    invoke-virtual {v3, v4}, Ldef/wl;->b(Ldef/sv;)V

    .line 75
    array-length v1, v1

    new-array v1, v1, [J

    iput-object v1, v0, Ldef/aca;->baR:[J

    const/4 v1, 0x0

    .line 76
    :goto_1
    iget-object v3, v0, Ldef/aca;->baR:[J

    array-length v3, v3

    if-lt v1, v3, :cond_a

    .line 84
    invoke-interface/range {p3 .. p3}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-wide/16 v8, 0x0

    move-wide v10, v8

    const/4 v1, 0x1

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_4

    .line 99
    invoke-interface/range {p3 .. p3}, Ldef/abf;->JJ()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-interface/range {p3 .. p3}, Ldef/abf;->JJ()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 101
    invoke-interface/range {p3 .. p3}, Ldef/abf;->JJ()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Ldef/ta;->E(Ljava/util/List;)[I

    move-result-object v1

    const/16 v3, 0x32

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->copyOfRange([III)[I

    move-result-object v1

    const/4 v3, 0x0

    .line 102
    :goto_3
    array-length v4, v1

    if-lt v3, v4, :cond_0

    .line 106
    invoke-static {v1}, Ljava/util/Arrays;->sort([I)V

    .line 107
    aget v1, v1, v2

    int-to-double v1, v1

    invoke-interface/range {p3 .. p3}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->CE()J

    move-result-wide v3

    long-to-double v3, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    add-double/2addr v10, v1

    goto :goto_4

    .line 103
    :cond_0
    aget v4, v1, v3

    int-to-long v12, v4

    add-long/2addr v12, v5

    long-to-int v4, v12

    aput v4, v1, v3

    .line 104
    invoke-interface/range {p3 .. p3}, Ldef/abf;->JZ()[J

    move-result-object v4

    aget-wide v12, v4, v3

    add-long/2addr v5, v12

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_1
    :goto_4
    cmpg-double v1, v10, v8

    if-gez v1, :cond_2

    .line 112
    invoke-virtual/range {p0 .. p0}, Ldef/aca;->JN()Ljava/util/List;

    move-result-object v1

    new-instance v2, Ldef/aba;

    neg-double v3, v10

    invoke-virtual/range {p0 .. p0}, Ldef/aca;->Ka()Ldef/abg;

    move-result-object v5

    invoke-virtual {v5}, Ldef/abg;->CE()J

    move-result-wide v5

    long-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    double-to-long v13, v3

    invoke-virtual/range {p0 .. p0}, Ldef/aca;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->CE()J

    move-result-wide v15

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {p0 .. p0}, Ldef/aca;->getDuration()J

    move-result-wide v3

    long-to-double v3, v3

    invoke-virtual/range {p0 .. p0}, Ldef/aca;->Ka()Ldef/abg;

    move-result-object v5

    invoke-virtual {v5}, Ldef/abg;->CE()J

    move-result-wide v5

    long-to-double v5, v5

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double v19, v3, v5

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Ldef/aba;-><init>(JJDD)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_2
    cmpl-double v1, v10, v8

    if-lez v1, :cond_3

    .line 114
    invoke-virtual/range {p0 .. p0}, Ldef/aca;->JN()Ljava/util/List;

    move-result-object v1

    new-instance v2, Ldef/aba;

    const-wide/16 v13, -0x1

    invoke-virtual/range {p0 .. p0}, Ldef/aca;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->CE()J

    move-result-wide v15

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    move-object v12, v2

    move-wide/from16 v19, v10

    invoke-direct/range {v12 .. v20}, Ldef/aba;-><init>(JJDD)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    invoke-virtual/range {p0 .. p0}, Ldef/aca;->JN()Ljava/util/List;

    move-result-object v1

    new-instance v11, Ldef/aba;

    const-wide/16 v3, 0x0

    invoke-virtual/range {p0 .. p0}, Ldef/aca;->Ka()Ldef/abg;

    move-result-object v2

    invoke-virtual {v2}, Ldef/abg;->CE()J

    move-result-wide v5

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {p0 .. p0}, Ldef/aca;->getDuration()J

    move-result-wide v9

    long-to-double v9, v9

    invoke-virtual/range {p0 .. p0}, Ldef/aca;->Ka()Ldef/abg;

    move-result-object v2

    invoke-virtual {v2}, Ldef/abg;->CE()J

    move-result-wide v12

    long-to-double v12, v12

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v9, v12

    move-object v2, v11

    invoke-direct/range {v2 .. v10}, Ldef/aba;-><init>(JJDD)V

    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_5
    return-void

    .line 84
    :cond_4
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/aba;

    .line 85
    invoke-virtual {v4}, Ldef/aba;->Ck()J

    move-result-wide v12

    const-wide/16 v14, -0x1

    cmp-long v16, v12, v14

    if-nez v16, :cond_6

    if-eqz v7, :cond_5

    goto :goto_6

    .line 86
    :cond_5
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Cannot accept edit list for processing (1)"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 88
    :cond_6
    :goto_6
    invoke-virtual {v4}, Ldef/aba;->Ck()J

    move-result-wide v12

    cmp-long v16, v12, v5

    if-ltz v16, :cond_8

    if-eqz v1, :cond_7

    goto :goto_7

    .line 89
    :cond_7
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Cannot accept edit list for processing (2)"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 91
    :cond_8
    :goto_7
    invoke-virtual {v4}, Ldef/aba;->Ck()J

    move-result-wide v12

    cmp-long v16, v12, v14

    if-nez v16, :cond_9

    .line 92
    invoke-virtual {v4}, Ldef/aba;->JW()D

    move-result-wide v12

    add-double/2addr v10, v12

    goto/16 :goto_2

    .line 94
    :cond_9
    invoke-virtual {v4}, Ldef/aba;->Ck()J

    move-result-wide v12

    long-to-double v12, v12

    invoke-virtual {v4}, Ldef/aba;->JV()J

    move-result-wide v14

    long-to-double v14, v14

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v12, v14

    sub-double/2addr v10, v12

    const/4 v1, 0x0

    const/4 v7, 0x0

    goto/16 :goto_2

    .line 77
    :cond_a
    iget-object v3, v0, Ldef/aca;->baR:[J

    add-int/lit8 v4, v1, 0x1

    int-to-long v8, v4

    aput-wide v8, v3, v1

    move v1, v4

    goto/16 :goto_1

    .line 59
    :cond_b
    array-length v12, v4

    if-ge v11, v12, :cond_c

    int-to-long v12, v8

    aget-wide v14, v4, v11

    cmp-long v16, v12, v14

    if-nez v16, :cond_c

    .line 60
    iget-object v12, v0, Ldef/aca;->bcU:[J

    add-int/lit8 v13, v11, -0x1

    aput-wide v9, v12, v13

    add-int/lit8 v11, v11, 0x1

    move-wide v9, v5

    .line 64
    :cond_c
    aget-wide v12, v3, v8

    add-long/2addr v9, v12

    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 43
    :cond_d
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Number of sync samples doesn\'t match the number of stills ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface/range {p3 .. p3}, Ldef/abf;->JK()[J

    move-result-object v4

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " vs. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 121
    iget-object v0, p0, Ldef/aca;->bcu:Ldef/uk;

    return-object v0
.end method

.method public JK()[J
    .locals 1

    .line 138
    iget-object v0, p0, Ldef/aca;->baR:[J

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

    .line 143
    new-instance v0, Ldef/aca$1;

    invoke-direct {v0, p0}, Ldef/aca$1;-><init>(Ldef/aca;)V

    return-object v0
.end method

.method public JZ()[J
    .locals 1

    .line 125
    iget-object v0, p0, Ldef/aca;->bcU:[J

    return-object v0
.end method

.method public Ka()Ldef/abg;
    .locals 1

    .line 129
    iget-object v0, p0, Ldef/aca;->baT:Ldef/abg;

    return-object v0
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    const-string v0, "vide"

    return-object v0
.end method
