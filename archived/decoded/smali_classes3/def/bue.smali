.class public Ldef/bue;
.super Ldef/buc;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bue$a;
    }
.end annotation


# static fields
.field static c:[F

.field static d:[F

.field static e:[F

.field static f:[F

.field static g:[F

.field static h:[F

.field static i:[Z

.field static final synthetic j:Z


# instance fields
.field a:Ldef/bvb;

.field b:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-class v0, Ldef/bue;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    sput-boolean v0, Ldef/bue;->j:Z

    const/4 v0, 0x2

    new-array v2, v0, [F

    sput-object v2, Ldef/bue;->c:[F

    new-array v2, v0, [F

    sput-object v2, Ldef/bue;->d:[F

    new-array v2, v0, [F

    sput-object v2, Ldef/bue;->e:[F

    new-array v2, v0, [F

    sput-object v2, Ldef/bue;->f:[F

    new-array v2, v0, [F

    sput-object v2, Ldef/bue;->g:[F

    new-array v0, v0, [F

    sput-object v0, Ldef/bue;->h:[F

    new-array v0, v1, [Z

    sput-object v0, Ldef/bue;->i:[Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ldef/buc;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/bue;->a:Ldef/bvb;

    iput-object v0, p0, Ldef/bue;->b:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public a(Ljp/live2d/b;)Ldef/buh;
    .locals 1

    new-instance p1, Ldef/bue$a;

    invoke-direct {p1, p0, p0}, Ldef/bue$a;-><init>(Ldef/bue;Ldef/bue;)V

    new-instance v0, Ldef/bud;

    invoke-direct {v0}, Ldef/bud;-><init>()V

    iput-object v0, p1, Ldef/bue$a;->dMs:Ldef/bud;

    invoke-virtual {p0}, Ldef/bue;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ldef/bud;

    invoke-direct {v0}, Ldef/bud;-><init>()V

    iput-object v0, p1, Ldef/bue$a;->dMt:Ldef/bud;

    :cond_0
    return-object p1
.end method

.method public a()V
    .locals 1

    new-instance v0, Ldef/bvb;

    invoke-direct {v0}, Ldef/bvb;-><init>()V

    iput-object v0, p0, Ldef/bue;->a:Ldef/bvb;

    iget-object v0, p0, Ldef/bue;->a:Ldef/bvb;

    invoke-virtual {v0}, Ldef/bvb;->a()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/bue;->b:Ljava/util/ArrayList;

    return-void
.end method

.method a(Ljp/live2d/b;Ldef/buc;Ldef/buh;[F[F[F)V
    .locals 22

    sget-boolean v3, Ldef/bue;->j:Z

    if-nez v3, :cond_1

    invoke-virtual/range {p3 .. p3}, Ldef/buh;->aLx()Ldef/buc;

    move-result-object v3

    move-object/from16 v12, p2

    if-ne v12, v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    move-object/from16 v12, p2

    :goto_0
    sget-object v3, Ldef/bue;->f:[F

    sget-object v4, Ldef/bue;->f:[F

    const/4 v13, 0x0

    aget v5, p4, v13

    aput v5, v4, v13

    sget-object v4, Ldef/bue;->f:[F

    const/4 v14, 0x1

    aget v5, p4, v14

    aput v5, v4, v14

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x2

    move-object/from16 v4, p2

    move-object/from16 v5, p1

    move-object/from16 v6, p3

    move-object v7, v3

    move-object v8, v3

    invoke-virtual/range {v4 .. v11}, Ldef/buc;->a(Ljp/live2d/b;Ldef/buh;[F[FIII)V

    sget-object v15, Ldef/bue;->g:[F

    sget-object v16, Ldef/bue;->h:[F

    const/16 v11, 0xa

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    :goto_1
    if-lt v10, v11, :cond_3

    sget-boolean v0, Ljp/live2d/Live2D;->dLw:Z

    if-eqz v0, :cond_2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "failed to transform BDAffine\uff3cn"

    new-array v2, v13, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    :cond_2
    return-void

    :cond_3
    aget v4, p4, v13

    aget v5, p5, v13

    mul-float v5, v5, v9

    add-float/2addr v4, v5

    aput v4, v16, v13

    aget v4, p4, v14

    aget v5, p5, v14

    mul-float v5, v5, v9

    add-float/2addr v4, v5

    aput v4, v16, v14

    const/16 v17, 0x1

    const/16 v18, 0x0

    const/16 v19, 0x2

    move-object/from16 v4, p2

    move-object/from16 v5, p1

    move-object/from16 v6, p3

    move-object/from16 v7, v16

    move-object v8, v15

    move/from16 v20, v9

    move/from16 v9, v17

    move/from16 v17, v10

    move/from16 v10, v18

    const/16 v18, 0xa

    move/from16 v11, v19

    invoke-virtual/range {v4 .. v11}, Ldef/buc;->a(Ljp/live2d/b;Ldef/buh;[F[FIII)V

    aget v4, v15, v13

    aget v5, v3, v13

    sub-float/2addr v4, v5

    aput v4, v15, v13

    aget v4, v15, v14

    aget v5, v3, v14

    sub-float/2addr v4, v5

    aput v4, v15, v14

    aget v4, v15, v13

    const/16 v19, 0x0

    cmpl-float v4, v4, v19

    if-nez v4, :cond_7

    aget v4, v15, v14

    cmpl-float v4, v4, v19

    if-eqz v4, :cond_4

    goto :goto_3

    :cond_4
    aget v4, p4, v13

    aget v5, p5, v13

    move/from16 v11, v20

    mul-float v9, v11, v5

    sub-float/2addr v4, v9

    aput v4, v16, v13

    aget v4, p4, v14

    aget v5, p5, v14

    mul-float v9, v11, v5

    sub-float/2addr v4, v9

    aput v4, v16, v14

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/16 v20, 0x2

    move-object/from16 v4, p2

    move-object/from16 v5, p1

    move-object/from16 v6, p3

    move-object/from16 v7, v16

    move-object v8, v15

    move/from16 v21, v11

    move/from16 v11, v20

    invoke-virtual/range {v4 .. v11}, Ldef/buc;->a(Ljp/live2d/b;Ldef/buh;[F[FIII)V

    aget v4, v15, v13

    aget v5, v3, v13

    sub-float/2addr v4, v5

    aput v4, v15, v13

    aget v4, v15, v14

    aget v5, v3, v14

    sub-float/2addr v4, v5

    aput v4, v15, v14

    aget v4, v15, v13

    cmpl-float v4, v4, v19

    if-nez v4, :cond_6

    aget v4, v15, v14

    cmpl-float v4, v4, v19

    if-eqz v4, :cond_5

    goto :goto_2

    :cond_5
    move/from16 v4, v21

    float-to-double v4, v4

    const-wide v6, 0x3fb999999999999aL    # 0.1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    double-to-float v9, v4

    add-int/lit8 v10, v17, 0x1

    const/16 v11, 0xa

    goto/16 :goto_1

    :cond_6
    :goto_2
    aget v0, v15, v13

    neg-float v0, v0

    aput v0, v15, v13

    aget v0, v15, v13

    neg-float v0, v0

    aput v0, v15, v13

    aget v0, v15, v13

    aput v0, p6, v13

    aget v0, v15, v14

    aput v0, p6, v14

    return-void

    :cond_7
    :goto_3
    aget v0, v15, v13

    aput v0, p6, v13

    aget v0, v15, v14

    aput v0, p6, v14

    return-void
.end method

.method public a(Ljp/live2d/b;Ldef/buh;)V
    .locals 77

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    sget-boolean v3, Ldef/bue;->j:Z

    if-nez v3, :cond_1

    invoke-virtual/range {p2 .. p2}, Ldef/buh;->aLx()Ldef/buc;

    move-result-object v3

    if-ne v0, v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    :cond_1
    :goto_0
    move-object v3, v2

    check-cast v3, Ldef/bue$a;

    iget-object v4, v0, Ldef/bue;->a:Ldef/bvb;

    invoke-virtual {v4, v1}, Ldef/bvb;->a(Ljp/live2d/b;)Z

    move-result v4

    if-nez v4, :cond_2

    return-void

    :cond_2
    sget-object v4, Ldef/bue;->i:[Z

    const/4 v5, 0x0

    aput-boolean v5, v4, v5

    iget-object v6, v0, Ldef/bue;->a:Ldef/bvb;

    invoke-virtual {v6, v1, v4}, Ldef/bvb;->a(Ljp/live2d/b;[Z)I

    move-result v6

    aget-boolean v7, v4, v5

    invoke-virtual {v2, v7}, Ldef/buh;->b(Z)V

    iget-object v7, v0, Ldef/bue;->a:Ldef/bvb;

    invoke-virtual {v0, v1, v7, v2, v4}, Ldef/bue;->a(Ljp/live2d/b;Ldef/bvb;Ldef/buh;[Z)V

    invoke-virtual/range {p1 .. p1}, Ljp/live2d/b;->aLt()[S

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Ljp/live2d/b;->aLu()[F

    move-result-object v1

    iget-object v4, v0, Ldef/bue;->a:Ldef/bvb;

    invoke-virtual {v4, v2, v1, v6}, Ldef/bvb;->a([S[FI)V

    if-gtz v6, :cond_3

    iget-object v1, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v4, v2, v5

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bud;

    iget-object v4, v3, Ldef/bue$a;->dMs:Ldef/bud;

    invoke-virtual {v4, v1}, Ldef/bud;->a(Ldef/bud;)V

    :goto_1
    move-object v10, v0

    move-object/from16 v17, v2

    move-object v0, v3

    goto/16 :goto_6

    :cond_3
    const/4 v4, 0x1

    if-ne v6, v4, :cond_4

    iget-object v6, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v7, v2, v5

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/bud;

    iget-object v7, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v4, v2, v4

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/bud;

    aget v1, v1, v5

    iget-object v7, v3, Ldef/bue$a;->dMs:Ldef/bud;

    iget v8, v6, Ldef/bud;->a:F

    iget v9, v4, Ldef/bud;->a:F

    iget v10, v6, Ldef/bud;->a:F

    sub-float/2addr v9, v10

    mul-float v9, v9, v1

    add-float/2addr v8, v9

    iput v8, v7, Ldef/bud;->a:F

    iget-object v7, v3, Ldef/bue$a;->dMs:Ldef/bud;

    iget v8, v6, Ldef/bud;->b:F

    iget v9, v4, Ldef/bud;->b:F

    iget v10, v6, Ldef/bud;->b:F

    sub-float/2addr v9, v10

    mul-float v9, v9, v1

    add-float/2addr v8, v9

    iput v8, v7, Ldef/bud;->b:F

    iget-object v7, v3, Ldef/bue$a;->dMs:Ldef/bud;

    iget v8, v6, Ldef/bud;->c:F

    iget v9, v4, Ldef/bud;->c:F

    iget v10, v6, Ldef/bud;->c:F

    sub-float/2addr v9, v10

    mul-float v9, v9, v1

    add-float/2addr v8, v9

    iput v8, v7, Ldef/bud;->c:F

    iget-object v7, v3, Ldef/bue$a;->dMs:Ldef/bud;

    iget v8, v6, Ldef/bud;->d:F

    iget v9, v4, Ldef/bud;->d:F

    iget v10, v6, Ldef/bud;->d:F

    sub-float/2addr v9, v10

    mul-float v9, v9, v1

    add-float/2addr v8, v9

    iput v8, v7, Ldef/bud;->d:F

    iget-object v7, v3, Ldef/bue$a;->dMs:Ldef/bud;

    iget v8, v6, Ldef/bud;->e:F

    iget v4, v4, Ldef/bud;->e:F

    iget v6, v6, Ldef/bud;->e:F

    sub-float/2addr v4, v6

    mul-float v4, v4, v1

    add-float/2addr v8, v4

    iput v8, v7, Ldef/bud;->e:F

    goto :goto_1

    :cond_4
    const/4 v7, 0x3

    const/4 v8, 0x2

    if-ne v6, v8, :cond_5

    iget-object v6, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v9, v2, v5

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/bud;

    iget-object v9, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v10, v2, v4

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldef/bud;

    iget-object v10, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v8, v2, v8

    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldef/bud;

    iget-object v10, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v7, v2, v7

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/bud;

    aget v10, v1, v5

    aget v1, v1, v4

    iget v4, v6, Ldef/bud;->a:F

    iget v11, v9, Ldef/bud;->a:F

    iget v12, v6, Ldef/bud;->a:F

    sub-float/2addr v11, v12

    mul-float v11, v11, v10

    add-float/2addr v4, v11

    iget v11, v8, Ldef/bud;->a:F

    iget v12, v7, Ldef/bud;->a:F

    iget v13, v8, Ldef/bud;->a:F

    sub-float/2addr v12, v13

    mul-float v12, v12, v10

    add-float/2addr v11, v12

    iget-object v12, v3, Ldef/bue$a;->dMs:Ldef/bud;

    sub-float/2addr v11, v4

    mul-float v11, v11, v1

    add-float/2addr v4, v11

    iput v4, v12, Ldef/bud;->a:F

    iget v4, v6, Ldef/bud;->b:F

    iget v11, v9, Ldef/bud;->b:F

    iget v12, v6, Ldef/bud;->b:F

    sub-float/2addr v11, v12

    mul-float v11, v11, v10

    add-float/2addr v4, v11

    iget v11, v8, Ldef/bud;->b:F

    iget v12, v7, Ldef/bud;->b:F

    iget v13, v8, Ldef/bud;->b:F

    sub-float/2addr v12, v13

    mul-float v12, v12, v10

    add-float/2addr v11, v12

    iget-object v12, v3, Ldef/bue$a;->dMs:Ldef/bud;

    sub-float/2addr v11, v4

    mul-float v11, v11, v1

    add-float/2addr v4, v11

    iput v4, v12, Ldef/bud;->b:F

    iget v4, v6, Ldef/bud;->c:F

    iget v11, v9, Ldef/bud;->c:F

    iget v12, v6, Ldef/bud;->c:F

    sub-float/2addr v11, v12

    mul-float v11, v11, v10

    add-float/2addr v4, v11

    iget v11, v8, Ldef/bud;->c:F

    iget v12, v7, Ldef/bud;->c:F

    iget v13, v8, Ldef/bud;->c:F

    sub-float/2addr v12, v13

    mul-float v12, v12, v10

    add-float/2addr v11, v12

    iget-object v12, v3, Ldef/bue$a;->dMs:Ldef/bud;

    sub-float/2addr v11, v4

    mul-float v11, v11, v1

    add-float/2addr v4, v11

    iput v4, v12, Ldef/bud;->c:F

    iget v4, v6, Ldef/bud;->d:F

    iget v11, v9, Ldef/bud;->d:F

    iget v12, v6, Ldef/bud;->d:F

    sub-float/2addr v11, v12

    mul-float v11, v11, v10

    add-float/2addr v4, v11

    iget v11, v8, Ldef/bud;->d:F

    iget v12, v7, Ldef/bud;->d:F

    iget v13, v8, Ldef/bud;->d:F

    sub-float/2addr v12, v13

    mul-float v12, v12, v10

    add-float/2addr v11, v12

    iget-object v12, v3, Ldef/bue$a;->dMs:Ldef/bud;

    sub-float/2addr v11, v4

    mul-float v11, v11, v1

    add-float/2addr v4, v11

    iput v4, v12, Ldef/bud;->d:F

    iget v4, v6, Ldef/bud;->e:F

    iget v9, v9, Ldef/bud;->e:F

    iget v6, v6, Ldef/bud;->e:F

    sub-float/2addr v9, v6

    mul-float v9, v9, v10

    add-float/2addr v4, v9

    iget v6, v8, Ldef/bud;->e:F

    iget v7, v7, Ldef/bud;->e:F

    iget v8, v8, Ldef/bud;->e:F

    sub-float/2addr v7, v8

    mul-float v7, v7, v10

    add-float/2addr v6, v7

    iget-object v7, v3, Ldef/bue$a;->dMs:Ldef/bud;

    sub-float/2addr v6, v4

    mul-float v6, v6, v1

    add-float/2addr v4, v6

    iput v4, v7, Ldef/bud;->e:F

    goto/16 :goto_1

    :cond_5
    const/4 v9, 0x7

    const/4 v10, 0x6

    const/4 v11, 0x5

    const/4 v12, 0x4

    if-ne v6, v7, :cond_6

    iget-object v6, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v14, v2, v5

    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/bud;

    iget-object v14, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v15, v2, v4

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ldef/bud;

    iget-object v15, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v13, v2, v8

    invoke-virtual {v15, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ldef/bud;

    iget-object v15, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v7, v2, v7

    invoke-virtual {v15, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/bud;

    iget-object v15, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v12, v2, v12

    invoke-virtual {v15, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ldef/bud;

    iget-object v15, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v11, v2, v11

    invoke-virtual {v15, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldef/bud;

    iget-object v15, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v10, v2, v10

    invoke-virtual {v15, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ldef/bud;

    iget-object v15, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v9, v2, v9

    invoke-virtual {v15, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldef/bud;

    aget v15, v1, v5

    aget v4, v1, v4

    aget v1, v1, v8

    iget v8, v6, Ldef/bud;->a:F

    iget v5, v14, Ldef/bud;->a:F

    move-object/from16 v17, v2

    iget v2, v6, Ldef/bud;->a:F

    sub-float/2addr v5, v2

    mul-float v5, v5, v15

    add-float/2addr v8, v5

    iget v2, v13, Ldef/bud;->a:F

    iget v5, v7, Ldef/bud;->a:F

    iget v0, v13, Ldef/bud;->a:F

    sub-float/2addr v5, v0

    mul-float v5, v5, v15

    add-float/2addr v2, v5

    iget v0, v12, Ldef/bud;->a:F

    iget v5, v11, Ldef/bud;->a:F

    move-object/from16 v18, v11

    iget v11, v12, Ldef/bud;->a:F

    sub-float/2addr v5, v11

    mul-float v5, v5, v15

    add-float/2addr v0, v5

    iget v5, v10, Ldef/bud;->a:F

    iget v11, v9, Ldef/bud;->a:F

    move-object/from16 v19, v9

    iget v9, v10, Ldef/bud;->a:F

    sub-float/2addr v11, v9

    mul-float v11, v11, v15

    add-float/2addr v5, v11

    iget-object v9, v3, Ldef/bue$a;->dMs:Ldef/bud;

    const/high16 v11, 0x3f800000    # 1.0f

    sub-float/2addr v11, v1

    sub-float/2addr v2, v8

    mul-float v2, v2, v4

    add-float/2addr v8, v2

    mul-float v8, v8, v11

    sub-float/2addr v5, v0

    mul-float v5, v5, v4

    add-float/2addr v0, v5

    mul-float v0, v0, v1

    add-float/2addr v8, v0

    iput v8, v9, Ldef/bud;->a:F

    iget v0, v6, Ldef/bud;->b:F

    iget v2, v14, Ldef/bud;->b:F

    iget v5, v6, Ldef/bud;->b:F

    sub-float/2addr v2, v5

    mul-float v2, v2, v15

    add-float/2addr v0, v2

    iget v2, v13, Ldef/bud;->b:F

    iget v5, v7, Ldef/bud;->b:F

    iget v8, v13, Ldef/bud;->b:F

    sub-float/2addr v5, v8

    mul-float v5, v5, v15

    add-float/2addr v2, v5

    iget v5, v12, Ldef/bud;->b:F

    move-object/from16 v8, v18

    iget v9, v8, Ldef/bud;->b:F

    move-object/from16 v20, v8

    iget v8, v12, Ldef/bud;->b:F

    sub-float/2addr v9, v8

    mul-float v9, v9, v15

    add-float/2addr v5, v9

    iget v8, v10, Ldef/bud;->b:F

    move-object/from16 v21, v12

    move-object/from16 v9, v19

    iget v12, v9, Ldef/bud;->b:F

    move-object/from16 v22, v9

    iget v9, v10, Ldef/bud;->b:F

    sub-float/2addr v12, v9

    mul-float v12, v12, v15

    add-float/2addr v8, v12

    iget-object v9, v3, Ldef/bue$a;->dMs:Ldef/bud;

    sub-float/2addr v2, v0

    mul-float v2, v2, v4

    add-float/2addr v0, v2

    mul-float v0, v0, v11

    sub-float/2addr v8, v5

    mul-float v8, v8, v4

    add-float/2addr v5, v8

    mul-float v5, v5, v1

    add-float/2addr v0, v5

    iput v0, v9, Ldef/bud;->b:F

    iget v0, v6, Ldef/bud;->c:F

    iget v2, v14, Ldef/bud;->c:F

    iget v5, v6, Ldef/bud;->c:F

    sub-float/2addr v2, v5

    mul-float v2, v2, v15

    add-float/2addr v0, v2

    iget v2, v13, Ldef/bud;->c:F

    iget v5, v7, Ldef/bud;->c:F

    iget v8, v13, Ldef/bud;->c:F

    sub-float/2addr v5, v8

    mul-float v5, v5, v15

    add-float/2addr v2, v5

    move-object/from16 v12, v21

    iget v5, v12, Ldef/bud;->c:F

    move-object/from16 v8, v20

    iget v9, v8, Ldef/bud;->c:F

    move-object/from16 v23, v8

    iget v8, v12, Ldef/bud;->c:F

    sub-float/2addr v9, v8

    mul-float v9, v9, v15

    add-float/2addr v5, v9

    iget v8, v10, Ldef/bud;->c:F

    move-object/from16 v24, v12

    move-object/from16 v9, v22

    iget v12, v9, Ldef/bud;->c:F

    move-object/from16 v25, v9

    iget v9, v10, Ldef/bud;->c:F

    sub-float/2addr v12, v9

    mul-float v12, v12, v15

    add-float/2addr v8, v12

    iget-object v9, v3, Ldef/bue$a;->dMs:Ldef/bud;

    sub-float/2addr v2, v0

    mul-float v2, v2, v4

    add-float/2addr v0, v2

    mul-float v0, v0, v11

    sub-float/2addr v8, v5

    mul-float v8, v8, v4

    add-float/2addr v5, v8

    mul-float v5, v5, v1

    add-float/2addr v0, v5

    iput v0, v9, Ldef/bud;->c:F

    iget v0, v6, Ldef/bud;->d:F

    iget v2, v14, Ldef/bud;->d:F

    iget v5, v6, Ldef/bud;->d:F

    sub-float/2addr v2, v5

    mul-float v2, v2, v15

    add-float/2addr v0, v2

    iget v2, v13, Ldef/bud;->d:F

    iget v5, v7, Ldef/bud;->d:F

    iget v8, v13, Ldef/bud;->d:F

    sub-float/2addr v5, v8

    mul-float v5, v5, v15

    add-float/2addr v2, v5

    move-object/from16 v12, v24

    iget v5, v12, Ldef/bud;->d:F

    move-object/from16 v8, v23

    iget v9, v8, Ldef/bud;->d:F

    move-object/from16 v26, v8

    iget v8, v12, Ldef/bud;->d:F

    sub-float/2addr v9, v8

    mul-float v9, v9, v15

    add-float/2addr v5, v9

    iget v8, v10, Ldef/bud;->d:F

    move-object/from16 v27, v12

    move-object/from16 v9, v25

    iget v12, v9, Ldef/bud;->d:F

    move-object/from16 v28, v9

    iget v9, v10, Ldef/bud;->d:F

    sub-float/2addr v12, v9

    mul-float v12, v12, v15

    add-float/2addr v8, v12

    iget-object v9, v3, Ldef/bue$a;->dMs:Ldef/bud;

    sub-float/2addr v2, v0

    mul-float v2, v2, v4

    add-float/2addr v0, v2

    mul-float v0, v0, v11

    sub-float/2addr v8, v5

    mul-float v8, v8, v4

    add-float/2addr v5, v8

    mul-float v5, v5, v1

    add-float/2addr v0, v5

    iput v0, v9, Ldef/bud;->d:F

    iget v0, v6, Ldef/bud;->e:F

    iget v2, v14, Ldef/bud;->e:F

    iget v5, v6, Ldef/bud;->e:F

    sub-float/2addr v2, v5

    mul-float v2, v2, v15

    add-float/2addr v0, v2

    iget v2, v13, Ldef/bud;->e:F

    iget v5, v7, Ldef/bud;->e:F

    iget v6, v13, Ldef/bud;->e:F

    sub-float/2addr v5, v6

    mul-float v5, v5, v15

    add-float/2addr v2, v5

    move-object/from16 v12, v27

    iget v5, v12, Ldef/bud;->e:F

    move-object/from16 v6, v26

    iget v6, v6, Ldef/bud;->e:F

    iget v7, v12, Ldef/bud;->e:F

    sub-float/2addr v6, v7

    mul-float v6, v6, v15

    add-float/2addr v5, v6

    iget v6, v10, Ldef/bud;->e:F

    move-object/from16 v9, v28

    iget v7, v9, Ldef/bud;->e:F

    iget v8, v10, Ldef/bud;->e:F

    sub-float/2addr v7, v8

    mul-float v7, v7, v15

    add-float/2addr v6, v7

    iget-object v7, v3, Ldef/bue$a;->dMs:Ldef/bud;

    sub-float/2addr v2, v0

    mul-float v2, v2, v4

    add-float/2addr v0, v2

    mul-float v11, v11, v0

    sub-float/2addr v6, v5

    mul-float v6, v6, v4

    add-float/2addr v5, v6

    mul-float v1, v1, v5

    add-float/2addr v11, v1

    iput v11, v7, Ldef/bud;->e:F

    move-object v0, v3

    :goto_2
    move-object/from16 v10, p0

    goto/16 :goto_6

    :cond_6
    move-object/from16 v17, v2

    if-ne v6, v12, :cond_7

    move-object/from16 v0, p0

    iget-object v2, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    const/4 v5, 0x0

    aget-short v6, v17, v5

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/bud;

    iget-object v5, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v6, v17, v4

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/bud;

    iget-object v6, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v13, v17, v8

    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/bud;

    iget-object v13, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v14, v17, v7

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ldef/bud;

    iget-object v14, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v12, v17, v12

    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ldef/bud;

    iget-object v14, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v11, v17, v11

    invoke-virtual {v14, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldef/bud;

    iget-object v14, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v10, v17, v10

    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ldef/bud;

    iget-object v14, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v9, v17, v9

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldef/bud;

    iget-object v14, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    const/16 v15, 0x8

    aget-short v15, v17, v15

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ldef/bud;

    iget-object v15, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    const/16 v18, 0x9

    aget-short v7, v17, v18

    invoke-virtual {v15, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/bud;

    iget-object v15, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    const/16 v18, 0xa

    aget-short v8, v17, v18

    invoke-virtual {v15, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldef/bud;

    iget-object v15, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    const/16 v18, 0xb

    aget-short v4, v17, v18

    invoke-virtual {v15, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/bud;

    iget-object v15, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    const/16 v18, 0xc

    move-object/from16 v29, v3

    aget-short v3, v17, v18

    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bud;

    iget-object v15, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    const/16 v18, 0xd

    move-object/from16 v30, v3

    aget-short v3, v17, v18

    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bud;

    iget-object v15, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    const/16 v18, 0xe

    move-object/from16 v31, v3

    aget-short v3, v17, v18

    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bud;

    iget-object v15, v0, Ldef/bue;->b:Ljava/util/ArrayList;

    const/16 v18, 0xf

    aget-short v0, v17, v18

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bud;

    const/4 v15, 0x0

    aget v18, v1, v15

    const/4 v15, 0x1

    aget v15, v1, v15

    const/16 v19, 0x2

    aget v19, v1, v19

    const/16 v20, 0x3

    aget v1, v1, v20

    move/from16 v32, v15

    iget v15, v2, Ldef/bud;->a:F

    move/from16 v33, v1

    iget v1, v5, Ldef/bud;->a:F

    move-object/from16 v34, v5

    iget v5, v2, Ldef/bud;->a:F

    sub-float/2addr v1, v5

    mul-float v1, v1, v18

    add-float/2addr v15, v1

    iget v1, v6, Ldef/bud;->a:F

    iget v5, v13, Ldef/bud;->a:F

    move-object/from16 v35, v13

    iget v13, v6, Ldef/bud;->a:F

    sub-float/2addr v5, v13

    mul-float v5, v5, v18

    add-float/2addr v1, v5

    iget v5, v12, Ldef/bud;->a:F

    iget v13, v11, Ldef/bud;->a:F

    move-object/from16 v36, v11

    iget v11, v12, Ldef/bud;->a:F

    sub-float/2addr v13, v11

    mul-float v13, v13, v18

    add-float/2addr v5, v13

    iget v11, v10, Ldef/bud;->a:F

    iget v13, v9, Ldef/bud;->a:F

    move-object/from16 v37, v9

    iget v9, v10, Ldef/bud;->a:F

    sub-float/2addr v13, v9

    mul-float v13, v13, v18

    add-float/2addr v11, v13

    iget v9, v14, Ldef/bud;->a:F

    iget v13, v7, Ldef/bud;->a:F

    move-object/from16 v38, v7

    iget v7, v14, Ldef/bud;->a:F

    sub-float/2addr v13, v7

    mul-float v13, v13, v18

    add-float/2addr v9, v13

    iget v7, v8, Ldef/bud;->a:F

    iget v13, v4, Ldef/bud;->a:F

    move-object/from16 v39, v4

    iget v4, v8, Ldef/bud;->a:F

    sub-float/2addr v13, v4

    mul-float v13, v13, v18

    add-float/2addr v7, v13

    move-object/from16 v4, v30

    iget v13, v4, Ldef/bud;->a:F

    move-object/from16 v40, v8

    move-object/from16 v41, v14

    move-object/from16 v8, v31

    iget v14, v8, Ldef/bud;->a:F

    move-object/from16 v42, v8

    iget v8, v4, Ldef/bud;->a:F

    sub-float/2addr v14, v8

    mul-float v14, v14, v18

    add-float/2addr v13, v14

    iget v8, v3, Ldef/bud;->a:F

    iget v14, v0, Ldef/bud;->a:F

    move-object/from16 v43, v0

    iget v0, v3, Ldef/bud;->a:F

    sub-float/2addr v14, v0

    mul-float v14, v14, v18

    add-float/2addr v8, v14

    move-object/from16 v0, v29

    iget-object v14, v0, Ldef/bue$a;->dMs:Ldef/bud;

    const/high16 v16, 0x3f800000    # 1.0f

    sub-float v20, v16, v33

    sub-float v16, v16, v19

    sub-float/2addr v1, v15

    mul-float v1, v1, v32

    add-float/2addr v15, v1

    mul-float v15, v15, v16

    sub-float/2addr v11, v5

    mul-float v11, v11, v32

    add-float/2addr v5, v11

    mul-float v5, v5, v19

    add-float/2addr v15, v5

    mul-float v15, v15, v20

    sub-float/2addr v7, v9

    mul-float v7, v7, v32

    add-float/2addr v9, v7

    mul-float v9, v9, v16

    sub-float/2addr v8, v13

    mul-float v8, v8, v32

    add-float/2addr v13, v8

    mul-float v13, v13, v19

    add-float/2addr v9, v13

    mul-float v1, v33, v9

    add-float/2addr v15, v1

    iput v15, v14, Ldef/bud;->a:F

    iget v1, v2, Ldef/bud;->b:F

    move-object/from16 v5, v34

    iget v7, v5, Ldef/bud;->b:F

    iget v8, v2, Ldef/bud;->b:F

    sub-float/2addr v7, v8

    mul-float v7, v7, v18

    add-float/2addr v1, v7

    iget v7, v6, Ldef/bud;->b:F

    move-object/from16 v13, v35

    iget v8, v13, Ldef/bud;->b:F

    iget v9, v6, Ldef/bud;->b:F

    sub-float/2addr v8, v9

    mul-float v8, v8, v18

    add-float/2addr v7, v8

    iget v8, v12, Ldef/bud;->b:F

    move-object/from16 v11, v36

    iget v9, v11, Ldef/bud;->b:F

    iget v14, v12, Ldef/bud;->b:F

    sub-float/2addr v9, v14

    mul-float v9, v9, v18

    add-float/2addr v8, v9

    iget v9, v10, Ldef/bud;->b:F

    move-object/from16 v14, v37

    iget v15, v14, Ldef/bud;->b:F

    move-object/from16 v44, v14

    iget v14, v10, Ldef/bud;->b:F

    sub-float/2addr v15, v14

    mul-float v15, v15, v18

    add-float/2addr v9, v15

    move-object/from16 v14, v41

    iget v15, v14, Ldef/bud;->b:F

    move-object/from16 v45, v10

    move-object/from16 v46, v11

    move-object/from16 v10, v38

    iget v11, v10, Ldef/bud;->b:F

    move-object/from16 v47, v10

    iget v10, v14, Ldef/bud;->b:F

    sub-float/2addr v11, v10

    mul-float v11, v11, v18

    add-float/2addr v15, v11

    move-object/from16 v10, v40

    iget v11, v10, Ldef/bud;->b:F

    move-object/from16 v49, v12

    move-object/from16 v48, v14

    move-object/from16 v14, v39

    iget v12, v14, Ldef/bud;->b:F

    move-object/from16 v50, v14

    iget v14, v10, Ldef/bud;->b:F

    sub-float/2addr v12, v14

    mul-float v12, v12, v18

    add-float/2addr v11, v12

    iget v12, v4, Ldef/bud;->b:F

    move-object/from16 v51, v10

    move-object/from16 v14, v42

    iget v10, v14, Ldef/bud;->b:F

    move-object/from16 v52, v14

    iget v14, v4, Ldef/bud;->b:F

    sub-float/2addr v10, v14

    mul-float v10, v10, v18

    add-float/2addr v12, v10

    iget v10, v3, Ldef/bud;->b:F

    move-object/from16 v53, v4

    move-object/from16 v14, v43

    iget v4, v14, Ldef/bud;->b:F

    move-object/from16 v54, v14

    iget v14, v3, Ldef/bud;->b:F

    sub-float/2addr v4, v14

    mul-float v4, v4, v18

    add-float/2addr v10, v4

    iget-object v4, v0, Ldef/bue$a;->dMs:Ldef/bud;

    sub-float/2addr v7, v1

    mul-float v7, v7, v32

    add-float/2addr v1, v7

    mul-float v1, v1, v16

    sub-float/2addr v9, v8

    mul-float v9, v9, v32

    add-float/2addr v8, v9

    mul-float v8, v8, v19

    add-float/2addr v1, v8

    mul-float v1, v1, v20

    sub-float/2addr v11, v15

    mul-float v11, v11, v32

    add-float/2addr v15, v11

    mul-float v15, v15, v16

    sub-float/2addr v10, v12

    mul-float v10, v10, v32

    add-float/2addr v12, v10

    mul-float v12, v12, v19

    add-float/2addr v15, v12

    mul-float v7, v33, v15

    add-float/2addr v1, v7

    iput v1, v4, Ldef/bud;->b:F

    iget v1, v2, Ldef/bud;->c:F

    iget v4, v5, Ldef/bud;->c:F

    iget v7, v2, Ldef/bud;->c:F

    sub-float/2addr v4, v7

    mul-float v4, v4, v18

    add-float/2addr v1, v4

    iget v4, v6, Ldef/bud;->c:F

    iget v7, v13, Ldef/bud;->c:F

    iget v8, v6, Ldef/bud;->c:F

    sub-float/2addr v7, v8

    mul-float v7, v7, v18

    add-float/2addr v4, v7

    move-object/from16 v12, v49

    iget v7, v12, Ldef/bud;->c:F

    move-object/from16 v11, v46

    iget v8, v11, Ldef/bud;->c:F

    iget v9, v12, Ldef/bud;->c:F

    sub-float/2addr v8, v9

    mul-float v8, v8, v18

    add-float/2addr v7, v8

    move-object/from16 v10, v45

    iget v8, v10, Ldef/bud;->c:F

    move-object/from16 v9, v44

    iget v14, v9, Ldef/bud;->c:F

    iget v15, v10, Ldef/bud;->c:F

    sub-float/2addr v14, v15

    mul-float v14, v14, v18

    add-float/2addr v8, v14

    move-object/from16 v14, v48

    iget v15, v14, Ldef/bud;->c:F

    move-object/from16 v55, v9

    move-object/from16 v56, v10

    move-object/from16 v9, v47

    iget v10, v9, Ldef/bud;->c:F

    move-object/from16 v57, v9

    iget v9, v14, Ldef/bud;->c:F

    sub-float/2addr v10, v9

    mul-float v10, v10, v18

    add-float/2addr v15, v10

    move-object/from16 v9, v51

    iget v10, v9, Ldef/bud;->c:F

    move-object/from16 v59, v11

    move-object/from16 v58, v14

    move-object/from16 v14, v50

    iget v11, v14, Ldef/bud;->c:F

    move-object/from16 v60, v14

    iget v14, v9, Ldef/bud;->c:F

    sub-float/2addr v11, v14

    mul-float v11, v11, v18

    add-float/2addr v10, v11

    move-object/from16 v11, v53

    iget v14, v11, Ldef/bud;->c:F

    move-object/from16 v61, v9

    move-object/from16 v62, v12

    move-object/from16 v9, v52

    iget v12, v9, Ldef/bud;->c:F

    move-object/from16 v63, v9

    iget v9, v11, Ldef/bud;->c:F

    sub-float/2addr v12, v9

    mul-float v12, v12, v18

    add-float/2addr v14, v12

    iget v9, v3, Ldef/bud;->c:F

    move-object/from16 v64, v11

    move-object/from16 v12, v54

    iget v11, v12, Ldef/bud;->c:F

    move-object/from16 v65, v12

    iget v12, v3, Ldef/bud;->c:F

    sub-float/2addr v11, v12

    mul-float v11, v11, v18

    add-float/2addr v9, v11

    iget-object v11, v0, Ldef/bue$a;->dMs:Ldef/bud;

    sub-float/2addr v4, v1

    mul-float v4, v4, v32

    add-float/2addr v1, v4

    mul-float v1, v1, v16

    sub-float/2addr v8, v7

    mul-float v8, v8, v32

    add-float/2addr v7, v8

    mul-float v7, v7, v19

    add-float/2addr v1, v7

    mul-float v1, v1, v20

    sub-float/2addr v10, v15

    mul-float v10, v10, v32

    add-float/2addr v15, v10

    mul-float v15, v15, v16

    sub-float/2addr v9, v14

    mul-float v9, v9, v32

    add-float/2addr v14, v9

    mul-float v14, v14, v19

    add-float/2addr v15, v14

    mul-float v4, v33, v15

    add-float/2addr v1, v4

    iput v1, v11, Ldef/bud;->c:F

    iget v1, v2, Ldef/bud;->d:F

    iget v4, v5, Ldef/bud;->d:F

    iget v7, v2, Ldef/bud;->d:F

    sub-float/2addr v4, v7

    mul-float v4, v4, v18

    add-float/2addr v1, v4

    iget v4, v6, Ldef/bud;->d:F

    iget v7, v13, Ldef/bud;->d:F

    iget v8, v6, Ldef/bud;->d:F

    sub-float/2addr v7, v8

    mul-float v7, v7, v18

    add-float/2addr v4, v7

    move-object/from16 v12, v62

    iget v7, v12, Ldef/bud;->d:F

    move-object/from16 v11, v59

    iget v8, v11, Ldef/bud;->d:F

    iget v9, v12, Ldef/bud;->d:F

    sub-float/2addr v8, v9

    mul-float v8, v8, v18

    add-float/2addr v7, v8

    move-object/from16 v10, v56

    iget v8, v10, Ldef/bud;->d:F

    move-object/from16 v9, v55

    iget v14, v9, Ldef/bud;->d:F

    iget v15, v10, Ldef/bud;->d:F

    sub-float/2addr v14, v15

    mul-float v14, v14, v18

    add-float/2addr v8, v14

    move-object/from16 v14, v58

    iget v15, v14, Ldef/bud;->d:F

    move-object/from16 v66, v9

    move-object/from16 v67, v10

    move-object/from16 v9, v57

    iget v10, v9, Ldef/bud;->d:F

    move-object/from16 v68, v9

    iget v9, v14, Ldef/bud;->d:F

    sub-float/2addr v10, v9

    mul-float v10, v10, v18

    add-float/2addr v15, v10

    move-object/from16 v9, v61

    iget v10, v9, Ldef/bud;->d:F

    move-object/from16 v70, v11

    move-object/from16 v69, v14

    move-object/from16 v14, v60

    iget v11, v14, Ldef/bud;->d:F

    move-object/from16 v71, v14

    iget v14, v9, Ldef/bud;->d:F

    sub-float/2addr v11, v14

    mul-float v11, v11, v18

    add-float/2addr v10, v11

    move-object/from16 v11, v64

    iget v14, v11, Ldef/bud;->d:F

    move-object/from16 v72, v9

    move-object/from16 v73, v12

    move-object/from16 v9, v63

    iget v12, v9, Ldef/bud;->d:F

    move-object/from16 v74, v9

    iget v9, v11, Ldef/bud;->d:F

    sub-float/2addr v12, v9

    mul-float v12, v12, v18

    add-float/2addr v14, v12

    iget v9, v3, Ldef/bud;->d:F

    move-object/from16 v75, v11

    move-object/from16 v12, v65

    iget v11, v12, Ldef/bud;->d:F

    move-object/from16 v76, v12

    iget v12, v3, Ldef/bud;->d:F

    sub-float/2addr v11, v12

    mul-float v11, v11, v18

    add-float/2addr v9, v11

    iget-object v11, v0, Ldef/bue$a;->dMs:Ldef/bud;

    sub-float/2addr v4, v1

    mul-float v4, v4, v32

    add-float/2addr v1, v4

    mul-float v1, v1, v16

    sub-float/2addr v8, v7

    mul-float v8, v8, v32

    add-float/2addr v7, v8

    mul-float v7, v7, v19

    add-float/2addr v1, v7

    mul-float v1, v1, v20

    sub-float/2addr v10, v15

    mul-float v10, v10, v32

    add-float/2addr v15, v10

    mul-float v15, v15, v16

    sub-float/2addr v9, v14

    mul-float v9, v9, v32

    add-float/2addr v14, v9

    mul-float v14, v14, v19

    add-float/2addr v15, v14

    mul-float v4, v33, v15

    add-float/2addr v1, v4

    iput v1, v11, Ldef/bud;->d:F

    iget v1, v2, Ldef/bud;->e:F

    iget v4, v5, Ldef/bud;->e:F

    iget v2, v2, Ldef/bud;->e:F

    sub-float/2addr v4, v2

    mul-float v4, v4, v18

    add-float/2addr v1, v4

    iget v2, v6, Ldef/bud;->e:F

    iget v4, v13, Ldef/bud;->e:F

    iget v5, v6, Ldef/bud;->e:F

    sub-float/2addr v4, v5

    mul-float v4, v4, v18

    add-float/2addr v2, v4

    move-object/from16 v12, v73

    iget v4, v12, Ldef/bud;->e:F

    move-object/from16 v11, v70

    iget v5, v11, Ldef/bud;->e:F

    iget v6, v12, Ldef/bud;->e:F

    sub-float/2addr v5, v6

    mul-float v5, v5, v18

    add-float/2addr v4, v5

    move-object/from16 v10, v67

    iget v5, v10, Ldef/bud;->e:F

    move-object/from16 v9, v66

    iget v6, v9, Ldef/bud;->e:F

    iget v7, v10, Ldef/bud;->e:F

    sub-float/2addr v6, v7

    mul-float v6, v6, v18

    add-float/2addr v5, v6

    move-object/from16 v14, v69

    iget v6, v14, Ldef/bud;->e:F

    move-object/from16 v7, v68

    iget v7, v7, Ldef/bud;->e:F

    iget v8, v14, Ldef/bud;->e:F

    sub-float/2addr v7, v8

    mul-float v7, v7, v18

    add-float/2addr v6, v7

    move-object/from16 v8, v72

    iget v7, v8, Ldef/bud;->e:F

    move-object/from16 v9, v71

    iget v9, v9, Ldef/bud;->e:F

    iget v8, v8, Ldef/bud;->e:F

    sub-float/2addr v9, v8

    mul-float v9, v9, v18

    add-float/2addr v7, v9

    move-object/from16 v8, v75

    iget v9, v8, Ldef/bud;->e:F

    move-object/from16 v10, v74

    iget v10, v10, Ldef/bud;->e:F

    iget v8, v8, Ldef/bud;->e:F

    sub-float/2addr v10, v8

    mul-float v10, v10, v18

    add-float/2addr v9, v10

    iget v8, v3, Ldef/bud;->e:F

    move-object/from16 v10, v76

    iget v10, v10, Ldef/bud;->e:F

    iget v3, v3, Ldef/bud;->e:F

    sub-float/2addr v10, v3

    mul-float v10, v10, v18

    add-float/2addr v8, v10

    iget-object v3, v0, Ldef/bue$a;->dMs:Ldef/bud;

    sub-float/2addr v2, v1

    mul-float v2, v2, v32

    add-float/2addr v1, v2

    mul-float v1, v1, v16

    sub-float/2addr v5, v4

    mul-float v5, v5, v32

    add-float/2addr v4, v5

    mul-float v4, v4, v19

    add-float/2addr v1, v4

    mul-float v20, v20, v1

    sub-float/2addr v7, v6

    mul-float v7, v7, v32

    add-float/2addr v6, v7

    mul-float v16, v16, v6

    sub-float/2addr v8, v9

    mul-float v8, v8, v32

    add-float/2addr v9, v8

    mul-float v19, v19, v9

    add-float v16, v16, v19

    mul-float v1, v33, v16

    add-float v1, v20, v1

    iput v1, v3, Ldef/bud;->e:F

    goto/16 :goto_2

    :cond_7
    move-object v0, v3

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    int-to-double v4, v6

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    double-to-int v2, v2

    new-array v3, v2, [F

    const/4 v4, 0x0

    :goto_3
    if-lt v4, v2, :cond_a

    new-array v5, v2, [Ldef/bud;

    const/4 v1, 0x0

    :goto_4
    if-lt v1, v2, :cond_9

    const/4 v1, 0x0

    const/4 v1, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_5
    if-lt v1, v2, :cond_8

    iget-object v1, v0, Ldef/bue$a;->dMs:Ldef/bud;

    iput v4, v1, Ldef/bud;->a:F

    iget-object v1, v0, Ldef/bue$a;->dMs:Ldef/bud;

    iput v6, v1, Ldef/bud;->b:F

    iget-object v1, v0, Ldef/bue$a;->dMs:Ldef/bud;

    iput v7, v1, Ldef/bud;->c:F

    iget-object v1, v0, Ldef/bue$a;->dMs:Ldef/bud;

    iput v8, v1, Ldef/bud;->d:F

    iget-object v1, v0, Ldef/bue$a;->dMs:Ldef/bud;

    iput v9, v1, Ldef/bud;->e:F

    goto/16 :goto_2

    :goto_6
    iget-object v1, v10, Ldef/bue;->b:Ljava/util/ArrayList;

    const/4 v11, 0x0

    aget-short v2, v17, v11

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bud;

    iget-object v2, v0, Ldef/bue$a;->dMs:Ldef/bud;

    iget-boolean v3, v1, Ldef/bud;->f:Z

    iput-boolean v3, v2, Ldef/bud;->f:Z

    iget-object v0, v0, Ldef/bue$a;->dMs:Ldef/bud;

    iget-boolean v1, v1, Ldef/bud;->g:Z

    iput-boolean v1, v0, Ldef/bud;->g:Z

    return-void

    :cond_8
    move-object/from16 v10, p0

    const/4 v11, 0x0

    aget v12, v3, v1

    aget-object v13, v5, v1

    iget v13, v13, Ldef/bud;->a:F

    mul-float v12, v12, v13

    add-float/2addr v4, v12

    aget v12, v3, v1

    aget-object v13, v5, v1

    iget v13, v13, Ldef/bud;->b:F

    mul-float v12, v12, v13

    add-float/2addr v6, v12

    aget v12, v3, v1

    aget-object v13, v5, v1

    iget v13, v13, Ldef/bud;->c:F

    mul-float v12, v12, v13

    add-float/2addr v7, v12

    aget v12, v3, v1

    aget-object v13, v5, v1

    iget v13, v13, Ldef/bud;->d:F

    mul-float v12, v12, v13

    add-float/2addr v8, v12

    aget v12, v3, v1

    aget-object v13, v5, v1

    iget v13, v13, Ldef/bud;->e:F

    mul-float v12, v12, v13

    add-float/2addr v9, v12

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_9
    move-object/from16 v10, p0

    const/4 v11, 0x0

    iget-object v4, v10, Ldef/bue;->b:Ljava/util/ArrayList;

    aget-short v6, v17, v1

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/bud;

    aput-object v4, v5, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_a
    move-object/from16 v10, p0

    const/4 v11, 0x0

    move v8, v4

    const/4 v5, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    :goto_7
    if-lt v5, v6, :cond_b

    aput v7, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_3

    :cond_b
    rem-int/lit8 v9, v8, 0x2

    if-nez v9, :cond_c

    aget v9, v1, v5

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float v13, v12, v9

    goto :goto_8

    :cond_c
    const/high16 v12, 0x3f800000    # 1.0f

    aget v13, v1, v5

    :goto_8
    mul-float v7, v7, v13

    div-int/lit8 v8, v8, 0x2

    add-int/lit8 v5, v5, 0x1

    goto :goto_7
.end method

.method public a(Ljp/live2d/b;Ldef/buh;[F[FIII)V
    .locals 15

    sget-boolean v1, Ldef/bue;->j:Z

    if-nez v1, :cond_1

    invoke-virtual/range {p2 .. p2}, Ldef/buh;->aLx()Ldef/buc;

    move-result-object v1

    move-object v2, p0

    if-ne v2, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    move-object v2, p0

    :goto_0
    move-object/from16 v1, p2

    check-cast v1, Ldef/bue$a;

    iget-object v3, v1, Ldef/bue$a;->dMt:Ldef/bud;

    if-eqz v3, :cond_2

    iget-object v3, v1, Ldef/bue$a;->dMt:Ldef/bud;

    goto :goto_1

    :cond_2
    iget-object v3, v1, Ldef/bue$a;->dMs:Ldef/bud;

    :goto_1
    sget v4, Ldef/bvk;->b:F

    iget v5, v3, Ldef/bud;->e:F

    mul-float v4, v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    sget v5, Ldef/bvk;->b:F

    iget v6, v3, Ldef/bud;->e:F

    mul-float v5, v5, v6

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v5, v5

    invoke-virtual {v1}, Ldef/bue$a;->e()F

    move-result v1

    iget-boolean v6, v3, Ldef/bud;->f:Z

    const/4 v7, -0x1

    const/4 v8, 0x1

    if-eqz v6, :cond_3

    const/4 v6, -0x1

    goto :goto_2

    :cond_3
    const/4 v6, 0x1

    :goto_2
    int-to-float v6, v6

    iget-boolean v9, v3, Ldef/bud;->g:Z

    if-eqz v9, :cond_4

    goto :goto_3

    :cond_4
    const/4 v7, 0x1

    :goto_3
    int-to-float v7, v7

    mul-float v5, v5, v1

    mul-float v8, v5, v6

    neg-float v9, v4

    mul-float v9, v9, v1

    mul-float v9, v9, v7

    mul-float v4, v4, v1

    mul-float v4, v4, v6

    mul-float v5, v5, v7

    iget v1, v3, Ldef/bud;->a:F

    iget v3, v3, Ldef/bud;->b:F

    mul-int v6, p5, p7

    move/from16 v7, p6

    :goto_4
    if-lt v7, v6, :cond_5

    return-void

    :cond_5
    aget v10, p3, v7

    add-int/lit8 v11, v7, 0x1

    aget v12, p3, v11

    mul-float v13, v8, v10

    mul-float v14, v9, v12

    add-float/2addr v13, v14

    add-float/2addr v13, v1

    aput v13, p4, v7

    mul-float v10, v10, v4

    mul-float v12, v12, v5

    add-float/2addr v10, v12

    add-float/2addr v10, v3

    aput v10, p4, v11

    add-int v7, v7, p7

    goto :goto_4
.end method

.method public b()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public b(Ljp/live2d/b;Ldef/buh;)V
    .locals 17

    move-object/from16 v7, p1

    sget-boolean v0, Ldef/bue;->j:Z

    if-nez v0, :cond_1

    invoke-virtual/range {p2 .. p2}, Ldef/buh;->aLx()Ldef/buc;

    move-result-object v0

    move-object/from16 v8, p0

    if-ne v8, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :cond_1
    move-object/from16 v8, p0

    :goto_0
    move-object/from16 v9, p2

    check-cast v9, Ldef/bue$a;

    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Ldef/bue$a;->a(Z)V

    invoke-virtual/range {p0 .. p0}, Ldef/bue;->f()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, v9, Ldef/bue$a;->dMs:Ldef/bud;

    iget v0, v0, Ldef/bud;->c:F

    invoke-virtual {v9, v0}, Ldef/bue$a;->a(F)V

    invoke-virtual {v9}, Ldef/bue$a;->aLy()F

    move-result v0

    invoke-virtual {v9, v0}, Ldef/bue$a;->bz(F)V

    goto/16 :goto_3

    :cond_2
    invoke-virtual/range {p0 .. p0}, Ldef/bue;->d()Ldef/buo;

    move-result-object v0

    iget v1, v9, Ldef/bue$a;->a:I

    const/4 v2, -0x2

    if-ne v1, v2, :cond_3

    invoke-virtual {v7, v0}, Ljp/live2d/b;->d(Ldef/buo;)I

    move-result v1

    iput v1, v9, Ldef/bue$a;->a:I

    :cond_3
    iget v1, v9, Ldef/bue$a;->a:I

    const/4 v11, 0x0

    if-gez v1, :cond_5

    sget-boolean v1, Ljp/live2d/Live2D;->dLw:Z

    if-eqz v1, :cond_4

    const-string v1, "Not supported base :: %s"

    new-array v2, v10, [Ljava/lang/Object;

    aput-object v0, v2, v11

    invoke-static {v1, v2}, Ldef/bvi;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4
    invoke-virtual {v9, v11}, Ldef/bue$a;->a(Z)V

    goto/16 :goto_3

    :cond_5
    iget v0, v9, Ldef/bue$a;->a:I

    invoke-virtual {v7, v0}, Ljp/live2d/b;->qX(I)Ldef/buc;

    move-result-object v12

    if-eqz v12, :cond_4

    iget v0, v9, Ldef/bue$a;->a:I

    invoke-virtual {v7, v0}, Ljp/live2d/b;->ra(I)Ldef/buh;

    move-result-object v13

    sget-object v14, Ldef/bue;->c:[F

    iget-object v0, v9, Ldef/bue$a;->dMs:Ldef/bud;

    iget v0, v0, Ldef/bud;->a:F

    aput v0, v14, v11

    iget-object v0, v9, Ldef/bue$a;->dMs:Ldef/bud;

    iget v0, v0, Ldef/bud;->b:F

    aput v0, v14, v10

    sget-object v15, Ldef/bue;->d:[F

    const/4 v0, 0x0

    aput v0, v15, v11

    const v0, -0x42333333    # -0.1f

    aput v0, v15, v10

    invoke-virtual {v13}, Ldef/buh;->aLx()Ldef/buc;

    move-result-object v1

    invoke-virtual {v1}, Ldef/buc;->b()I

    move-result v1

    if-eq v1, v10, :cond_7

    const/4 v2, 0x2

    if-ne v1, v2, :cond_6

    invoke-virtual/range {p1 .. p1}, Ljp/live2d/b;->aLv()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_1

    :cond_6
    aput v0, v15, v10

    goto :goto_2

    :cond_7
    :goto_1
    const/high16 v0, -0x3ee00000    # -10.0f

    aput v0, v15, v10

    :goto_2
    sget-object v6, Ldef/bue;->e:[F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v12

    move-object v3, v13

    move-object v4, v14

    move-object v5, v15

    move-object/from16 v16, v6

    invoke-virtual/range {v0 .. v6}, Ldef/bue;->a(Ljp/live2d/b;Ldef/buc;Ldef/buh;[F[F[F)V

    move-object/from16 v0, v16

    invoke-static {v15, v0}, Ldef/bvk;->a([F[F)D

    move-result-wide v0

    double-to-float v15, v0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/16 v16, 0x2

    move-object v0, v12

    move-object/from16 v1, p1

    move-object v2, v13

    move-object v3, v14

    move/from16 v7, v16

    invoke-virtual/range {v0 .. v7}, Ldef/buc;->a(Ljp/live2d/b;Ldef/buh;[F[FIII)V

    iget-object v0, v9, Ldef/bue$a;->dMt:Ldef/bud;

    aget v1, v14, v11

    iput v1, v0, Ldef/bud;->a:F

    iget-object v0, v9, Ldef/bue$a;->dMt:Ldef/bud;

    aget v1, v14, v10

    iput v1, v0, Ldef/bud;->b:F

    iget-object v0, v9, Ldef/bue$a;->dMt:Ldef/bud;

    iget-object v1, v9, Ldef/bue$a;->dMs:Ldef/bud;

    iget v1, v1, Ldef/bud;->c:F

    iput v1, v0, Ldef/bud;->c:F

    iget-object v0, v9, Ldef/bue$a;->dMt:Ldef/bud;

    iget-object v1, v9, Ldef/bue$a;->dMs:Ldef/bud;

    iget v1, v1, Ldef/bud;->d:F

    iput v1, v0, Ldef/bud;->d:F

    iget-object v0, v9, Ldef/bue$a;->dMt:Ldef/bud;

    iget-object v1, v9, Ldef/bue$a;->dMs:Ldef/bud;

    iget v1, v1, Ldef/bud;->e:F

    sget v2, Ldef/bvk;->d:F

    mul-float v15, v15, v2

    sub-float/2addr v1, v15

    iput v1, v0, Ldef/bud;->e:F

    invoke-virtual {v13}, Ldef/buh;->e()F

    move-result v0

    iget-object v1, v9, Ldef/bue$a;->dMt:Ldef/bud;

    iget v1, v1, Ldef/bud;->c:F

    mul-float v0, v0, v1

    invoke-virtual {v9, v0}, Ldef/bue$a;->a(F)V

    invoke-virtual {v13}, Ldef/buh;->aLz()F

    move-result v0

    invoke-virtual {v9}, Ldef/bue$a;->aLy()F

    move-result v1

    mul-float v0, v0, v1

    invoke-virtual {v9, v0}, Ldef/bue$a;->bz(F)V

    iget-object v0, v9, Ldef/bue$a;->dMt:Ldef/bud;

    iget-object v1, v9, Ldef/bue$a;->dMs:Ldef/bud;

    iget-boolean v1, v1, Ldef/bud;->f:Z

    iput-boolean v1, v0, Ldef/bud;->f:Z

    iget-object v0, v9, Ldef/bue$a;->dMt:Ldef/bud;

    iget-object v1, v9, Ldef/bue$a;->dMs:Ldef/bud;

    iget-boolean v1, v1, Ldef/bud;->g:Z

    iput-boolean v1, v0, Ldef/bud;->g:Z

    invoke-virtual {v13}, Ldef/buh;->a()Z

    move-result v0

    invoke-virtual {v9, v0}, Ldef/bue$a;->a(Z)V

    :goto_3
    return-void
.end method

.method public readV2(Ldef/but;)V
    .locals 1

    invoke-super {p0, p1}, Ldef/buc;->readV2(Ldef/but;)V

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bvb;

    iput-object v0, p0, Ldef/bue;->a:Ldef/bvb;

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iput-object v0, p0, Ldef/bue;->b:Ljava/util/ArrayList;

    invoke-super {p0, p1}, Ldef/buc;->a(Ldef/but;)V

    return-void
.end method
