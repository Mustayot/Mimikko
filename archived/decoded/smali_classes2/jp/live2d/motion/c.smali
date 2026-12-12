.class public Ljp/live2d/motion/c;
.super Ljp/live2d/motion/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/live2d/motion/c$b;,
        Ljp/live2d/motion/c$a;
    }
.end annotation


# static fields
.field static transient dMK:Ljp/live2d/motion/c$b; = null

.field static final e:Ljava/lang/String; = "VISIBLE:"

.field static final f:Ljava/lang/String; = "LAYOUT:"

.field static m:I = 0x0

.field static final o:I = 0x1


# instance fields
.field g:Ljava/util/ArrayList;

.field h:F

.field i:I

.field j:I

.field k:Z

.field l:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljp/live2d/motion/c$b;

    invoke-direct {v0}, Ljp/live2d/motion/c$b;-><init>()V

    sput-object v0, Ljp/live2d/motion/c;->dMK:Ljp/live2d/motion/c$b;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljp/live2d/motion/a;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/live2d/motion/c;->g:Ljava/util/ArrayList;

    sget v0, Ljp/live2d/motion/c;->m:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Ljp/live2d/motion/c;->m:I

    iput v0, p0, Ljp/live2d/motion/c;->l:I

    const/high16 v0, 0x41f00000    # 30.0f

    iput v0, p0, Ljp/live2d/motion/c;->h:F

    const/4 v0, 0x0

    iput v0, p0, Ljp/live2d/motion/c;->i:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/live2d/motion/c;->k:Z

    const/4 v0, -0x1

    iput v0, p0, Ljp/live2d/motion/c;->j:I

    invoke-virtual {p0}, Ljp/live2d/motion/c;->aLQ()V

    return-void
.end method

