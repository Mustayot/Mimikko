.class public Ldef/bvn;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljp/live2d/b;Ldef/bvb;[Z[F)F
    .locals 24

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2}, Ldef/bvb;->a(Ljp/live2d/b;[Z)I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Ljp/live2d/b;->aLt()[S

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Ljp/live2d/b;->aLu()[F

    move-result-object v1

    invoke-virtual {v0, v4, v1, v2}, Ldef/bvb;->a([S[FI)V

    const/4 v0, 0x0

    if-gtz v2, :cond_0

    aget-short v0, v4, v0

    aget v0, p3, v0

    return v0

    :cond_0
    const/4 v5, 0x1

    if-ne v2, v5, :cond_1

    aget-short v2, v4, v0

    aget v2, p3, v2

    aget-short v4, v4, v5

    aget v3, p3, v4

    aget v0, v1, v0

    sub-float/2addr v3, v2

    mul-float v3, v3, v0

    add-float/2addr v2, v3

    return v2

    :cond_1
    const/4 v6, 0x3

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x2

    if-ne v2, v8, :cond_2

    aget-short v2, v4, v0

    aget v2, p3, v2

    aget-short v9, v4, v5

    aget v9, p3, v9

    aget-short v8, v4, v8

    aget v8, p3, v8

    aget-short v4, v4, v6

    aget v3, p3, v4

    aget v0, v1, v0

    aget v1, v1, v5

    sub-float/2addr v7, v1

    sub-float/2addr v9, v2

    mul-float v9, v9, v0

    add-float/2addr v2, v9

    mul-float v7, v7, v2

    sub-float/2addr v3, v8

    mul-float v3, v3, v0

    add-float/2addr v8, v3

    mul-float v1, v1, v8

    add-float/2addr v7, v1

    return v7

    :cond_2
    const/4 v9, 0x7

    const/4 v10, 0x6

    const/4 v11, 0x5

    const/4 v12, 0x4

    if-ne v2, v6, :cond_3

    aget-short v2, v4, v0

    aget v2, p3, v2

    aget-short v13, v4, v5

    aget v13, p3, v13

    aget-short v14, v4, v8

    aget v14, p3, v14

    aget-short v6, v4, v6

    aget v6, p3, v6

    aget-short v12, v4, v12

    aget v12, p3, v12

    aget-short v11, v4, v11

    aget v11, p3, v11

    aget-short v10, v4, v10

    aget v10, p3, v10

    aget-short v4, v4, v9

    aget v3, p3, v4

    aget v0, v1, v0

    aget v4, v1, v5

    aget v1, v1, v8

    sub-float v5, v7, v1

    sub-float/2addr v7, v4

    sub-float/2addr v13, v2

    mul-float v13, v13, v0

    add-float/2addr v2, v13

    mul-float v2, v2, v7

    sub-float/2addr v6, v14

    mul-float v6, v6, v0

    add-float/2addr v14, v6

    mul-float v14, v14, v4

    add-float/2addr v2, v14

    mul-float v5, v5, v2

    sub-float/2addr v11, v12

    mul-float v11, v11, v0

    add-float/2addr v12, v11

    mul-float v7, v7, v12

    sub-float/2addr v3, v10

    mul-float v3, v3, v0

    add-float/2addr v10, v3

    mul-float v4, v4, v10

    add-float/2addr v7, v4

    mul-float v1, v1, v7

    add-float/2addr v5, v1

    return v5

    :cond_3
    if-ne v2, v12, :cond_4

    aget-short v2, v4, v0

    aget v2, p3, v2

    aget-short v13, v4, v5

    aget v13, p3, v13

    aget-short v14, v4, v8

    aget v14, p3, v14

    aget-short v15, v4, v6

    aget v15, p3, v15

    aget-short v12, v4, v12

    aget v12, p3, v12

    aget-short v11, v4, v11

    aget v11, p3, v11

    aget-short v10, v4, v10

    aget v10, p3, v10

    aget-short v9, v4, v9

    aget v9, p3, v9

    const/16 v16, 0x8

    aget-short v16, v4, v16

    aget v16, p3, v16

    const/16 v17, 0x9

    aget-short v17, v4, v17

    aget v17, p3, v17

    const/16 v18, 0xa

    aget-short v18, v4, v18

    aget v18, p3, v18

    const/16 v19, 0xb

    aget-short v19, v4, v19

    aget v19, p3, v19

    const/16 v20, 0xc

    aget-short v20, v4, v20

    aget v20, p3, v20

    const/16 v21, 0xd

    aget-short v21, v4, v21

    aget v21, p3, v21

    const/16 v22, 0xe

    aget-short v22, v4, v22

    aget v22, p3, v22

    const/16 v23, 0xf

    aget-short v4, v4, v23

    aget v3, p3, v4

    aget v0, v1, v0

    aget v4, v1, v5

    aget v5, v1, v8

    aget v1, v1, v6

    sub-float v6, v7, v1

    sub-float v8, v7, v5

    sub-float/2addr v7, v4

    sub-float/2addr v13, v2

    mul-float v13, v13, v0

    add-float/2addr v2, v13

    mul-float v2, v2, v7

    sub-float/2addr v15, v14

    mul-float v15, v15, v0

    add-float/2addr v14, v15

    mul-float v14, v14, v4

    add-float/2addr v2, v14

    mul-float v2, v2, v8

    sub-float/2addr v11, v12

    mul-float v11, v11, v0

    add-float/2addr v12, v11

    mul-float v12, v12, v7

    sub-float/2addr v9, v10

    mul-float v9, v9, v0

    add-float/2addr v10, v9

    mul-float v10, v10, v4

    add-float/2addr v12, v10

    mul-float v12, v12, v5

    add-float/2addr v2, v12

    mul-float v6, v6, v2

    sub-float v17, v17, v16

    mul-float v17, v17, v0

    add-float v16, v16, v17

    mul-float v16, v16, v7

    sub-float v19, v19, v18

    mul-float v19, v19, v0

    add-float v18, v18, v19

    mul-float v18, v18, v4

    add-float v16, v16, v18

    mul-float v8, v8, v16

    sub-float v21, v21, v20

    mul-float v21, v21, v0

    add-float v20, v20, v21

    mul-float v7, v7, v20

    sub-float v3, v3, v22

    mul-float v3, v3, v0

    add-float v22, v22, v3

    mul-float v4, v4, v22

    add-float/2addr v7, v4

    mul-float v5, v5, v7

    add-float/2addr v8, v5

    mul-float v1, v1, v8

    add-float/2addr v6, v1

    return v6

    :cond_4
    shl-int/2addr v5, v2

    new-array v6, v5, [F

    const/4 v8, 0x0

    :goto_0
    if-lt v8, v5, :cond_7

    new-array v9, v5, [F

    const/4 v1, 0x0

    :goto_1
    if-lt v1, v5, :cond_6

    const/4 v1, 0x0

    :goto_2
    if-lt v0, v5, :cond_5

    return v1

    :cond_5
    aget v2, v6, v0

    aget v3, v9, v0

    mul-float v2, v2, v3

    add-float/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_6
    aget-short v2, v4, v1

    aget v2, p3, v2

    aput v2, v9, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_7
    move v11, v8

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    :goto_3
    if-lt v9, v2, :cond_8

    aput v10, v6, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_8
    rem-int/lit8 v12, v11, 0x2

    if-nez v12, :cond_9

    aget v12, v1, v9

    sub-float v12, v7, v12

    goto :goto_4

    :cond_9
    aget v12, v1, v9

    :goto_4
    mul-float v10, v10, v12

    div-int/lit8 v11, v11, 0x2

    add-int/lit8 v9, v9, 0x1

    goto :goto_3
.end method

.method public static a(Ljp/live2d/b;Ldef/bvb;[Z[I)I
    .locals 23

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2}, Ldef/bvb;->a(Ljp/live2d/b;[Z)I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Ljp/live2d/b;->aLt()[S

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Ljp/live2d/b;->aLu()[F

    move-result-object v1

    invoke-virtual {v0, v4, v1, v2}, Ldef/bvb;->a([S[FI)V

    const/4 v0, 0x0

    if-gtz v2, :cond_0

    aget-short v0, v4, v0

    aget v0, p3, v0

    return v0

    :cond_0
    const/4 v5, 0x1

    if-ne v2, v5, :cond_1

    aget-short v2, v4, v0

    aget v2, p3, v2

    aget-short v4, v4, v5

    aget v3, p3, v4

    aget v0, v1, v0

    int-to-float v1, v2

    sub-int/2addr v3, v2

    int-to-float v2, v3

    mul-float v2, v2, v0

    add-float/2addr v1, v2

    float-to-int v0, v1

    return v0

    :cond_1
    const/4 v6, 0x3

    const/4 v7, 0x2

    if-ne v2, v7, :cond_2

    aget-short v2, v4, v0

    aget v2, p3, v2

    aget-short v8, v4, v5

    aget v8, p3, v8

    aget-short v7, v4, v7

    aget v7, p3, v7

    aget-short v4, v4, v6

    aget v3, p3, v4

    aget v0, v1, v0

    aget v1, v1, v5

    int-to-float v4, v2

    sub-int/2addr v8, v2

    int-to-float v2, v8

    mul-float v2, v2, v0

    add-float/2addr v4, v2

    float-to-int v2, v4

    int-to-float v4, v7

    sub-int/2addr v3, v7

    int-to-float v3, v3

    mul-float v3, v3, v0

    add-float/2addr v4, v3

    float-to-int v0, v4

    int-to-float v3, v2

    sub-int/2addr v0, v2

    int-to-float v0, v0

    mul-float v0, v0, v1

    add-float/2addr v3, v0

    float-to-int v0, v3

    return v0

    :cond_2
    const/4 v8, 0x7

    const/4 v9, 0x6

    const/4 v10, 0x5

    const/4 v11, 0x4

    if-ne v2, v6, :cond_3

    aget-short v2, v4, v0

    aget v2, p3, v2

    aget-short v12, v4, v5

    aget v12, p3, v12

    aget-short v13, v4, v7

    aget v13, p3, v13

    aget-short v6, v4, v6

    aget v6, p3, v6

    aget-short v11, v4, v11

    aget v11, p3, v11

    aget-short v10, v4, v10

    aget v10, p3, v10

    aget-short v9, v4, v9

    aget v9, p3, v9

    aget-short v4, v4, v8

    aget v3, p3, v4

    aget v0, v1, v0

    aget v4, v1, v5

    aget v1, v1, v7

    int-to-float v5, v2

    sub-int/2addr v12, v2

    int-to-float v2, v12

    mul-float v2, v2, v0

    add-float/2addr v5, v2

    float-to-int v2, v5

    int-to-float v5, v13

    sub-int/2addr v6, v13

    int-to-float v6, v6

    mul-float v6, v6, v0

    add-float/2addr v5, v6

    float-to-int v5, v5

    int-to-float v6, v11

    sub-int/2addr v10, v11

    int-to-float v7, v10

    mul-float v7, v7, v0

    add-float/2addr v6, v7

    float-to-int v6, v6

    int-to-float v7, v9

    sub-int/2addr v3, v9

    int-to-float v3, v3

    mul-float v3, v3, v0

    add-float/2addr v7, v3

    float-to-int v0, v7

    int-to-float v3, v2

    sub-int/2addr v5, v2

    int-to-float v2, v5

    mul-float v2, v2, v4

    add-float/2addr v3, v2

    float-to-int v2, v3

    int-to-float v3, v6

    sub-int/2addr v0, v6

    int-to-float v0, v0

    mul-float v0, v0, v4

    add-float/2addr v3, v0

    float-to-int v0, v3

    int-to-float v3, v2

    sub-int/2addr v0, v2

    int-to-float v0, v0

    mul-float v0, v0, v1

    add-float/2addr v3, v0

    float-to-int v0, v3

    return v0

    :cond_3
    if-ne v2, v11, :cond_4

    aget-short v2, v4, v0

    aget v2, p3, v2

    aget-short v12, v4, v5

    aget v12, p3, v12

    aget-short v13, v4, v7

    aget v13, p3, v13

    aget-short v14, v4, v6

    aget v14, p3, v14

    aget-short v11, v4, v11

    aget v11, p3, v11

    aget-short v10, v4, v10

    aget v10, p3, v10

    aget-short v9, v4, v9

    aget v9, p3, v9

    aget-short v8, v4, v8

    aget v8, p3, v8

    const/16 v15, 0x8

    aget-short v15, v4, v15

    aget v15, p3, v15

    const/16 v16, 0x9

    aget-short v16, v4, v16

    aget v16, p3, v16

    const/16 v17, 0xa

    aget-short v17, v4, v17

    aget v6, p3, v17

    const/16 v17, 0xb

    aget-short v17, v4, v17

    aget v17, p3, v17

    const/16 v19, 0xc

    aget-short v19, v4, v19

    aget v7, p3, v19

    const/16 v19, 0xd

    aget-short v19, v4, v19

    aget v19, p3, v19

    const/16 v21, 0xe

    aget-short v21, v4, v21

    aget v5, p3, v21

    const/16 v21, 0xf

    aget-short v4, v4, v21

    aget v3, p3, v4

    aget v0, v1, v0

    const/4 v4, 0x1

    aget v4, v1, v4

    const/16 v20, 0x2

    aget v20, v1, v20

    const/16 v18, 0x3

    aget v1, v1, v18

    move/from16 v22, v1

    int-to-float v1, v2

    sub-int/2addr v12, v2

    int-to-float v2, v12

    mul-float v2, v2, v0

    add-float/2addr v1, v2

    float-to-int v1, v1

    int-to-float v2, v13

    sub-int/2addr v14, v13

    int-to-float v12, v14

    mul-float v12, v12, v0

    add-float/2addr v2, v12

    float-to-int v2, v2

    int-to-float v12, v11

    sub-int/2addr v10, v11

    int-to-float v10, v10

    mul-float v10, v10, v0

    add-float/2addr v12, v10

    float-to-int v10, v12

    int-to-float v11, v9

    sub-int/2addr v8, v9

    int-to-float v8, v8

    mul-float v8, v8, v0

    add-float/2addr v11, v8

    float-to-int v8, v11

    int-to-float v9, v15

    sub-int v11, v16, v15

    int-to-float v11, v11

    mul-float v11, v11, v0

    add-float/2addr v9, v11

    float-to-int v9, v9

    int-to-float v11, v6

    sub-int v6, v17, v6

    int-to-float v6, v6

    mul-float v6, v6, v0

    add-float/2addr v11, v6

    float-to-int v6, v11

    int-to-float v11, v7

    sub-int v7, v19, v7

    int-to-float v7, v7

    mul-float v7, v7, v0

    add-float/2addr v11, v7

    float-to-int v7, v11

    int-to-float v11, v5

    sub-int/2addr v3, v5

    int-to-float v3, v3

    mul-float v3, v3, v0

    add-float/2addr v11, v3

    float-to-int v0, v11

    int-to-float v3, v1

    sub-int/2addr v2, v1

    int-to-float v1, v2

    mul-float v1, v1, v4

    add-float/2addr v3, v1

    float-to-int v1, v3

    int-to-float v2, v10

    sub-int/2addr v8, v10

    int-to-float v3, v8

    mul-float v3, v3, v4

    add-float/2addr v2, v3

    float-to-int v2, v2

    int-to-float v3, v9

    sub-int/2addr v6, v9

    int-to-float v5, v6

    mul-float v5, v5, v4

    add-float/2addr v3, v5

    float-to-int v3, v3

    int-to-float v5, v7

    sub-int/2addr v0, v7

    int-to-float v0, v0

    mul-float v0, v0, v4

    add-float/2addr v5, v0

    float-to-int v0, v5

    int-to-float v4, v1

    sub-int/2addr v2, v1

    int-to-float v1, v2

    mul-float v1, v1, v20

    add-float/2addr v4, v1

    float-to-int v1, v4

    int-to-float v2, v3

    sub-int/2addr v0, v3

    int-to-float v0, v0

    mul-float v0, v0, v20

    add-float/2addr v2, v0

    float-to-int v0, v2

    int-to-float v2, v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float v0, v0, v22

    add-float/2addr v2, v0

    float-to-int v0, v2

    return v0

    :cond_4
    shl-int/2addr v5, v2

    new-array v6, v5, [F

    const/4 v7, 0x0

    :goto_0
    if-lt v7, v5, :cond_7

    new-array v8, v5, [F

    const/4 v1, 0x0

    :goto_1
    if-lt v1, v5, :cond_6

    const/4 v1, 0x0

    :goto_2
    if-lt v0, v5, :cond_5

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr v1, v0

    float-to-int v0, v1

    return v0

    :cond_5
    aget v2, v6, v0

    aget v3, v8, v0

    mul-float v2, v2, v3

    add-float/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_6
    aget-short v2, v4, v1

    aget v2, p3, v2

    int-to-float v2, v2

    aput v2, v8, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_7
    const/high16 v8, 0x3f800000    # 1.0f

    move v11, v7

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    :goto_3
    if-lt v9, v2, :cond_8

    aput v10, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_8
    rem-int/lit8 v12, v11, 0x2

    if-nez v12, :cond_9

    aget v12, v1, v9

    sub-float v12, v8, v12

    goto :goto_4

    :cond_9
    aget v12, v1, v9

    :goto_4
    mul-float v10, v10, v12

    div-int/lit8 v11, v11, 0x2

    add-int/lit8 v9, v9, 0x1

    goto :goto_3
.end method

.method public static a(Ljp/live2d/b;Ldef/bvb;[ZILjava/util/ArrayList;[FII)V
    .locals 43

    move-object/from16 v0, p1

    move-object/from16 v1, p4

    move-object/from16 v2, p5

    move-object/from16 v3, p0

    move-object/from16 v4, p2

    move/from16 v5, p7

    invoke-virtual {v0, v3, v4}, Ldef/bvb;->a(Ljp/live2d/b;[Z)I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Ljp/live2d/b;->aLt()[S

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Ljp/live2d/b;->aLu()[F

    move-result-object v3

    invoke-virtual {v0, v6, v3, v4}, Ldef/bvb;->a([S[FI)V

    const/4 v0, 0x2

    mul-int/lit8 v7, p3, 0x2

    const/4 v8, 0x0

    if-gtz v4, :cond_2

    aget-short v3, v6, v8

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, [F

    if-ne v5, v0, :cond_0

    if-nez p6, :cond_0

    invoke-static {v9, v8, v2, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_8

    :cond_0
    move/from16 v10, p6

    :goto_0
    if-lt v8, v7, :cond_1

    goto/16 :goto_8

    :cond_1
    add-int/lit8 v0, v8, 0x1

    aget v1, v9, v8

    aput v1, v2, v10

    add-int/lit8 v1, v10, 0x1

    add-int/lit8 v8, v0, 0x1

    aget v0, v9, v0

    aput v0, v2, v1

    add-int/2addr v10, v5

    goto :goto_0

    :cond_2
    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v11, 0x1

    if-ne v4, v11, :cond_4

    aget-short v0, v6, v8

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, [F

    aget-short v0, v6, v11

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, [F

    aget v14, v3, v8

    sub-float v15, v9, v14

    move/from16 v10, p6

    :goto_1
    if-lt v8, v7, :cond_3

    goto/16 :goto_8

    :cond_3
    aget v0, v12, v8

    mul-float v0, v0, v15

    aget v1, v13, v8

    mul-float v1, v1, v14

    add-float/2addr v0, v1

    aput v0, v2, v10

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v0, v10, 0x1

    aget v1, v12, v8

    mul-float v1, v1, v15

    aget v3, v13, v8

    mul-float v3, v3, v14

    add-float/2addr v1, v3

    aput v1, v2, v0

    add-int/2addr v8, v11

    add-int/2addr v10, v5

    goto :goto_1

    :cond_4
    const/4 v12, 0x3

    if-ne v4, v0, :cond_6

    aget-short v4, v6, v8

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v13, v4

    check-cast v13, [F

    aget-short v4, v6, v11

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v14, v4

    check-cast v14, [F

    aget-short v0, v6, v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, [F

    aget-short v0, v6, v12

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, [F

    aget v0, v3, v8

    aget v1, v3, v11

    sub-float v3, v9, v0

    sub-float/2addr v9, v1

    mul-float v17, v9, v3

    mul-float v18, v9, v0

    mul-float v19, v1, v3

    mul-float v20, v1, v0

    move/from16 v10, p6

    :goto_2
    if-lt v8, v7, :cond_5

    goto/16 :goto_8

    :cond_5
    aget v0, v13, v8

    mul-float v0, v0, v17

    aget v1, v14, v8

    mul-float v1, v1, v18

    add-float/2addr v0, v1

    aget v1, v15, v8

    mul-float v1, v1, v19

    add-float/2addr v0, v1

    aget v1, v16, v8

    mul-float v1, v1, v20

    add-float/2addr v0, v1

    aput v0, v2, v10

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v0, v10, 0x1

    aget v1, v13, v8

    mul-float v1, v1, v17

    aget v3, v14, v8

    mul-float v3, v3, v18

    add-float/2addr v1, v3

    aget v3, v15, v8

    mul-float v3, v3, v19

    add-float/2addr v1, v3

    aget v3, v16, v8

    mul-float v3, v3, v20

    add-float/2addr v1, v3

    aput v1, v2, v0

    add-int/2addr v8, v11

    add-int/2addr v10, v5

    goto :goto_2

    :cond_6
    const/4 v13, 0x7

    const/4 v14, 0x6

    const/4 v15, 0x5

    const/4 v9, 0x4

    if-ne v4, v12, :cond_8

    aget-short v4, v6, v8

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v16, v4

    check-cast v16, [F

    aget-short v4, v6, v11

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v17, v4

    check-cast v17, [F

    aget-short v4, v6, v0

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v18, v4

    check-cast v18, [F

    aget-short v4, v6, v12

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v19, v4

    check-cast v19, [F

    aget-short v4, v6, v9

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v20, v4

    check-cast v20, [F

    aget-short v4, v6, v15

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v22, v4

    check-cast v22, [F

    aget-short v4, v6, v14

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v23, v4

    check-cast v23, [F

    aget-short v4, v6, v13

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v24, v1

    check-cast v24, [F

    aget v1, v3, v8

    aget v4, v3, v11

    aget v0, v3, v0

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v9, v3, v1

    sub-float v6, v3, v4

    sub-float/2addr v3, v0

    mul-float v12, v3, v6

    mul-float v25, v12, v9

    mul-float v26, v12, v1

    mul-float v3, v3, v4

    mul-float v27, v3, v9

    mul-float v28, v3, v1

    mul-float v6, v6, v0

    mul-float v29, v6, v9

    mul-float v30, v6, v1

    mul-float v0, v0, v4

    mul-float v31, v0, v9

    mul-float v32, v0, v1

    move/from16 v10, p6

    :goto_3
    if-lt v8, v7, :cond_7

    goto/16 :goto_8

    :cond_7
    aget v0, v16, v8

    mul-float v0, v0, v25

    aget v1, v17, v8

    mul-float v1, v1, v26

    add-float/2addr v0, v1

    aget v1, v18, v8

    mul-float v1, v1, v27

    add-float/2addr v0, v1

    aget v1, v19, v8

    mul-float v1, v1, v28

    add-float/2addr v0, v1

    aget v1, v20, v8

    mul-float v1, v1, v29

    add-float/2addr v0, v1

    aget v1, v22, v8

    mul-float v1, v1, v30

    add-float/2addr v0, v1

    aget v1, v23, v8

    mul-float v1, v1, v31

    add-float/2addr v0, v1

    aget v1, v24, v8

    mul-float v1, v1, v32

    add-float/2addr v0, v1

    aput v0, v2, v10

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v0, v10, 0x1

    aget v1, v16, v8

    mul-float v1, v1, v25

    aget v3, v17, v8

    mul-float v3, v3, v26

    add-float/2addr v1, v3

    aget v3, v18, v8

    mul-float v3, v3, v27

    add-float/2addr v1, v3

    aget v3, v19, v8

    mul-float v3, v3, v28

    add-float/2addr v1, v3

    aget v3, v20, v8

    mul-float v3, v3, v29

    add-float/2addr v1, v3

    aget v3, v22, v8

    mul-float v3, v3, v30

    add-float/2addr v1, v3

    aget v3, v23, v8

    mul-float v3, v3, v31

    add-float/2addr v1, v3

    aget v3, v24, v8

    mul-float v3, v3, v32

    add-float/2addr v1, v3

    aput v1, v2, v0

    add-int/2addr v8, v11

    add-int/2addr v10, v5

    goto :goto_3

    :cond_8
    if-ne v4, v9, :cond_a

    aget-short v4, v6, v8

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v16, v4

    check-cast v16, [F

    aget-short v4, v6, v11

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v17, v4

    check-cast v17, [F

    aget-short v4, v6, v0

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v18, v4

    check-cast v18, [F

    aget-short v4, v6, v12

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v19, v4

    check-cast v19, [F

    aget-short v4, v6, v9

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, [F

    aget-short v4, v6, v15

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v15, v4

    check-cast v15, [F

    aget-short v4, v6, v14

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v14, v4

    check-cast v14, [F

    aget-short v4, v6, v13

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v13, v4

    check-cast v13, [F

    const/16 v4, 0x8

    aget-short v4, v6, v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v20, v4

    check-cast v20, [F

    const/16 v4, 0x9

    aget-short v4, v6, v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v22, v4

    check-cast v22, [F

    const/16 v4, 0xa

    aget-short v4, v6, v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v23, v4

    check-cast v23, [F

    const/16 v4, 0xb

    aget-short v4, v6, v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v24, v4

    check-cast v24, [F

    const/16 v4, 0xc

    aget-short v4, v6, v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v25, v4

    check-cast v25, [F

    const/16 v4, 0xd

    aget-short v4, v6, v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v26, v4

    check-cast v26, [F

    const/16 v4, 0xe

    aget-short v4, v6, v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v27, v4

    check-cast v27, [F

    const/16 v4, 0xf

    aget-short v4, v6, v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v28, v1

    check-cast v28, [F

    aget v1, v3, v8

    aget v4, v3, v11

    aget v0, v3, v0

    aget v3, v3, v12

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v12, v6, v1

    sub-float v21, v6, v4

    sub-float v29, v6, v0

    sub-float/2addr v6, v3

    mul-float v30, v6, v29

    mul-float v31, v30, v21

    mul-float v32, v31, v12

    mul-float v31, v31, v1

    mul-float v30, v30, v4

    mul-float v33, v30, v12

    mul-float v30, v30, v1

    mul-float v6, v6, v0

    mul-float v34, v6, v21

    mul-float v35, v34, v12

    mul-float v34, v34, v1

    mul-float v6, v6, v4

    mul-float v36, v6, v12

    mul-float v37, v6, v1

    mul-float v29, v29, v3

    mul-float v6, v29, v21

    mul-float v38, v6, v12

    mul-float v39, v6, v1

    mul-float v29, v29, v4

    mul-float v40, v29, v12

    mul-float v29, v29, v1

    mul-float v3, v3, v0

    mul-float v21, v21, v3

    mul-float v0, v21, v12

    mul-float v41, v21, v1

    mul-float v3, v3, v4

    mul-float v12, v12, v3

    mul-float v42, v3, v1

    move/from16 v10, p6

    :goto_4
    if-lt v8, v7, :cond_9

    goto/16 :goto_8

    :cond_9
    aget v1, v16, v8

    mul-float v1, v1, v32

    aget v3, v17, v8

    mul-float v3, v3, v31

    add-float/2addr v1, v3

    aget v3, v18, v8

    mul-float v3, v3, v33

    add-float/2addr v1, v3

    aget v3, v19, v8

    mul-float v3, v3, v30

    add-float/2addr v1, v3

    aget v3, v9, v8

    mul-float v3, v3, v35

    add-float/2addr v1, v3

    aget v3, v15, v8

    mul-float v3, v3, v34

    add-float/2addr v1, v3

    aget v3, v14, v8

    mul-float v3, v3, v36

    add-float/2addr v1, v3

    aget v3, v13, v8

    mul-float v3, v3, v37

    add-float/2addr v1, v3

    aget v3, v20, v8

    mul-float v3, v3, v38

    add-float/2addr v1, v3

    aget v3, v22, v8

    mul-float v3, v3, v39

    add-float/2addr v1, v3

    aget v3, v23, v8

    mul-float v3, v3, v40

    add-float/2addr v1, v3

    aget v3, v24, v8

    mul-float v3, v3, v29

    add-float/2addr v1, v3

    aget v3, v25, v8

    mul-float v3, v3, v0

    add-float/2addr v1, v3

    aget v3, v26, v8

    mul-float v3, v3, v41

    add-float/2addr v1, v3

    aget v3, v27, v8

    mul-float v3, v3, v12

    add-float/2addr v1, v3

    aget v3, v28, v8

    mul-float v3, v3, v42

    add-float/2addr v1, v3

    aput v1, v2, v10

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v1, v10, 0x1

    aget v3, v16, v8

    mul-float v3, v3, v32

    aget v4, v17, v8

    mul-float v4, v4, v31

    add-float/2addr v3, v4

    aget v4, v18, v8

    mul-float v4, v4, v33

    add-float/2addr v3, v4

    aget v4, v19, v8

    mul-float v4, v4, v30

    add-float/2addr v3, v4

    aget v4, v9, v8

    mul-float v4, v4, v35

    add-float/2addr v3, v4

    aget v4, v15, v8

    mul-float v4, v4, v34

    add-float/2addr v3, v4

    aget v4, v14, v8

    mul-float v4, v4, v36

    add-float/2addr v3, v4

    aget v4, v13, v8

    mul-float v4, v4, v37

    add-float/2addr v3, v4

    aget v4, v20, v8

    mul-float v4, v4, v38

    add-float/2addr v3, v4

    aget v4, v22, v8

    mul-float v4, v4, v39

    add-float/2addr v3, v4

    aget v4, v23, v8

    mul-float v4, v4, v40

    add-float/2addr v3, v4

    aget v4, v24, v8

    mul-float v4, v4, v29

    add-float/2addr v3, v4

    aget v4, v25, v8

    mul-float v4, v4, v0

    add-float/2addr v3, v4

    aget v4, v26, v8

    mul-float v4, v4, v41

    add-float/2addr v3, v4

    aget v4, v27, v8

    mul-float v4, v4, v12

    add-float/2addr v3, v4

    aget v4, v28, v8

    mul-float v4, v4, v42

    add-float/2addr v3, v4

    aput v3, v2, v1

    add-int/2addr v8, v11

    add-int/2addr v10, v5

    goto/16 :goto_4

    :cond_a
    shl-int v0, v11, v4

    new-array v9, v0, [F

    const/4 v11, 0x0

    :goto_5
    if-lt v11, v0, :cond_e

    new-array v12, v0, [[F

    const/4 v3, 0x0

    :goto_6
    if-lt v3, v0, :cond_d

    move/from16 v11, p6

    const/4 v4, 0x0

    :goto_7
    if-lt v4, v7, :cond_b

    :goto_8
    return-void

    :cond_b
    add-int/lit8 v13, v4, 0x1

    const/4 v1, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x0

    :goto_9
    if-lt v1, v0, :cond_c

    add-int/lit8 v4, v4, 0x2

    aput v3, v2, v11

    add-int/lit8 v1, v11, 0x1

    aput v6, v2, v1

    add-int/2addr v11, v5

    goto :goto_7

    :cond_c
    aget v10, v9, v1

    aget-object v14, v12, v1

    aget v14, v14, v4

    mul-float v10, v10, v14

    add-float/2addr v3, v10

    aget v10, v9, v1

    aget-object v14, v12, v1

    aget v14, v14, v13

    mul-float v10, v10, v14

    add-float/2addr v6, v10

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_d
    aget-short v4, v6, v3

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    aput-object v4, v12, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_e
    move v14, v11

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    :goto_a
    if-lt v12, v4, :cond_f

    aput v13, v9, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    :cond_f
    rem-int/lit8 v15, v14, 0x2

    if-nez v15, :cond_10

    aget v15, v3, v12

    const/high16 v16, 0x3f800000    # 1.0f

    sub-float v15, v16, v15

    goto :goto_b

    :cond_10
    const/high16 v16, 0x3f800000    # 1.0f

    aget v15, v3, v12

    :goto_b
    mul-float v13, v13, v15

    div-int/lit8 v14, v14, 0x2

    add-int/lit8 v12, v12, 0x1

    goto :goto_a
.end method
