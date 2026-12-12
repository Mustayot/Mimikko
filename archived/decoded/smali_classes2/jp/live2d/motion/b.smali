.class public Ljp/live2d/motion/b;
.super Ljp/live2d/motion/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/live2d/motion/b$b;,
        Ljp/live2d/motion/b$a;
    }
.end annotation


# static fields
.field static transient dMI:Ljp/live2d/motion/b$b; = null

.field static final e:Ljava/lang/String; = "VISIBLE:"

.field static final f:Ljava/lang/String; = "LAYOUT:"

.field static o:I = 0x0

.field static final q:I = 0x1


# instance fields
.field dMH:F

.field g:Ljava/util/ArrayList;

.field h:F

.field i:I

.field j:I

.field k:I

.field l:Z

.field m:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljp/live2d/motion/b$b;

    invoke-direct {v0}, Ljp/live2d/motion/b$b;-><init>()V

    sput-object v0, Ljp/live2d/motion/b;->dMI:Ljp/live2d/motion/b$b;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljp/live2d/motion/a;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    sget v0, Ljp/live2d/motion/b;->o:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Ljp/live2d/motion/b;->o:I

    iput v0, p0, Ljp/live2d/motion/b;->m:I

    const/high16 v0, 0x41f00000    # 30.0f

    iput v0, p0, Ljp/live2d/motion/b;->h:F

    const/4 v0, 0x0

    iput v0, p0, Ljp/live2d/motion/b;->i:I

    iput-boolean v0, p0, Ljp/live2d/motion/b;->l:Z

    const/4 v0, -0x1

    iput v0, p0, Ljp/live2d/motion/b;->k:I

    const/4 v0, 0x0

    iput v0, p0, Ljp/live2d/motion/b;->dMH:F

    return-void
.end method

