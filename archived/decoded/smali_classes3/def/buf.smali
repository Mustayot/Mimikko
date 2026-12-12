.class public Ldef/buf;
.super Ldef/buc;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/buf$a;
    }
.end annotation


# static fields
.field static e:[Z


# instance fields
.field a:I

.field b:I

.field c:Ldef/bvb;

.field d:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    new-array v0, v0, [Z

    sput-object v0, Ldef/buf;->e:[Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ldef/buc;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ldef/buf;->a:I

    iput v0, p0, Ldef/buf;->b:I

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/buf;->c:Ldef/bvb;

    iput-object v0, p0, Ldef/buf;->d:Ljava/util/ArrayList;

    return-void
.end method

.method public static a([F[FIII[FII)V
    .locals 31

    move/from16 v2, p6

    move/from16 v4, p7

    mul-int v3, p2, p4

    move/from16 v7, p3

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_0
    if-lt v7, v3, :cond_0

    return-void

    :cond_0
    aget v15, p0, v7

    add-int/lit8 v16, v7, 0x1

    aget v17, p0, v16

    int-to-float v5, v2

    mul-float v6, v15, v5

    int-to-float v0, v4

    move/from16 v19, v3

    mul-float v3, v17, v0

    move/from16 v20, v9

    const/16 v21, 0x1

    const/high16 v22, 0x3f800000    # 1.0f

    const/16 v18, 0x0

    cmpg-float v23, v6, v18

    if-ltz v23, :cond_3

    cmpg-float v23, v3, v18

    if-ltz v23, :cond_3

    cmpg-float v23, v5, v6

    if-lez v23, :cond_3

    cmpg-float v23, v0, v3

    if-gtz v23, :cond_1

    goto/16 :goto_2

    :cond_1
    float-to-int v0, v6

    int-to-float v5, v0

    sub-float/2addr v6, v5

    float-to-int v5, v3

    int-to-float v9, v5

    sub-float/2addr v3, v9

    add-int/lit8 v9, v2, 0x1

    mul-int v5, v5, v9

    add-int/2addr v0, v5

    const/4 v5, 0x2

    mul-int/lit8 v0, v0, 0x2

    add-float v5, v6, v3

    cmpg-float v5, v5, v22

    if-gez v5, :cond_2

    aget v5, p5, v0

    sub-float v22, v22, v6

    sub-float v22, v22, v3

    mul-float v5, v5, v22

    add-int/lit8 v15, v0, 0x2

    aget v15, p5, v15

    mul-float v15, v15, v6

    add-float/2addr v5, v15

    mul-int/lit8 v9, v9, 0x2

    add-int/2addr v9, v0

    aget v15, p5, v9

    mul-float v15, v15, v3

    add-float/2addr v5, v15

    aput v5, p1, v7

    add-int/lit8 v5, v0, 0x1

    aget v5, p5, v5

    mul-float v5, v5, v22

    add-int/lit8 v0, v0, 0x3

    aget v0, p5, v0

    mul-float v0, v0, v6

    add-float/2addr v5, v0

    add-int/lit8 v9, v9, 0x1

    aget v0, p5, v9

    mul-float v0, v0, v3

    add-float/2addr v5, v0

    aput v5, p1, v16

    goto :goto_1

    :cond_2
    mul-int/lit8 v9, v9, 0x2

    add-int/2addr v9, v0

    add-int/lit8 v5, v9, 0x2

    aget v5, p5, v5

    sub-float v15, v6, v22

    add-float/2addr v15, v3

    mul-float v5, v5, v15

    aget v17, p5, v9

    sub-float v6, v22, v6

    mul-float v17, v17, v6

    add-float v5, v5, v17

    add-int/lit8 v17, v0, 0x2

    aget v17, p5, v17

    sub-float v22, v22, v3

    mul-float v17, v17, v22

    add-float v5, v5, v17

    aput v5, p1, v7

    add-int/lit8 v3, v9, 0x3

    aget v3, p5, v3

    mul-float v3, v3, v15

    add-int/lit8 v9, v9, 0x1

    aget v5, p5, v9

    mul-float v5, v5, v6

    add-float/2addr v3, v5

    add-int/lit8 v0, v0, 0x3

    aget v0, p5, v0

    mul-float v0, v0, v22

    add-float/2addr v3, v0

    aput v3, p1, v16

    :goto_1
    move v5, v4

    move/from16 v9, v20

    const/4 v6, 0x0

    goto/16 :goto_9

    :cond_3
    :goto_2
    add-int/lit8 v9, v2, 0x1

    const/high16 v23, 0x3f000000    # 0.5f

    if-nez v8, :cond_4

    mul-int/lit8 v8, v9, 0x0

    add-int/lit8 v10, v8, 0x0

    const/4 v11, 0x2

    mul-int/lit8 v10, v10, 0x2

    aget v12, p5, v10

    add-int/2addr v8, v2

    mul-int/lit8 v8, v8, 0x2

    aget v13, p5, v8

    add-float/2addr v12, v13

    mul-int v13, v4, v9

    add-int/lit8 v14, v13, 0x0

    mul-int/lit8 v14, v14, 0x2

    aget v20, p5, v14

    add-float v12, v12, v20

    add-int/2addr v13, v2

    mul-int/lit8 v13, v13, 0x2

    aget v11, p5, v13

    add-float/2addr v12, v11

    const/high16 v11, 0x3e800000    # 0.25f

    mul-float v12, v12, v11

    add-int/lit8 v20, v10, 0x1

    aget v25, p5, v20

    add-int/lit8 v26, v8, 0x1

    aget v27, p5, v26

    add-float v25, v25, v27

    add-int/lit8 v27, v14, 0x1

    aget v28, p5, v27

    add-float v25, v25, v28

    add-int/lit8 v28, v13, 0x1

    aget v29, p5, v28

    add-float v25, v25, v29

    mul-float v25, v25, v11

    aget v11, p5, v13

    aget v10, p5, v10

    sub-float/2addr v11, v10

    aget v10, p5, v28

    aget v13, p5, v20

    sub-float/2addr v10, v13

    aget v8, p5, v8

    aget v13, p5, v14

    sub-float/2addr v8, v13

    aget v13, p5, v26

    aget v14, p5, v27

    sub-float/2addr v13, v14

    add-float v14, v11, v8

    mul-float v14, v14, v23

    add-float v20, v10, v13

    mul-float v20, v20, v23

    sub-float/2addr v11, v8

    mul-float v8, v11, v23

    sub-float/2addr v10, v13

    mul-float v10, v10, v23

    add-float v11, v14, v8

    mul-float v11, v11, v23

    sub-float v11, v12, v11

    add-float v12, v20, v10

    mul-float v12, v12, v23

    sub-float v12, v25, v12

    move v13, v10

    move v10, v12

    move/from16 v12, v20

    const/16 v20, 0x1

    goto :goto_3

    :cond_4
    move/from16 v30, v20

    move/from16 v20, v8

    move v8, v13

    move v13, v14

    move v14, v11

    move/from16 v11, v30

    :goto_3
    const/high16 v25, -0x40000000    # -2.0f

    cmpg-float v26, v25, v15

    if-gez v26, :cond_19

    const/high16 v26, 0x40400000    # 3.0f

    cmpg-float v27, v15, v26

    if-gez v27, :cond_19

    cmpg-float v27, v25, v17

    if-gez v27, :cond_19

    cmpg-float v27, v17, v26

    if-gez v27, :cond_19

    const/high16 v27, 0x40000000    # 2.0f

    const/16 v18, 0x0

    cmpg-float v28, v15, v18

    if-gtz v28, :cond_b

    cmpg-float v5, v17, v18

    if-gtz v5, :cond_6

    mul-int/lit8 v9, v9, 0x0

    const/4 v0, 0x0

    add-int/2addr v9, v0

    const/4 v0, 0x2

    mul-int/lit8 v9, v9, 0x2

    aget v0, p5, v9

    add-int/lit8 v9, v9, 0x1

    aget v3, p5, v9

    mul-float v5, v14, v27

    sub-float v5, v11, v5

    mul-float v6, v12, v27

    sub-float v6, v10, v6

    mul-float v9, v8, v27

    sub-float v21, v11, v9

    mul-float v27, v27, v13

    sub-float v24, v10, v27

    sub-float v9, v5, v9

    sub-float v26, v6, v27

    sub-float v15, v15, v25

    mul-float v15, v15, v23

    sub-float v17, v17, v25

    mul-float v17, v17, v23

    add-float v23, v15, v17

    cmpg-float v23, v23, v22

    if-gtz v23, :cond_5

    sub-float v21, v21, v9

    mul-float v21, v21, v15

    add-float v21, v9, v21

    sub-float/2addr v5, v9

    mul-float v5, v5, v17

    add-float v21, v21, v5

    aput v21, p1, v7

    sub-float v24, v24, v26

    mul-float v24, v24, v15

    add-float v24, v26, v24

    sub-float v6, v6, v26

    mul-float v6, v6, v17

    add-float v24, v24, v6

    aput v24, p1, v16

    :goto_4
    move v5, v4

    :goto_5
    const/4 v6, 0x0

    goto/16 :goto_8

    :cond_5
    sub-float/2addr v5, v0

    sub-float v9, v22, v15

    mul-float v5, v5, v9

    add-float/2addr v5, v0

    sub-float v21, v21, v0

    sub-float v22, v22, v17

    mul-float v21, v21, v22

    add-float v5, v5, v21

    aput v5, p1, v7

    sub-float/2addr v6, v3

    mul-float v6, v6, v9

    add-float/2addr v6, v3

    sub-float v24, v24, v3

    mul-float v24, v24, v22

    add-float v6, v6, v24

    aput v6, p1, v16

    goto :goto_4

    :cond_6
    cmpl-float v5, v17, v22

    if-ltz v5, :cond_8

    mul-int v0, v4, v9

    const/4 v3, 0x0

    add-int/2addr v0, v3

    const/4 v3, 0x2

    mul-int/lit8 v0, v0, 0x2

    aget v3, p5, v0

    add-int/lit8 v0, v0, 0x1

    aget v0, p5, v0

    mul-float v5, v14, v27

    sub-float v5, v11, v5

    mul-float v6, v8, v22

    add-float/2addr v6, v5

    mul-float v27, v27, v12

    sub-float v9, v10, v27

    mul-float v21, v13, v22

    add-float v21, v9, v21

    mul-float v24, v8, v26

    add-float v27, v11, v24

    mul-float v26, v26, v13

    add-float v28, v10, v26

    add-float v5, v5, v24

    add-float v9, v9, v26

    sub-float v15, v15, v25

    mul-float v15, v15, v23

    sub-float v17, v17, v22

    mul-float v17, v17, v23

    add-float v23, v15, v17

    cmpg-float v23, v23, v22

    if-gtz v23, :cond_7

    sub-float/2addr v3, v6

    mul-float v3, v3, v15

    add-float/2addr v3, v6

    sub-float/2addr v5, v6

    mul-float v5, v5, v17

    add-float/2addr v3, v5

    aput v3, p1, v7

    sub-float v0, v0, v21

    mul-float v0, v0, v15

    add-float v0, v21, v0

    sub-float v9, v9, v21

    mul-float v9, v9, v17

    add-float/2addr v0, v9

    aput v0, p1, v16

    goto :goto_4

    :cond_7
    sub-float v5, v5, v27

    sub-float v6, v22, v15

    mul-float v5, v5, v6

    add-float v5, v27, v5

    sub-float v3, v3, v27

    sub-float v22, v22, v17

    mul-float v3, v3, v22

    add-float/2addr v5, v3

    aput v5, p1, v7

    sub-float v9, v9, v28

    mul-float v9, v9, v6

    add-float v9, v28, v9

    sub-float v0, v0, v28

    mul-float v0, v0, v22

    add-float/2addr v9, v0

    aput v9, p1, v16

    goto/16 :goto_4

    :cond_8
    float-to-int v5, v3

    if-ne v5, v4, :cond_9

    add-int/lit8 v5, v4, -0x1

    :cond_9
    sub-float v15, v15, v25

    mul-float v15, v15, v23

    int-to-float v6, v5

    sub-float/2addr v3, v6

    div-float/2addr v6, v0

    add-int/lit8 v1, v5, 0x1

    int-to-float v4, v1

    div-float/2addr v4, v0

    mul-int v5, v5, v9

    const/4 v0, 0x0

    add-int/2addr v5, v0

    const/16 v17, 0x2

    mul-int/lit8 v5, v5, 0x2

    aget v23, p5, v5

    add-int/lit8 v5, v5, 0x1

    aget v5, p5, v5

    mul-int v1, v1, v9

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x2

    aget v0, p5, v1

    add-int/lit8 v1, v1, 0x1

    aget v1, p5, v1

    mul-float v9, v14, v27

    sub-float v9, v11, v9

    mul-float v17, v6, v8

    add-float v17, v9, v17

    mul-float v27, v27, v12

    sub-float v21, v10, v27

    mul-float v6, v6, v13

    add-float v6, v21, v6

    mul-float v24, v4, v8

    add-float v9, v9, v24

    mul-float v4, v4, v13

    add-float v21, v21, v4

    add-float v4, v15, v3

    cmpg-float v4, v4, v22

    if-gtz v4, :cond_a

    sub-float v23, v23, v17

    mul-float v23, v23, v15

    add-float v23, v17, v23

    sub-float v9, v9, v17

    mul-float v9, v9, v3

    add-float v23, v23, v9

    aput v23, p1, v7

    sub-float/2addr v5, v6

    mul-float v5, v5, v15

    add-float/2addr v5, v6

    sub-float v21, v21, v6

    mul-float v21, v21, v3

    add-float v5, v5, v21

    aput v5, p1, v16

    goto :goto_6

    :cond_a
    sub-float/2addr v9, v0

    sub-float v4, v22, v15

    mul-float v9, v9, v4

    add-float/2addr v9, v0

    sub-float v23, v23, v0

    sub-float v22, v22, v3

    mul-float v23, v23, v22

    add-float v9, v9, v23

    aput v9, p1, v7

    sub-float v21, v21, v1

    mul-float v21, v21, v4

    add-float v21, v1, v21

    sub-float/2addr v5, v1

    mul-float v5, v5, v22

    add-float v21, v21, v5

    aput v21, p1, v16

    goto :goto_6

    :cond_b
    cmpg-float v1, v22, v15

    if-gtz v1, :cond_12

    const/4 v1, 0x0

    cmpg-float v4, v17, v1

    if-gtz v4, :cond_d

    mul-int/lit8 v9, v9, 0x0

    add-int v0, v2, v9

    const/4 v1, 0x2

    mul-int/lit8 v0, v0, 0x2

    aget v1, p5, v0

    add-int/lit8 v0, v0, 0x1

    aget v0, p5, v0

    mul-float v3, v14, v26

    add-float/2addr v3, v11

    mul-float v26, v26, v12

    add-float v26, v10, v26

    mul-float v4, v14, v22

    add-float/2addr v4, v11

    mul-float v5, v8, v27

    sub-float/2addr v4, v5

    mul-float v6, v12, v22

    add-float/2addr v6, v10

    mul-float v27, v27, v13

    sub-float v6, v6, v27

    sub-float v5, v3, v5

    sub-float v9, v26, v27

    sub-float v15, v15, v22

    mul-float v15, v15, v23

    sub-float v17, v17, v25

    mul-float v17, v17, v23

    add-float v21, v15, v17

    cmpg-float v21, v21, v22

    if-gtz v21, :cond_c

    sub-float/2addr v5, v4

    mul-float v5, v5, v15

    add-float/2addr v5, v4

    sub-float/2addr v1, v4

    mul-float v1, v1, v17

    add-float/2addr v5, v1

    aput v5, p1, v7

    sub-float/2addr v9, v6

    mul-float v9, v9, v15

    add-float/2addr v9, v6

    sub-float/2addr v0, v6

    mul-float v0, v0, v17

    add-float/2addr v9, v0

    aput v9, p1, v16

    :goto_6
    move/from16 v5, p7

    goto/16 :goto_5

    :cond_c
    sub-float/2addr v1, v3

    sub-float v4, v22, v15

    mul-float v1, v1, v4

    add-float/2addr v1, v3

    sub-float/2addr v5, v3

    sub-float v22, v22, v17

    mul-float v5, v5, v22

    add-float/2addr v1, v5

    aput v1, p1, v7

    sub-float v0, v0, v26

    mul-float v0, v0, v4

    add-float v0, v26, v0

    sub-float v9, v9, v26

    mul-float v9, v9, v22

    add-float/2addr v0, v9

    aput v0, p1, v16

    goto :goto_6

    :cond_d
    cmpl-float v1, v17, v22

    if-ltz v1, :cond_f

    move/from16 v1, p7

    mul-int v0, v1, v9

    add-int/2addr v0, v2

    const/4 v3, 0x2

    mul-int/lit8 v0, v0, 0x2

    aget v3, p5, v0

    add-int/lit8 v0, v0, 0x1

    aget v0, p5, v0

    mul-float v4, v14, v26

    add-float/2addr v4, v11

    mul-float v5, v8, v22

    add-float/2addr v5, v4

    mul-float v6, v12, v26

    add-float/2addr v6, v10

    mul-float v9, v13, v22

    add-float/2addr v9, v6

    mul-float v21, v14, v22

    add-float v21, v11, v21

    mul-float v24, v8, v26

    add-float v21, v21, v24

    mul-float v25, v12, v22

    add-float v25, v10, v25

    mul-float v26, v26, v13

    add-float v25, v25, v26

    add-float v4, v4, v24

    add-float v6, v6, v26

    sub-float v15, v15, v22

    mul-float v15, v15, v23

    sub-float v17, v17, v22

    mul-float v17, v17, v23

    add-float v23, v15, v17

    cmpg-float v23, v23, v22

    if-gtz v23, :cond_e

    sub-float/2addr v5, v3

    mul-float v5, v5, v15

    add-float/2addr v5, v3

    sub-float v21, v21, v3

    mul-float v21, v21, v17

    add-float v5, v5, v21

    aput v5, p1, v7

    sub-float/2addr v9, v0

    mul-float v9, v9, v15

    add-float/2addr v9, v0

    sub-float v25, v25, v0

    mul-float v25, v25, v17

    add-float v9, v9, v25

    aput v9, p1, v16

    :goto_7
    move v5, v1

    goto/16 :goto_5

    :cond_e
    sub-float v21, v21, v4

    sub-float v0, v22, v15

    mul-float v21, v21, v0

    add-float v21, v4, v21

    sub-float/2addr v5, v4

    sub-float v22, v22, v17

    mul-float v5, v5, v22

    add-float v21, v21, v5

    aput v21, p1, v7

    sub-float v25, v25, v6

    mul-float v25, v25, v0

    add-float v25, v6, v25

    sub-float/2addr v9, v6

    mul-float v9, v9, v22

    add-float v25, v25, v9

    aput v25, p1, v16

    goto :goto_7

    :cond_f
    move/from16 v1, p7

    float-to-int v4, v3

    if-ne v4, v1, :cond_10

    add-int/lit8 v4, v1, -0x1

    :cond_10
    sub-float v15, v15, v22

    mul-float v15, v15, v23

    int-to-float v5, v4

    sub-float/2addr v3, v5

    div-float/2addr v5, v0

    add-int/lit8 v6, v4, 0x1

    int-to-float v1, v6

    div-float/2addr v1, v0

    mul-int v4, v4, v9

    add-int v0, v2, v4

    const/4 v4, 0x2

    mul-int/lit8 v0, v0, 0x2

    aget v17, p5, v0

    add-int/lit8 v0, v0, 0x1

    aget v0, p5, v0

    mul-int v6, v6, v9

    add-int/2addr v6, v2

    mul-int/lit8 v6, v6, 0x2

    aget v4, p5, v6

    add-int/lit8 v6, v6, 0x1

    aget v6, p5, v6

    mul-float v9, v14, v26

    add-float/2addr v9, v11

    mul-float v21, v5, v8

    add-float v21, v9, v21

    mul-float v26, v26, v12

    add-float v26, v10, v26

    mul-float v5, v5, v13

    add-float v5, v26, v5

    mul-float v23, v1, v8

    add-float v9, v9, v23

    mul-float v1, v1, v13

    add-float v26, v26, v1

    add-float v1, v15, v3

    cmpg-float v1, v1, v22

    if-gtz v1, :cond_11

    sub-float v21, v21, v17

    mul-float v21, v21, v15

    add-float v21, v17, v21

    sub-float v4, v4, v17

    mul-float v4, v4, v3

    add-float v21, v21, v4

    aput v21, p1, v7

    sub-float/2addr v5, v0

    mul-float v5, v5, v15

    add-float/2addr v5, v0

    sub-float/2addr v6, v0

    mul-float v6, v6, v3

    add-float/2addr v5, v6

    aput v5, p1, v16

    goto/16 :goto_6

    :cond_11
    sub-float/2addr v4, v9

    sub-float v0, v22, v15

    mul-float v4, v4, v0

    add-float/2addr v4, v9

    sub-float v21, v21, v9

    sub-float v22, v22, v3

    mul-float v21, v21, v22

    add-float v4, v4, v21

    aput v4, p1, v7

    sub-float v6, v6, v26

    mul-float v6, v6, v0

    add-float v6, v26, v6

    sub-float v5, v5, v26

    mul-float v5, v5, v22

    add-float/2addr v6, v5

    aput v6, p1, v16

    goto/16 :goto_6

    :cond_12
    const/4 v0, 0x0

    cmpg-float v1, v17, v0

    if-gtz v1, :cond_15

    float-to-int v1, v6

    if-ne v1, v2, :cond_13

    add-int/lit8 v1, v2, -0x1

    :cond_13
    int-to-float v3, v1

    sub-float/2addr v6, v3

    sub-float v17, v17, v25

    mul-float v17, v17, v23

    div-float/2addr v3, v5

    add-int/lit8 v4, v1, 0x1

    int-to-float v0, v4

    div-float/2addr v0, v5

    mul-int/lit8 v9, v9, 0x0

    add-int/2addr v1, v9

    const/4 v5, 0x2

    mul-int/lit8 v1, v1, 0x2

    aget v15, p5, v1

    add-int/lit8 v1, v1, 0x1

    aget v1, p5, v1

    add-int/2addr v4, v9

    mul-int/lit8 v4, v4, 0x2

    aget v5, p5, v4

    add-int/lit8 v4, v4, 0x1

    aget v4, p5, v4

    mul-float v9, v3, v14

    add-float/2addr v9, v11

    mul-float v18, v8, v27

    sub-float v9, v9, v18

    mul-float v3, v3, v12

    add-float/2addr v3, v10

    mul-float v27, v27, v13

    sub-float v3, v3, v27

    mul-float v21, v0, v14

    add-float v21, v11, v21

    sub-float v21, v21, v18

    mul-float v0, v0, v12

    add-float/2addr v0, v10

    sub-float v0, v0, v27

    add-float v18, v6, v17

    cmpg-float v18, v18, v22

    if-gtz v18, :cond_14

    sub-float v21, v21, v9

    mul-float v21, v21, v6

    add-float v21, v9, v21

    sub-float/2addr v15, v9

    mul-float v15, v15, v17

    add-float v21, v21, v15

    aput v21, p1, v7

    sub-float/2addr v0, v3

    mul-float v0, v0, v6

    add-float/2addr v0, v3

    sub-float/2addr v1, v3

    mul-float v1, v1, v17

    add-float/2addr v0, v1

    aput v0, p1, v16

    goto/16 :goto_6

    :cond_14
    sub-float/2addr v15, v5

    sub-float v3, v22, v6

    mul-float v15, v15, v3

    add-float/2addr v15, v5

    sub-float v21, v21, v5

    sub-float v22, v22, v17

    mul-float v21, v21, v22

    add-float v15, v15, v21

    aput v15, p1, v7

    sub-float/2addr v1, v4

    mul-float v1, v1, v3

    add-float/2addr v1, v4

    sub-float/2addr v0, v4

    mul-float v0, v0, v22

    add-float/2addr v1, v0

    aput v1, p1, v16

    goto/16 :goto_6

    :cond_15
    cmpl-float v0, v17, v22

    if-ltz v0, :cond_18

    float-to-int v0, v6

    if-ne v0, v2, :cond_16

    add-int/lit8 v0, v2, -0x1

    :cond_16
    int-to-float v1, v0

    sub-float/2addr v6, v1

    sub-float v17, v17, v22

    mul-float v17, v17, v23

    div-float/2addr v1, v5

    add-int/lit8 v3, v0, 0x1

    int-to-float v4, v3

    div-float/2addr v4, v5

    move/from16 v5, p7

    mul-int v9, v9, v5

    add-int/2addr v0, v9

    const/4 v15, 0x2

    mul-int/lit8 v0, v0, 0x2

    aget v18, p5, v0

    add-int/lit8 v0, v0, 0x1

    aget v0, p5, v0

    add-int/2addr v3, v9

    mul-int/lit8 v3, v3, 0x2

    aget v9, p5, v3

    add-int/lit8 v3, v3, 0x1

    aget v3, p5, v3

    mul-float v15, v1, v14

    add-float/2addr v15, v11

    mul-float v21, v8, v26

    add-float v15, v15, v21

    mul-float v1, v1, v12

    add-float/2addr v1, v10

    mul-float v26, v26, v13

    add-float v1, v1, v26

    mul-float v23, v4, v14

    add-float v23, v11, v23

    add-float v23, v23, v21

    mul-float v4, v4, v12

    add-float/2addr v4, v10

    add-float v4, v4, v26

    add-float v21, v6, v17

    cmpg-float v21, v21, v22

    if-gtz v21, :cond_17

    sub-float v9, v9, v18

    mul-float v9, v9, v6

    add-float v9, v18, v9

    sub-float v15, v15, v18

    mul-float v15, v15, v17

    add-float/2addr v9, v15

    aput v9, p1, v7

    sub-float/2addr v3, v0

    mul-float v3, v3, v6

    add-float/2addr v3, v0

    sub-float/2addr v1, v0

    mul-float v1, v1, v17

    add-float/2addr v3, v1

    aput v3, p1, v16

    goto/16 :goto_5

    :cond_17
    sub-float v15, v15, v23

    sub-float v0, v22, v6

    mul-float v15, v15, v0

    add-float v15, v23, v15

    sub-float v9, v9, v23

    sub-float v22, v22, v17

    mul-float v9, v9, v22

    add-float/2addr v15, v9

    aput v15, p1, v7

    sub-float/2addr v1, v4

    mul-float v1, v1, v0

    add-float/2addr v1, v4

    sub-float/2addr v3, v4

    mul-float v3, v3, v22

    add-float/2addr v1, v3

    aput v1, p1, v16

    goto/16 :goto_5

    :cond_18
    move/from16 v5, p7

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "error calc : %.4f , %.4f\t\t\t\t\t@@BDBoxGrid\n"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v6, 0x0

    aput-object v4, v3, v6

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v3, v21

    invoke-virtual {v0, v1, v3}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    goto :goto_8

    :cond_19
    move v5, v4

    const/4 v6, 0x0

    mul-float v0, v15, v14

    add-float/2addr v0, v11

    mul-float v1, v17, v8

    add-float/2addr v0, v1

    aput v0, p1, v7

    mul-float v15, v15, v12

    add-float/2addr v15, v10

    mul-float v17, v17, v13

    add-float v15, v15, v17

    aput v15, p1, v16

    :goto_8
    move v9, v11

    move v11, v14

    move v14, v13

    move v13, v8

    move/from16 v8, v20

    :goto_9
    add-int v7, v7, p4

    move v4, v5

    move/from16 v3, v19

    goto/16 :goto_0
.end method


# virtual methods
.method public a(Ljp/live2d/b;)Ldef/buh;
    .locals 3

    new-instance p1, Ldef/buf$a;

    invoke-direct {p1, p0, p0}, Ldef/buf$a;-><init>(Ldef/buf;Ldef/buf;)V

    iget v0, p0, Ldef/buf;->a:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Ldef/buf;->b:I

    add-int/lit8 v1, v1, 0x1

    mul-int v0, v0, v1

    iget-object v1, p1, Ldef/buf$a;->dMv:[F

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iput-object v2, p1, Ldef/buf$a;->dMv:[F

    :cond_0
    mul-int/lit8 v0, v0, 0x2

    new-array v1, v0, [F

    iput-object v1, p1, Ldef/buf$a;->dMv:[F

    iget-object v1, p1, Ldef/buf$a;->c:[F

    if-eqz v1, :cond_1

    iput-object v2, p1, Ldef/buf$a;->c:[F

    :cond_1
    invoke-virtual {p0}, Ldef/buf;->f()Z

    move-result v1

    if-eqz v1, :cond_2

    new-array v0, v0, [F

    iput-object v0, p1, Ldef/buf$a;->c:[F

    goto :goto_0

    :cond_2
    iput-object v2, p1, Ldef/buf$a;->c:[F

    :goto_0
    return-object p1
.end method

.method public a()V
    .locals 1

    new-instance v0, Ldef/bvb;

    invoke-direct {v0}, Ldef/bvb;-><init>()V

    iput-object v0, p0, Ldef/buf;->c:Ldef/bvb;

    iget-object v0, p0, Ldef/buf;->c:Ldef/bvb;

    invoke-virtual {v0}, Ldef/bvb;->a()V

    return-void
.end method

.method public a(Ljp/live2d/b;Ldef/buh;)V
    .locals 11

    move-object v0, p2

    check-cast v0, Ldef/buf$a;

    iget-object v1, p0, Ldef/buf;->c:Ldef/bvb;

    invoke-virtual {v1, p1}, Ldef/bvb;->a(Ljp/live2d/b;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Ldef/buf;->c()I

    move-result v5

    sget-object v1, Ldef/buf;->e:[Z

    const/4 v10, 0x0

    aput-boolean v10, v1, v10

    iget-object v3, p0, Ldef/buf;->c:Ldef/bvb;

    iget-object v6, p0, Ldef/buf;->d:Ljava/util/ArrayList;

    iget-object v7, v0, Ldef/buf$a;->dMv:[F

    const/4 v8, 0x0

    const/4 v9, 0x2

    move-object v2, p1

    move-object v4, v1

    invoke-static/range {v2 .. v9}, Ldef/bvn;->a(Ljp/live2d/b;Ldef/bvb;[ZILjava/util/ArrayList;[FII)V

    aget-boolean v0, v1, v10

    invoke-virtual {p2, v0}, Ldef/buh;->b(Z)V

    iget-object v0, p0, Ldef/buf;->c:Ldef/bvb;

    invoke-virtual {p0, p1, v0, p2, v1}, Ldef/buf;->a(Ljp/live2d/b;Ldef/bvb;Ldef/buh;[Z)V

    return-void
.end method

.method public a(Ljp/live2d/b;Ldef/buh;[F[FIII)V
    .locals 8

    sget-boolean v0, Ljp/live2d/Live2D;->dLC:Z

    if-eqz v0, :cond_1

    check-cast p2, Ldef/buf$a;

    iget-object p1, p2, Ldef/buf$a;->c:[F

    if-eqz p1, :cond_0

    iget-object p1, p2, Ldef/buf$a;->c:[F

    :goto_0
    move-object v5, p1

    goto :goto_1

    :cond_0
    iget-object p1, p2, Ldef/buf$a;->dMv:[F

    goto :goto_0

    :goto_1
    iget v6, p0, Ldef/buf;->a:I

    iget v7, p0, Ldef/buf;->b:I

    move-object v0, p3

    move-object v1, p4

    move v2, p5

    move v3, p6

    move v4, p7

    invoke-static/range {v0 .. v7}, Ldef/buf;->a([F[FIII[FII)V

    goto :goto_2

    :cond_1
    invoke-virtual/range {p0 .. p7}, Ldef/buf;->b(Ljp/live2d/b;Ldef/buh;[F[FIII)V

    :goto_2
    return-void
.end method

.method public b()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public b(Ljp/live2d/b;Ldef/buh;)V
    .locals 12

    check-cast p2, Ldef/buf$a;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ldef/buf$a;->a(Z)V

    invoke-virtual {p0}, Ldef/buf;->f()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p2}, Ldef/buf$a;->aLy()F

    move-result p1

    invoke-virtual {p2, p1}, Ldef/buf$a;->bz(F)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ldef/buf;->d()Ldef/buo;

    move-result-object v1

    iget v2, p2, Ldef/buf$a;->a:I

    const/4 v3, -0x2

    if-ne v2, v3, :cond_1

    invoke-virtual {p1, v1}, Ljp/live2d/b;->d(Ldef/buo;)I

    move-result v2

    iput v2, p2, Ldef/buf$a;->a:I

    :cond_1
    iget v2, p2, Ldef/buf$a;->a:I

    const/4 v3, 0x0

    if-gez v2, :cond_3

    sget-boolean p1, Ljp/live2d/Live2D;->dLw:Z

    if-eqz p1, :cond_2

    const-string p1, "Not supported base :: %s"

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v1, v0, v3

    invoke-static {p1, v0}, Ldef/bvi;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    invoke-virtual {p2, v3}, Ldef/buf$a;->a(Z)V

    goto :goto_0

    :cond_3
    iget v1, p2, Ldef/buf$a;->a:I

    invoke-virtual {p1, v1}, Ljp/live2d/b;->qX(I)Ldef/buc;

    move-result-object v4

    iget v1, p2, Ldef/buf$a;->a:I

    invoke-virtual {p1, v1}, Ljp/live2d/b;->ra(I)Ldef/buh;

    move-result-object v6

    if-eqz v4, :cond_2

    invoke-virtual {v6}, Ldef/buh;->a()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v6}, Ldef/buh;->e()F

    move-result v1

    invoke-virtual {p2, v1}, Ldef/buf$a;->a(F)V

    invoke-virtual {v6}, Ldef/buh;->aLz()F

    move-result v1

    invoke-virtual {p2}, Ldef/buf$a;->aLy()F

    move-result v2

    mul-float v1, v1, v2

    invoke-virtual {p2, v1}, Ldef/buf$a;->bz(F)V

    iget-object v7, p2, Ldef/buf$a;->dMv:[F

    iget-object v8, p2, Ldef/buf$a;->c:[F

    invoke-virtual {p0}, Ldef/buf;->c()I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x2

    move-object v5, p1

    invoke-virtual/range {v4 .. v11}, Ldef/buc;->a(Ljp/live2d/b;Ldef/buh;[F[FIII)V

    invoke-virtual {p2, v0}, Ldef/buf$a;->a(Z)V

    :goto_0
    return-void
.end method

.method public b(Ljp/live2d/b;Ldef/buh;[F[FIII)V
    .locals 14

    move-object v0, p0

    move-object/from16 v1, p2

    check-cast v1, Ldef/buf$a;

    iget v2, v0, Ldef/buf;->a:I

    iget v3, v0, Ldef/buf;->b:I

    mul-int v4, p5, p7

    iget-object v5, v1, Ldef/buf$a;->c:[F

    if-eqz v5, :cond_0

    iget-object v1, v1, Ldef/buf$a;->c:[F

    goto :goto_0

    :cond_0
    iget-object v1, v1, Ldef/buf$a;->dMv:[F

    :goto_0
    move/from16 v5, p6

    :goto_1
    if-lt v5, v4, :cond_1

    return-void

    :cond_1
    sget-boolean v6, Ljp/live2d/Live2D;->dLB:Z

    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v6, :cond_8

    aget v6, p3, v5

    add-int/lit8 v8, v5, 0x1

    aget v8, p3, v8

    const/4 v9, 0x0

    cmpg-float v10, v6, v9

    if-gez v10, :cond_2

    const/4 v6, 0x0

    goto :goto_2

    :cond_2
    cmpl-float v10, v6, v7

    if-lez v10, :cond_3

    const/high16 v6, 0x3f800000    # 1.0f

    :cond_3
    :goto_2
    cmpg-float v10, v8, v9

    if-gez v10, :cond_4

    const/4 v8, 0x0

    goto :goto_3

    :cond_4
    cmpl-float v9, v8, v7

    if-lez v9, :cond_5

    const/high16 v8, 0x3f800000    # 1.0f

    :cond_5
    :goto_3
    int-to-float v9, v2

    mul-float v6, v6, v9

    int-to-float v9, v3

    mul-float v8, v8, v9

    float-to-int v9, v6

    float-to-int v10, v8

    add-int/lit8 v11, v2, -0x1

    if-le v9, v11, :cond_6

    move v9, v11

    :cond_6
    add-int/lit8 v11, v3, -0x1

    if-le v10, v11, :cond_7

    move v10, v11

    :cond_7
    int-to-float v11, v9

    sub-float/2addr v6, v11

    goto :goto_4

    :cond_8
    aget v6, p3, v5

    int-to-float v8, v2

    mul-float v6, v6, v8

    add-int/lit8 v8, v5, 0x1

    aget v8, p3, v8

    int-to-float v9, v3

    mul-float v8, v8, v9

    float-to-int v9, v6

    int-to-float v10, v9

    sub-float/2addr v6, v10

    float-to-int v10, v8

    :goto_4
    int-to-float v11, v10

    sub-float/2addr v8, v11

    add-int/lit8 v11, v2, 0x1

    mul-int v10, v10, v11

    add-int/2addr v9, v10

    mul-int/lit8 v9, v9, 0x2

    add-float v10, v6, v8

    cmpg-float v10, v10, v7

    if-gez v10, :cond_9

    aget v10, v1, v9

    sub-float/2addr v7, v6

    sub-float/2addr v7, v8

    mul-float v10, v10, v7

    add-int/lit8 v11, v9, 0x2

    aget v11, v1, v11

    mul-float v11, v11, v6

    add-float/2addr v10, v11

    add-int/lit8 v11, v2, 0x1

    mul-int/lit8 v11, v11, 0x2

    add-int/2addr v11, v9

    aget v12, v1, v11

    mul-float v12, v12, v8

    add-float/2addr v10, v12

    aput v10, p4, v5

    add-int/lit8 v10, v5, 0x1

    add-int/lit8 v12, v9, 0x1

    aget v12, v1, v12

    mul-float v12, v12, v7

    add-int/lit8 v9, v9, 0x3

    aget v7, v1, v9

    mul-float v7, v7, v6

    add-float/2addr v12, v7

    add-int/lit8 v11, v11, 0x1

    aget v6, v1, v11

    mul-float v6, v6, v8

    add-float/2addr v12, v6

    aput v12, p4, v10

    goto :goto_5

    :cond_9
    add-int/lit8 v10, v2, 0x1

    mul-int/lit8 v10, v10, 0x2

    add-int/2addr v10, v9

    add-int/lit8 v11, v10, 0x2

    aget v11, v1, v11

    sub-float v12, v6, v7

    add-float/2addr v12, v8

    mul-float v11, v11, v12

    aget v13, v1, v10

    sub-float v6, v7, v6

    mul-float v13, v13, v6

    add-float/2addr v11, v13

    add-int/lit8 v13, v9, 0x2

    aget v13, v1, v13

    sub-float/2addr v7, v8

    mul-float v13, v13, v7

    add-float/2addr v11, v13

    aput v11, p4, v5

    add-int/lit8 v8, v5, 0x1

    add-int/lit8 v11, v10, 0x3

    aget v11, v1, v11

    mul-float v11, v11, v12

    add-int/lit8 v10, v10, 0x1

    aget v10, v1, v10

    mul-float v10, v10, v6

    add-float/2addr v11, v10

    add-int/lit8 v9, v9, 0x3

    aget v6, v1, v9

    mul-float v6, v6, v7

    add-float/2addr v11, v6

    aput v11, p4, v8

    :goto_5
    add-int v5, v5, p7

    goto/16 :goto_1
.end method

.method public c()I
    .locals 2

    iget v0, p0, Ldef/buf;->a:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Ldef/buf;->b:I

    add-int/lit8 v1, v1, 0x1

    mul-int v0, v0, v1

    return v0
.end method

.method public readV2(Ldef/but;)V
    .locals 1

    invoke-super {p0, p1}, Ldef/buc;->readV2(Ldef/but;)V

    invoke-virtual {p1}, Ldef/but;->e()I

    move-result v0

    iput v0, p0, Ldef/buf;->b:I

    invoke-virtual {p1}, Ldef/but;->e()I

    move-result v0

    iput v0, p0, Ldef/buf;->a:I

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bvb;

    iput-object v0, p0, Ldef/buf;->c:Ldef/bvb;

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iput-object v0, p0, Ldef/buf;->d:Ljava/util/ArrayList;

    invoke-super {p0, p1}, Ldef/buc;->a(Ldef/but;)V

    return-void
.end method