.method public static ai([B)Ljp/live2d/motion/c;
    .locals 17

    move-object/from16 v0, p0

    new-instance v1, Ljp/live2d/motion/c;

    invoke-direct {v1}, Ljp/live2d/motion/c;-><init>()V

    const/4 v2, 0x1

    new-array v3, v2, [I

    array-length v4, v0

    const/4 v5, 0x0

    iput v5, v1, Ljp/live2d/motion/c;->i:I

    const/4 v6, 0x0

    :goto_0
    if-lt v6, v4, :cond_0

    iget v0, v1, Ljp/live2d/motion/c;->i:I

    mul-int/lit16 v0, v0, 0x3e8

    int-to-float v0, v0

    iget v2, v1, Ljp/live2d/motion/c;->h:F

    div-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, v1, Ljp/live2d/motion/c;->j:I

    return-object v1

    :cond_0
    aget-byte v7, v0, v6

    and-int/lit16 v7, v7, 0xff

    int-to-char v7, v7

    const/16 v8, 0xa

    if-eq v7, v8, :cond_2a

    const/16 v9, 0xd

    if-ne v7, v9, :cond_1

    goto/16 :goto_12

    :cond_1
    const/16 v10, 0x23

    if-ne v7, v10, :cond_4

    :goto_1
    if-lt v6, v4, :cond_2

    goto/16 :goto_12

    :cond_2
    aget-byte v7, v0, v6

    if-eq v7, v8, :cond_2a

    aget-byte v7, v0, v6

    if-ne v7, v9, :cond_3

    goto/16 :goto_12

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_4
    const/16 v10, 0x24

    const/16 v11, 0x9

    const/16 v12, 0x20

    const/16 v13, 0x2c

    const/16 v14, 0x3d

    const/16 v15, 0x66

    const/16 v16, -0x1

    if-ne v7, v10, :cond_13

    move v7, v6

    :goto_2
    if-lt v7, v4, :cond_5

    goto :goto_3

    :cond_5
    aget-byte v10, v0, v7

    and-int/lit16 v10, v10, 0xff

    int-to-char v10, v10

    if-eq v10, v9, :cond_8

    if-ne v10, v8, :cond_6

    goto :goto_3

    :cond_6
    if-ne v10, v14, :cond_7

    move v10, v7

    goto :goto_4

    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_8
    :goto_3
    const/4 v10, -0x1

    :goto_4
    if-ltz v10, :cond_10

    add-int/lit8 v7, v6, 0x4

    if-ne v10, v7, :cond_9

    add-int/lit8 v7, v6, 0x1

    aget-byte v7, v0, v7

    if-ne v7, v15, :cond_9

    add-int/lit8 v7, v6, 0x2

    aget-byte v7, v0, v7

    const/16 v14, 0x70

    if-ne v7, v14, :cond_9

    add-int/lit8 v6, v6, 0x3

    aget-byte v6, v0, v6

    const/16 v7, 0x73

    if-ne v6, v7, :cond_9

    const/4 v6, 0x1

    goto :goto_5

    :cond_9
    const/4 v6, 0x0

    :goto_5
    add-int/lit8 v10, v10, 0x1

    :goto_6
    if-lt v10, v4, :cond_a

    goto :goto_8

    :cond_a
    aget-byte v7, v0, v10

    and-int/lit16 v7, v7, 0xff

    int-to-char v7, v7

    if-eq v7, v9, :cond_f

    if-ne v7, v8, :cond_b

    goto :goto_8

    :cond_b
    if-eq v7, v13, :cond_e

    if-eq v7, v12, :cond_e

    if-ne v7, v11, :cond_c

    goto :goto_7

    :cond_c
    invoke-static {v0, v4, v10, v3}, Ldef/bvp;->e([BII[I)D

    move-result-wide v14

    double-to-float v7, v14

    aget v10, v3, v5

    if-lez v10, :cond_d

    if-eqz v6, :cond_d

    const/high16 v10, 0x40a00000    # 5.0f

    cmpg-float v10, v10, v7

    if-gez v10, :cond_d

    const/high16 v10, 0x42f20000    # 121.0f

    cmpg-float v10, v7, v10

    if-gez v10, :cond_d

    iput v7, v1, Ljp/live2d/motion/c;->h:F

    :cond_d
    aget v10, v3, v5

    :cond_e
    :goto_7
    add-int/2addr v10, v2

    goto :goto_6

    :cond_f
    :goto_8
    move v6, v10

    goto :goto_9

    :cond_10
    move v6, v7

    :goto_9
    if-lt v6, v4, :cond_11

    goto/16 :goto_12

    :cond_11
    aget-byte v7, v0, v6

    if-eq v7, v8, :cond_2a

    aget-byte v7, v0, v6

    if-ne v7, v9, :cond_12

    goto/16 :goto_12

    :cond_12
    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    :cond_13
    const/16 v10, 0x61

    if-gt v10, v7, :cond_14

    const/16 v10, 0x7a

    if-le v7, v10, :cond_16

    :cond_14
    const/16 v10, 0x41

    if-gt v10, v7, :cond_15

    const/16 v10, 0x5a

    if-le v7, v10, :cond_16

    :cond_15
    const/16 v10, 0x5f

    if-ne v7, v10, :cond_2a

    :cond_16
    move v7, v6

    :goto_a
    if-lt v7, v4, :cond_17

    goto :goto_b

    :cond_17
    aget-byte v10, v0, v7

    and-int/lit16 v10, v10, 0xff

    int-to-char v10, v10

    if-eq v10, v9, :cond_1a

    if-ne v10, v8, :cond_18

    goto :goto_b

    :cond_18
    if-ne v10, v14, :cond_19

    move/from16 v16, v7

    goto :goto_b

    :cond_19
    add-int/lit8 v7, v7, 0x1

    goto :goto_a

    :cond_1a
    :goto_b
    if-ltz v16, :cond_29

    new-instance v7, Ljp/live2d/motion/c$a;

    invoke-direct {v7}, Ljp/live2d/motion/c$a;-><init>()V

    const-string v10, "VISIBLE:"

    invoke-static {v0, v6, v10}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1b

    iput v2, v7, Ljp/live2d/motion/c$a;->k:I

    new-instance v10, Ljava/lang/String;

    sub-int v14, v16, v6

    invoke-direct {v10, v0, v6, v14}, Ljava/lang/String;-><init>([BII)V

    :goto_c
    iput-object v10, v7, Ljp/live2d/motion/c$a;->i:Ljava/lang/String;

    goto :goto_e

    :cond_1b
    const-string v10, "LAYOUT:"

    invoke-static {v0, v6, v10}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_21

    new-instance v10, Ljava/lang/String;

    add-int/lit8 v14, v6, 0x7

    sub-int v6, v16, v6

    add-int/lit8 v6, v6, -0x7

    invoke-direct {v10, v0, v14, v6}, Ljava/lang/String;-><init>([BII)V

    iput-object v10, v7, Ljp/live2d/motion/c$a;->i:Ljava/lang/String;

    const-string v6, "ANCHOR_X"

    invoke-static {v0, v14, v6}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1c

    iput v15, v7, Ljp/live2d/motion/c$a;->k:I

    goto :goto_e

    :cond_1c
    const-string v6, "ANCHOR_Y"

    invoke-static {v0, v14, v6}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1d

    const/16 v6, 0x67

    :goto_d
    iput v6, v7, Ljp/live2d/motion/c$a;->k:I

    goto :goto_e

    :cond_1d
    const-string v6, "SCALE_X"

    invoke-static {v0, v14, v6}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1e

    const/16 v6, 0x68

    goto :goto_d

    :cond_1e
    const-string v6, "SCALE_Y"

    invoke-static {v0, v14, v6}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1f

    const/16 v6, 0x69

    goto :goto_d

    :cond_1f
    const-string v6, "X"

    invoke-static {v0, v14, v6}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_20

    const/16 v6, 0x64

    goto :goto_d

    :cond_20
    const-string v6, "Y"

    invoke-static {v0, v14, v6}, Ldef/bvp;->c([BILjava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_22

    const/16 v6, 0x65

    goto :goto_d

    :cond_21
    iput v5, v7, Ljp/live2d/motion/c$a;->k:I

    new-instance v10, Ljava/lang/String;

    sub-int v14, v16, v6

    invoke-direct {v10, v0, v6, v14}, Ljava/lang/String;-><init>([BII)V

    goto :goto_c

    :cond_22
    :goto_e
    iget-object v6, v1, Ljp/live2d/motion/c;->g:Ljava/util/ArrayList;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v6, Ljp/live2d/motion/c;->dMK:Ljp/live2d/motion/c$b;

    invoke-virtual {v6}, Ljp/live2d/motion/c$b;->a()V

    add-int/lit8 v16, v16, 0x1

    move/from16 v6, v16

    const/4 v10, 0x0

    :goto_f
    if-lt v6, v4, :cond_23

    goto :goto_11

    :cond_23
    aget-byte v14, v0, v6

    and-int/lit16 v14, v14, 0xff

    int-to-char v14, v14

    if-eq v14, v9, :cond_28

    if-ne v14, v8, :cond_24

    goto :goto_11

    :cond_24
    if-eq v14, v13, :cond_27

    if-eq v14, v12, :cond_27

    if-ne v14, v11, :cond_25

    goto :goto_10

    :cond_25
    invoke-static {v0, v4, v6, v3}, Ldef/bvp;->e([BII[I)D

    move-result-wide v14

    double-to-float v14, v14

    aget v15, v3, v5

    if-lez v15, :cond_27

    sget-object v15, Ljp/live2d/motion/c;->dMK:Ljp/live2d/motion/c$b;

    invoke-virtual {v15, v14}, Ljp/live2d/motion/c$b;->a(F)V

    add-int/lit8 v10, v10, 0x1

    aget v14, v3, v5

    if-ge v14, v6, :cond_26

    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v9, "Illegal state . @Live2DMotion loadMotion()\n"

    new-array v11, v5, [Ljava/lang/Object;

    invoke-virtual {v8, v9, v11}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    goto :goto_11

    :cond_26
    move v6, v14

    :cond_27
    :goto_10
    add-int/2addr v6, v2

    goto :goto_f

    :cond_28
    :goto_11
    sget-object v8, Ljp/live2d/motion/c;->dMK:Ljp/live2d/motion/c$b;

    invoke-virtual {v8}, Ljp/live2d/motion/c$b;->b()[F

    move-result-object v8

    iput-object v8, v7, Ljp/live2d/motion/c$a;->dML:[F

    iget v7, v1, Ljp/live2d/motion/c;->i:I

    if-le v10, v7, :cond_2a

    iput v10, v1, Ljp/live2d/motion/c;->i:I

    goto :goto_12

    :cond_29
    move v6, v7

    :cond_2a
    :goto_12
    add-int/2addr v6, v2

    goto/16 :goto_0
.end method


# virtual methods
.method public a(Ljp/live2d/ALive2DModel;JFLjp/live2d/motion/d$a;)V
    .locals 9

    iget-wide v0, p5, Ljp/live2d/motion/d$a;->d:J

    sub-long v0, p2, v0

    long-to-float v0, v0

    iget v1, p0, Ljp/live2d/motion/c;->h:F

    mul-float v0, v0, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    float-to-int v1, v0

    int-to-float v2, v1

    sub-float/2addr v0, v2

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Ljp/live2d/motion/c;->g:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-lt v2, v3, :cond_2

    iget p1, p0, Ljp/live2d/motion/c;->i:I

    if-lt v1, p1, :cond_1

    iget-boolean p1, p0, Ljp/live2d/motion/c;->k:Z

    if-eqz p1, :cond_0

    iput-wide p2, p5, Ljp/live2d/motion/d$a;->d:J

    iput-wide p2, p5, Ljp/live2d/motion/d$a;->e:J

    goto :goto_1

    :cond_0
    iput-boolean v4, p5, Ljp/live2d/motion/d$a;->c:Z

    :cond_1
    :goto_1
    return-void

    :cond_2
    iget-object v3, p0, Ljp/live2d/motion/c;->g:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljp/live2d/motion/c$a;

    iget-object v5, v3, Ljp/live2d/motion/c$a;->dML:[F

    array-length v5, v5

    iget-object v6, v3, Ljp/live2d/motion/c$a;->i:Ljava/lang/String;

    iget v7, v3, Ljp/live2d/motion/c$a;->k:I

    if-ne v7, v4, :cond_4

    iget-object v3, v3, Ljp/live2d/motion/c$a;->dML:[F

    if-lt v1, v5, :cond_3

    add-int/lit8 v4, v5, -0x1

    goto :goto_2

    :cond_3
    move v4, v1

    :goto_2
    aget v3, v3, v4

    invoke-virtual {p1, v6, v3}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;F)V

    goto :goto_4

    :cond_4
    const/16 v4, 0x64

    iget v7, v3, Ljp/live2d/motion/c$a;->k:I

    if-gt v4, v7, :cond_5

    iget v4, v3, Ljp/live2d/motion/c$a;->k:I

    const/16 v7, 0x69

    if-le v4, v7, :cond_8

    :cond_5
    invoke-virtual {p1, v6}, Ljp/live2d/ALive2DModel;->mG(Ljava/lang/String;)F

    move-result v4

    iget-object v7, v3, Ljp/live2d/motion/c$a;->dML:[F

    if-lt v1, v5, :cond_6

    add-int/lit8 v8, v5, -0x1

    goto :goto_3

    :cond_6
    move v8, v1

    :goto_3
    aget v7, v7, v8

    iget-object v3, v3, Ljp/live2d/motion/c$a;->dML:[F

    add-int/lit8 v8, v1, 0x1

    if-lt v8, v5, :cond_7

    add-int/lit8 v8, v5, -0x1

    :cond_7
    aget v3, v3, v8

    sub-float/2addr v3, v7

    mul-float v3, v3, v0

    add-float/2addr v7, v3

    sub-float/2addr v7, v4

    mul-float v7, v7, p4

    add-float/2addr v4, v7

    invoke-virtual {p1, v6, v4}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;F)V

    :cond_8
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public aLU()I
    .locals 1

    iget v0, p0, Ljp/live2d/motion/c;->j:I

    return v0
.end method

.method public dump()V
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Ljp/live2d/motion/c;->g:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    return-void

    :cond_0
    iget-object v2, p0, Ljp/live2d/motion/c;->g:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljp/live2d/motion/c$a;

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v4, "paramID[%s] [%d]. "

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, v2, Ljp/live2d/motion/c$a;->i:Ljava/lang/String;

    aput-object v6, v5, v0

    iget-object v6, v2, Ljp/live2d/motion/c$a;->dML:[F

    array-length v6, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v5, v7

    invoke-virtual {v3, v4, v5}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    const/4 v3, 0x0

    :goto_1
    iget-object v4, v2, Ljp/live2d/motion/c$a;->dML:[F

    array-length v4, v4

    if-ge v3, v4, :cond_2

    const/16 v4, 0xa

    if-lt v3, v4, :cond_1

    goto :goto_2

    :cond_1
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v5, "%5.2f ,"

    new-array v6, v7, [Ljava/lang/Object;

    iget-object v8, v2, Ljp/live2d/motion/c$a;->dML:[F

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

    iget-boolean v0, p0, Ljp/live2d/motion/c;->k:Z

    return v0
.end method

.method public setLoop(Z)V
    .locals 0

    iput-boolean p1, p0, Ljp/live2d/motion/c;->k:Z

    return-void
.end method