.method public static H(Ljava/io/InputStream;)Ljp/live2d/motion/b;
    .locals 0

    invoke-static {p0}, Ldef/bvj;->I(Ljava/io/InputStream;)[B

    move-result-object p0

    invoke-static {p0}, Ljp/live2d/motion/b;->ah([B)Ljp/live2d/motion/b;

    move-result-object p0

    return-object p0
.end method

.method public static ah([B)Ljp/live2d/motion/b;
    .locals 17

    move-object/from16 v0, p0

    new-instance v1, Ljp/live2d/motion/b;

    invoke-direct {v1}, Ljp/live2d/motion/b;-><init>()V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const/4 v4, 0x1

    new-array v5, v4, [I

    array-length v6, v0

    const/4 v7, 0x0

    iput v7, v1, Ljp/live2d/motion/b;->i:I

    const/4 v8, 0x0

    :goto_0
    if-lt v8, v6, :cond_2

    iget v0, v1, Ljp/live2d/motion/b;->i:I

    mul-int/lit16 v0, v0, 0x3e8

    int-to-float v0, v0

    iget v4, v1, Ljp/live2d/motion/b;->h:F

    div-float/2addr v0, v4

    float-to-int v0, v0

    iput v0, v1, Ljp/live2d/motion/b;->k:I

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v3}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    return-object v1

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v3, v2}, Ljp/live2d/motion/b;->K(Ljava/lang/String;I)V

    goto :goto_2

    :cond_1
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v2, v0}, Ljp/live2d/motion/b;->a(Ljava/lang/String;I)V

    goto :goto_1

    :cond_2
    aget-byte v9, v0, v8

    and-int/lit16 v9, v9, 0xff

    int-to-char v9, v9

    const/16 v10, 0xa

    if-eq v9, v10, :cond_31

    const/16 v11, 0xd

    if-ne v9, v11, :cond_3

    goto/16 :goto_16

    :cond_3
    const/16 v12, 0x23

    if-ne v9, v12, :cond_6

    :goto_3
    if-lt v8, v6, :cond_4

    goto/16 :goto_17

    :cond_4
    aget-byte v9, v0, v8

    if-eq v9, v10, :cond_32

    aget-byte v9, v0, v8

    if-ne v9, v11, :cond_5

    goto/16 :goto_17

    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_6
    const/16 v12, 0x24

    const/16 v16, -0x1

    const/16 v14, 0x3d

    if-ne v9, v12, :cond_1a

    move v9, v8

    const/4 v12, -0x1

    :goto_4
    const/16 v15, 0x3a

    if-lt v9, v6, :cond_7

    goto :goto_6

    :cond_7
    aget-byte v13, v0, v9

    and-int/lit16 v13, v13, 0xff

    int-to-char v13, v13

    if-eq v13, v11, :cond_b

    if-ne v13, v10, :cond_8

    goto :goto_6

    :cond_8
    if-ne v13, v15, :cond_9

    add-int/lit8 v12, v9, 0x1

    goto :goto_5

    :cond_9
    if-ne v13, v14, :cond_a

    move v13, v9

    goto :goto_7

    :cond_a
    :goto_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_b
    :goto_6
    const/4 v13, -0x1

    :goto_7
    if-ltz v13, :cond_17

    const/high16 v9, -0x40800000    # -1.0f

    add-int/lit8 v16, v13, 0x1

    move/from16 v9, v16

    const/high16 v15, -0x40800000    # -1.0f

    :goto_8
    if-lt v9, v6, :cond_c

    goto :goto_a

    :cond_c
    aget-byte v14, v0, v9

    and-int/lit16 v14, v14, 0xff

    int-to-char v14, v14

    if-eq v14, v11, :cond_11

    if-ne v14, v10, :cond_d

    goto :goto_a

    :cond_d
    const/16 v11, 0x2c

    if-eq v14, v11, :cond_10

    const/16 v11, 0x20

    if-eq v14, v11, :cond_10

    const/16 v11, 0x9

    if-ne v14, v11, :cond_e

    goto :goto_9

    :cond_e
    invoke-static {v0, v6, v9, v5}, Ldef/bvp;->e([BII[I)D

    move-result-wide v10

    double-to-float v9, v10

    aget v10, v5, v7

    if-lez v10, :cond_f

    move v15, v9

    :cond_f
    aget v9, v5, v7

    sub-int/2addr v9, v4

    :cond_10
    :goto_9
    add-int/2addr v9, v4

    const/16 v10, 0xa

    const/16 v11, 0xd

    const/16 v14, 0x3d

    goto :goto_8

    :cond_11
    :goto_a
    add-int/lit8 v9, v8, 0x4

    if-ne v13, v9, :cond_12

    add-int/lit8 v10, v8, 0x1

    aget-byte v10, v0, v10

    const/16 v11, 0x66

    if-ne v10, v11, :cond_12

    add-int/lit8 v10, v8, 0x2

    aget-byte v10, v0, v10

    const/16 v11, 0x70

    if-ne v10, v11, :cond_12

    add-int/lit8 v10, v8, 0x3

    aget-byte v10, v0, v10

    const/16 v11, 0x73

    if-ne v10, v11, :cond_12

    const/high16 v10, 0x40a00000    # 5.0f

    cmpg-float v10, v10, v15

    if-gez v10, :cond_12

    const/high16 v10, 0x42f20000    # 121.0f

    cmpg-float v10, v15, v10

    if-gez v10, :cond_12

    iput v15, v1, Ljp/live2d/motion/b;->h:F

    :cond_12
    add-int/lit8 v10, v8, 0x1

    aget-byte v11, v0, v10

    const/16 v14, 0x66

    if-ne v11, v14, :cond_14

    add-int/lit8 v11, v8, 0x2

    aget-byte v11, v0, v11

    const/16 v14, 0x61

    if-ne v11, v14, :cond_14

    add-int/lit8 v11, v8, 0x3

    aget-byte v11, v0, v11

    const/16 v14, 0x64

    if-ne v11, v14, :cond_14

    aget-byte v11, v0, v9

    const/16 v14, 0x65

    if-ne v11, v14, :cond_14

    add-int/lit8 v11, v8, 0x5

    aget-byte v11, v0, v11

    const/16 v14, 0x69

    if-ne v11, v14, :cond_14

    add-int/lit8 v11, v8, 0x6

    aget-byte v11, v0, v11

    const/16 v14, 0x6e

    if-ne v11, v14, :cond_14

    add-int/lit8 v11, v8, 0x7

    aget-byte v14, v0, v11

    const/16 v4, 0x3d

    if-ne v14, v4, :cond_13

    const/4 v4, 0x0

    cmpg-float v4, v4, v15

    if-gtz v4, :cond_14

    float-to-int v4, v15

    iput v4, v1, Ljp/live2d/motion/b;->a:I

    goto :goto_b

    :cond_13
    aget-byte v4, v0, v11

    const/16 v11, 0x3a

    if-ne v4, v11, :cond_14

    new-instance v4, Ljava/lang/String;

    sub-int v11, v13, v12

    invoke-direct {v4, v0, v12, v11}, Ljava/lang/String;-><init>([BII)V

    float-to-int v11, v15

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v2, v4, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    :goto_b
    aget-byte v4, v0, v10

    const/16 v10, 0x66

    if-ne v4, v10, :cond_16

    add-int/lit8 v4, v8, 0x2

    aget-byte v4, v0, v4

    const/16 v10, 0x61

    if-ne v4, v10, :cond_16

    add-int/lit8 v4, v8, 0x3

    aget-byte v4, v0, v4

    const/16 v10, 0x64

    if-ne v4, v10, :cond_16

    aget-byte v4, v0, v9

    const/16 v9, 0x65

    if-ne v4, v9, :cond_16

    add-int/lit8 v4, v8, 0x5

    aget-byte v4, v0, v4

    const/16 v9, 0x6f

    if-ne v4, v9, :cond_16

    add-int/lit8 v4, v8, 0x6

    aget-byte v4, v0, v4

    const/16 v9, 0x75

    if-ne v4, v9, :cond_16

    add-int/lit8 v4, v8, 0x7

    aget-byte v4, v0, v4

    const/16 v9, 0x74

    if-ne v4, v9, :cond_16

    add-int/lit8 v8, v8, 0x8

    aget-byte v4, v0, v8

    const/16 v9, 0x3d

    if-ne v4, v9, :cond_15

    const/4 v4, 0x0

    cmpg-float v4, v4, v15

    if-gtz v4, :cond_16

    float-to-int v4, v15

    iput v4, v1, Ljp/live2d/motion/b;->b:I

    goto :goto_c

    :cond_15
    aget-byte v4, v0, v8

    const/16 v8, 0x3a

    if-ne v4, v8, :cond_16

    new-instance v4, Ljava/lang/String;

    sub-int/2addr v13, v12

    invoke-direct {v4, v0, v12, v13}, Ljava/lang/String;-><init>([BII)V

    float-to-int v8, v15

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v3, v4, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_16
    :goto_c
    aget v4, v5, v7

    const/4 v8, 0x1

    sub-int/2addr v4, v8

    move v8, v4

    goto :goto_d

    :cond_17
    move v8, v9

    :goto_d
    if-lt v8, v6, :cond_18

    goto/16 :goto_16

    :cond_18
    aget-byte v4, v0, v8

    const/16 v9, 0xa

    if-eq v4, v9, :cond_31

    aget-byte v4, v0, v8

    const/16 v9, 0xd

    if-ne v4, v9, :cond_19

    goto/16 :goto_16

    :cond_19
    add-int/lit8 v8, v8, 0x1

    goto :goto_d

    :cond_1a
    const/16 v4, 0x61

    if-gt v4, v9, :cond_1b

    const/16 v4, 0x7a

    if-le v9, v4, :cond_1d

    :cond_1b
    const/16 v4, 0x41

    if-gt v4, v9, :cond_1c

    const/16 v4, 0x5a

    if-le v9, v4, :cond_1d

    :cond_1c
    const/16 v4, 0x5f

    if-ne v9, v4, :cond_31

    :cond_1d
    move v4, v8

    :goto_e
    if-lt v4, v6, :cond_1e

    goto :goto_f

    :cond_1e
    aget-byte v9, v0, v4

    and-int/lit16 v9, v9, 0xff

    int-to-char v9, v9

    const/16 v10, 0xd

    if-eq v9, v10, :cond_21

    const/16 v10, 0xa

    if-ne v9, v10, :cond_1f

    goto :goto_f

    :cond_1f
    const/16 v10, 0x3d

    if-ne v9, v10, :cond_20

    move/from16 v16, v4

    goto :goto_f

    :cond_20
    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    :cond_21
    :goto_f
    if-ltz v16, :cond_30

    new-instance v4, Ljp/live2d/motion/b$a;

    invoke-direct {v4}, Ljp/live2d/motion/b$a;-><init>()V

    const-string v9, "VISIBLE:"

    invoke-static {v0, v8, v9}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_22

    const/4 v9, 0x1

    iput v9, v4, Ljp/live2d/motion/b$a;->m:I

    new-instance v9, Ljava/lang/String;

    sub-int v10, v16, v8

    invoke-direct {v9, v0, v8, v10}, Ljava/lang/String;-><init>([BII)V

    :goto_10
    iput-object v9, v4, Ljp/live2d/motion/b$a;->k:Ljava/lang/String;

    goto :goto_12

    :cond_22
    const-string v9, "LAYOUT:"

    invoke-static {v0, v8, v9}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_28

    new-instance v9, Ljava/lang/String;

    add-int/lit8 v10, v8, 0x7

    sub-int v8, v16, v8

    add-int/lit8 v8, v8, -0x7

    invoke-direct {v9, v0, v10, v8}, Ljava/lang/String;-><init>([BII)V

    iput-object v9, v4, Ljp/live2d/motion/b$a;->k:Ljava/lang/String;

    const-string v8, "ANCHOR_X"

    invoke-static {v0, v10, v8}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_23

    const/16 v8, 0x66

    :goto_11
    iput v8, v4, Ljp/live2d/motion/b$a;->m:I

    goto :goto_12

    :cond_23
    const-string v8, "ANCHOR_Y"

    invoke-static {v0, v10, v8}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_24

    const/16 v8, 0x67

    goto :goto_11

    :cond_24
    const-string v8, "SCALE_X"

    invoke-static {v0, v10, v8}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_25

    const/16 v8, 0x68

    goto :goto_11

    :cond_25
    const-string v8, "SCALE_Y"

    invoke-static {v0, v10, v8}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_26

    const/16 v8, 0x69

    goto :goto_11

    :cond_26
    const-string v8, "X"

    invoke-static {v0, v10, v8}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_27

    const/16 v8, 0x64

    goto :goto_11

    :cond_27
    const-string v8, "Y"

    invoke-static {v0, v10, v8}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_29

    const/16 v8, 0x65

    goto :goto_11

    :cond_28
    iput v7, v4, Ljp/live2d/motion/b$a;->m:I

    new-instance v9, Ljava/lang/String;

    sub-int v10, v16, v8

    invoke-direct {v9, v0, v8, v10}, Ljava/lang/String;-><init>([BII)V

    goto :goto_10

    :cond_29
    :goto_12
    iget-object v8, v1, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v8, Ljp/live2d/motion/b;->dMI:Ljp/live2d/motion/b$b;

    invoke-virtual {v8}, Ljp/live2d/motion/b$b;->a()V

    add-int/lit8 v16, v16, 0x1

    move/from16 v8, v16

    const/4 v9, 0x0

    :goto_13
    if-lt v8, v6, :cond_2a

    goto :goto_15

    :cond_2a
    aget-byte v10, v0, v8

    and-int/lit16 v10, v10, 0xff

    int-to-char v10, v10

    const/16 v11, 0xd

    if-eq v10, v11, :cond_2f

    const/16 v12, 0xa

    if-ne v10, v12, :cond_2b

    goto :goto_15

    :cond_2b
    const/16 v13, 0x2c

    if-eq v10, v13, :cond_2e

    const/16 v13, 0x20

    if-eq v10, v13, :cond_2e

    const/16 v13, 0x9

    if-ne v10, v13, :cond_2c

    goto :goto_14

    :cond_2c
    invoke-static {v0, v6, v8, v5}, Ldef/bvp;->e([BII[I)D

    move-result-wide v13

    double-to-float v10, v13

    aget v13, v5, v7

    if-lez v13, :cond_2e

    sget-object v13, Ljp/live2d/motion/b;->dMI:Ljp/live2d/motion/b$b;

    invoke-virtual {v13, v10}, Ljp/live2d/motion/b$b;->a(F)V

    add-int/lit8 v9, v9, 0x1

    aget v10, v5, v7

    if-ge v10, v8, :cond_2d

    sget-object v10, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v11, "Illegal state . @Live2DMotion loadMotion()\n"

    new-array v12, v7, [Ljava/lang/Object;

    invoke-virtual {v10, v11, v12}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    goto :goto_15

    :cond_2d
    add-int/lit8 v8, v10, -0x1

    :cond_2e
    :goto_14
    const/4 v10, 0x1

    add-int/2addr v8, v10

    goto :goto_13

    :cond_2f
    :goto_15
    sget-object v10, Ljp/live2d/motion/b;->dMI:Ljp/live2d/motion/b$b;

    invoke-virtual {v10}, Ljp/live2d/motion/b$b;->b()[F

    move-result-object v10

    iput-object v10, v4, Ljp/live2d/motion/b$a;->Xo:[F

    iget v4, v1, Ljp/live2d/motion/b;->i:I

    if-le v9, v4, :cond_31

    iput v9, v1, Ljp/live2d/motion/b;->i:I

    goto :goto_16

    :cond_30
    move v8, v4

    :cond_31
    :goto_16
    const/4 v4, 0x1

    :cond_32
    :goto_17
    add-int/2addr v8, v4

    goto/16 :goto_0
.end method


# virtual methods
.method K(Ljava/lang/String;I)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/live2d/motion/b$a;

    iget-object v2, v1, Ljp/live2d/motion/b$a;->k:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iput p2, v1, Ljp/live2d/motion/b$a;->o:I

    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method a(Ljava/lang/String;I)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/live2d/motion/b$a;

    iget-object v2, v1, Ljp/live2d/motion/b$a;->k:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iput p2, v1, Ljp/live2d/motion/b$a;->n:I

    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public a(Ljp/live2d/ALive2DModel;JFLjp/live2d/motion/d$a;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-object/from16 v4, p5

    iget-wide v5, v4, Ljp/live2d/motion/d$a;->d:J

    sub-long v5, v2, v5

    long-to-float v5, v5

    iget v6, v0, Ljp/live2d/motion/b;->h:F

    mul-float v5, v5, v6

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    float-to-int v6, v5

    int-to-float v7, v6

    sub-float/2addr v5, v7

    iget v7, v0, Ljp/live2d/motion/b;->a:I

    if-nez v7, :cond_0

    const/high16 v7, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    iget-wide v9, v4, Ljp/live2d/motion/d$a;->e:J

    sub-long v9, v2, v9

    long-to-float v7, v9

    iget v9, v0, Ljp/live2d/motion/b;->a:I

    int-to-float v9, v9

    div-float/2addr v7, v9

    invoke-static {v7}, Ldef/bvo;->au(F)F

    move-result v7

    :goto_0
    float-to-int v7, v7

    iget v9, v0, Ljp/live2d/motion/b;->b:I

    const-wide/16 v10, 0x0

    if-eqz v9, :cond_2

    iget-wide v12, v4, Ljp/live2d/motion/d$a;->f:J

    cmp-long v9, v12, v10

    if-gez v9, :cond_1

    goto :goto_1

    :cond_1
    iget-wide v12, v4, Ljp/live2d/motion/d$a;->f:J

    sub-long/2addr v12, v2

    long-to-float v9, v12

    iget v12, v0, Ljp/live2d/motion/b;->b:I

    int-to-float v12, v12

    div-float/2addr v9, v12

    invoke-static {v9}, Ldef/bvo;->au(F)F

    move-result v9

    goto :goto_2

    :cond_2
    :goto_1
    const/high16 v9, 0x3f800000    # 1.0f

    :goto_2
    float-to-int v9, v9

    const/4 v12, 0x0

    :goto_3
    iget-object v13, v0, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/4 v14, 0x1

    if-lt v12, v13, :cond_5

    iget v1, v0, Ljp/live2d/motion/b;->i:I

    if-lt v6, v1, :cond_4

    iget-boolean v1, v0, Ljp/live2d/motion/b;->l:Z

    if-eqz v1, :cond_3

    iput-wide v2, v4, Ljp/live2d/motion/d$a;->d:J

    iput-wide v2, v4, Ljp/live2d/motion/d$a;->e:J

    goto :goto_4

    :cond_3
    iput-boolean v14, v4, Ljp/live2d/motion/d$a;->c:Z

    :cond_4
    :goto_4
    iget v1, v0, Ljp/live2d/motion/b;->c:F

    iput v1, v0, Ljp/live2d/motion/b;->dMH:F

    return-void

    :cond_5
    iget-object v13, v0, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v13, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljp/live2d/motion/b$a;

    iget-object v15, v13, Ljp/live2d/motion/b$a;->Xo:[F

    array-length v15, v15

    iget-object v8, v13, Ljp/live2d/motion/b$a;->k:Ljava/lang/String;

    iget v10, v13, Ljp/live2d/motion/b$a;->m:I

    if-ne v10, v14, :cond_7

    iget-object v10, v13, Ljp/live2d/motion/b$a;->Xo:[F

    if-lt v6, v15, :cond_6

    add-int/lit8 v11, v15, -0x1

    goto :goto_5

    :cond_6
    move v11, v6

    :goto_5
    aget v10, v10, v11

    invoke-virtual {v1, v8, v10}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;F)V

    goto :goto_6

    :cond_7
    const/16 v10, 0x64

    iget v11, v13, Ljp/live2d/motion/b$a;->m:I

    if-gt v10, v11, :cond_9

    iget v10, v13, Ljp/live2d/motion/b$a;->m:I

    const/16 v11, 0x69

    if-le v10, v11, :cond_8

    goto :goto_7

    :cond_8
    :goto_6
    move-object v10, v1

    move/from16 v20, v12

    const-wide/16 v16, 0x0

    goto/16 :goto_e

    :cond_9
    :goto_7
    invoke-virtual {v1, v8}, Ljp/live2d/ALive2DModel;->mH(Ljava/lang/String;)I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Ljp/live2d/ALive2DModel;->aLj()Ljp/live2d/b;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljp/live2d/b;->qY(I)F

    move-result v14

    invoke-virtual {v11, v10}, Ljp/live2d/b;->qZ(I)F

    move-result v18

    const v19, 0x3ecccccd    # 0.4f

    sub-float v14, v14, v18

    mul-float v14, v14, v19

    invoke-virtual {v11, v10}, Ljp/live2d/b;->qQ(I)F

    move-result v10

    iget-object v11, v13, Ljp/live2d/motion/b$a;->Xo:[F

    if-lt v6, v15, :cond_a

    add-int/lit8 v18, v15, -0x1

    goto :goto_8

    :cond_a
    move/from16 v18, v6

    :goto_8
    aget v11, v11, v18

    move/from16 v20, v12

    iget-object v12, v13, Ljp/live2d/motion/b$a;->Xo:[F

    add-int/lit8 v1, v6, 0x1

    if-lt v1, v15, :cond_b

    add-int/lit8 v1, v15, -0x1

    :cond_b
    aget v1, v12, v1

    cmpg-float v12, v11, v1

    if-gez v12, :cond_c

    sub-float v12, v1, v11

    cmpl-float v12, v12, v14

    if-gtz v12, :cond_e

    :cond_c
    cmpl-float v12, v11, v1

    if-lez v12, :cond_d

    sub-float v12, v11, v1

    cmpl-float v12, v12, v14

    if-lez v12, :cond_d

    goto :goto_9

    :cond_d
    sub-float/2addr v1, v11

    mul-float v1, v1, v5

    add-float/2addr v11, v1

    :cond_e
    :goto_9
    iget v1, v13, Ljp/live2d/motion/b$a;->n:I

    if-gez v1, :cond_f

    iget v1, v13, Ljp/live2d/motion/b$a;->o:I

    if-gez v1, :cond_f

    sub-float/2addr v11, v10

    mul-float v11, v11, p4

    add-float/2addr v10, v11

    move v11, v10

    move-object/from16 v10, p1

    const-wide/16 v16, 0x0

    goto :goto_d

    :cond_f
    iget v12, v13, Ljp/live2d/motion/b$a;->n:I

    if-gez v12, :cond_10

    int-to-float v12, v7

    goto :goto_a

    :cond_10
    iget v12, v13, Ljp/live2d/motion/b$a;->n:I

    if-nez v12, :cond_11

    const/high16 v12, 0x3f800000    # 1.0f

    goto :goto_a

    :cond_11
    iget-wide v14, v4, Ljp/live2d/motion/d$a;->e:J

    sub-long v14, v2, v14

    long-to-float v12, v14

    iget v14, v13, Ljp/live2d/motion/b$a;->n:I

    int-to-float v14, v14

    div-float/2addr v12, v14

    invoke-static {v12}, Ldef/bvo;->au(F)F

    move-result v12

    :goto_a
    iget v14, v13, Ljp/live2d/motion/b$a;->o:I

    if-gez v14, :cond_12

    int-to-float v13, v9

    const-wide/16 v16, 0x0

    goto :goto_c

    :cond_12
    iget v14, v13, Ljp/live2d/motion/b$a;->o:I

    if-eqz v14, :cond_14

    iget-wide v14, v4, Ljp/live2d/motion/d$a;->f:J

    const-wide/16 v16, 0x0

    cmp-long v18, v14, v16

    if-gez v18, :cond_13

    goto :goto_b

    :cond_13
    iget-wide v14, v4, Ljp/live2d/motion/d$a;->f:J

    sub-long/2addr v14, v2

    long-to-float v14, v14

    iget v13, v13, Ljp/live2d/motion/b$a;->o:I

    int-to-float v13, v13

    div-float/2addr v14, v13

    invoke-static {v14}, Ldef/bvo;->au(F)F

    move-result v13

    goto :goto_c

    :cond_14
    const-wide/16 v16, 0x0

    :goto_b
    const/high16 v13, 0x3f800000    # 1.0f

    :goto_c
    iget v14, v0, Ljp/live2d/motion/b;->c:F

    mul-float v14, v14, v12

    mul-float v14, v14, v13

    sub-float/2addr v11, v10

    mul-float v11, v11, v14

    add-float/2addr v10, v11

    move v11, v10

    move-object/from16 v10, p1

    :goto_d
    invoke-virtual {v10, v8, v11}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;F)V

    :goto_e
    add-int/lit8 v12, v20, 0x1

    move-object v1, v10

    move-wide/from16 v10, v16

    goto/16 :goto_3
.end method

.method public aLU()I
    .locals 1

    iget-boolean v0, p0, Ljp/live2d/motion/b;->l:Z

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget v0, p0, Ljp/live2d/motion/b;->k:I

    :goto_0
    return v0
.end method

.method public aLV()I
    .locals 1

    iget v0, p0, Ljp/live2d/motion/b;->k:I

    return v0
.end method

.method public aLX()F
    .locals 1

    iget v0, p0, Ljp/live2d/motion/b;->h:F

    return v0
.end method

.method public bC(F)V
    .locals 0

    iput p1, p0, Ljp/live2d/motion/b;->h:F

    return-void
.end method

.method public dump()V
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    return-void

    :cond_0
    iget-object v2, p0, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljp/live2d/motion/b$a;

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v4, "paramID[%s] [%d]. "

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, v2, Ljp/live2d/motion/b$a;->k:Ljava/lang/String;

    aput-object v6, v5, v0

    iget-object v6, v2, Ljp/live2d/motion/b$a;->Xo:[F

    array-length v6, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v5, v7

    invoke-virtual {v3, v4, v5}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    const/4 v3, 0x0

    :goto_1
    iget-object v4, v2, Ljp/live2d/motion/b$a;->Xo:[F

    array-length v4, v4

    if-ge v3, v4, :cond_2

    const/16 v4, 0xa

    if-lt v3, v4, :cond_1

    goto :goto_2

    :cond_1
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v5, "%5.2f ,"

    new-array v6, v7, [Ljava/lang/Object;

    iget-object v8, v2, Ljp/live2d/motion/b$a;->Xo:[F

    aget v8, v8, v3

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    aput-object v8, v6, v0

    invoke-virtual {v4, v5, v6}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "\n"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public isLoop()Z
    .locals 1

    iget-boolean v0, p0, Ljp/live2d/motion/b;->l:Z

    return v0
.end method

.method mQ(Ljava/lang/String;)F
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/high16 p1, -0x40800000    # -1.0f

    return p1

    :cond_0
    iget-object v1, p0, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/live2d/motion/b$a;

    iget-object v2, v1, Ljp/live2d/motion/b$a;->k:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget p1, v1, Ljp/live2d/motion/b$a;->n:I

    int-to-float p1, p1

    return p1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method mR(Ljava/lang/String;)F
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/high16 p1, -0x40800000    # -1.0f

    return p1

    :cond_0
    iget-object v1, p0, Ljp/live2d/motion/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/live2d/motion/b$a;

    iget-object v2, v1, Ljp/live2d/motion/b$a;->k:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget p1, v1, Ljp/live2d/motion/b$a;->o:I

    int-to-float p1, p1

    return p1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public setLoop(Z)V
    .locals 0

    iput-boolean p1, p0, Ljp/live2d/motion/b;->l:Z

    return-void
.end method
